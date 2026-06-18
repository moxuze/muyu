;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (muyu home recipes zsh)
  #:export (home-zsh-recipe)

  ;; Common
  #:use-module ((srfi srfi-1)
                #:select (filter-map))
  ;; Frameworks
  #:use-module ((gnu services)
                #:select (service))
  #:use-module ((gnu services configuration)
                #:select (alist?))
  #:use-module ((guix packages)
                #:select (package?))
  #:use-module ((craft recipe)
                #:select (settings
                          recipe
                          options
                          combining
                          order
                          ordering
                          products))
  #:use-module ((craft matter)
                #:select (matter?))
  #:use-module ((craft matters text)
                #:select (text-matter))
  #:use-module ((craft matters text gexp)
                #:select (text-matter-file))
  ;; Packages
  #:use-module ((gnu packages shells)
                #:select (zsh))
  ;; Services
  #:use-module ((gnu home services shells)
                #:select (home-zsh-configuration
                          home-zsh-service-type)))

(define (maybe-symbol? value)
  (or (not value) (symbol? value)))

(define (string-suffix? suffix str)
  (let ((n (string-length suffix))
        (m (string-length str)))
    (and (<= n m)
         (string=? suffix (substring str (- m n) m)))))

(define (ensure-final-newline str)
  (if (or (string=? str "")
          (string-suffix? "\n" str))
      str
      (string-append str "\n")))

(define (zsh-text-matter text)
  (text-matter (ensure-final-newline text)))

(define %zsh-ssh-profile-compat
  "if [[ -n \"$SSH_CLIENT\" ]]; then
  source() {
    unfunction source
    if [[ \"$#\" -eq 1 && \"$1\" = /etc/profile ]]; then
      emulate sh -c '. /etc/profile'
    else
      builtin source \"$@\"
    fi
  }
fi
")

(define %zsh-completion-init
  "if [[ -n \"${ZSH_COMPDUMP:-}\" ]]; then
  mkdir -p \"${ZSH_COMPDUMP:h}\"
else
  mkdir -p \"${XDG_CACHE_HOME:-$HOME/.cache}/zsh\"
fi
autoload -Uz compinit
compinit -d \"${ZSH_COMPDUMP:-${XDG_CACHE_HOME:-$HOME/.cache}/zsh/zcompdump}\"
")

(define (zsh-token->string value what)
  (cond
   ((string? value) value)
   ((symbol? value) (symbol->string value))
   ((number? value) (number->string value))
   (else
    (error (format #f "home-zsh-recipe: ~a must be string, symbol, or \
number; got: ~s"
                   what value)))))

(define (shell-single-quote str)
  (let loop ((chars (string->list str))
             (out '()))
    (cond
     ((null? chars)
      (string-append "'" (list->string (reverse out)) "'"))
     ((char=? (car chars) #\')
      (loop (cdr chars)
            (append (reverse (string->list "'\\''")) out)))
     (else
      (loop (cdr chars) (cons (car chars) out))))))

(define (zsh-value->string value what)
  (cond
   ((eq? value #f) "")
   ((eq? value #t) "1")
   (else (zsh-token->string value what))))

(define (serialize-zsh-assignment name value)
  (string-append
   (zsh-token->string name "variable name")
   "="
   (shell-single-quote (zsh-value->string value "variable value"))))

(define (serialize-local-variables variables)
  (apply string-append
         (filter-map
          (lambda (entry)
            (let ((name (car entry))
                  (value (cdr entry)))
              (and value
                   (string-append "typeset "
                                  (serialize-zsh-assignment name value)
                                  "\n"))))
          variables)))

(define* (serialize-shell-aliases aliases #:key (global? #f))
  (apply string-append
         (filter-map
          (lambda (entry)
            (let ((name  (zsh-token->string (car entry) "alias name"))
                  (value (cdr entry)))
              (cond
               ((eq? value #f) #f)
               ((eq? value #t)
                (string-append "alias " (if global? "-g " "") name "\n"))
               (else
                (string-append "alias " (if global? "-g " "")
                               name "="
                               (shell-single-quote
                                (zsh-token->string value "alias value"))
                               "\n")))))
          aliases)))

(define (serialize-dir-hashes dir-hashes)
  (apply string-append
         (filter-map
          (lambda (entry)
            (let ((name (zsh-token->string (car entry) "directory hash name"))
                  (path (cdr entry)))
              (and path
                   (string-append "hash -d " name "="
                                  (shell-single-quote
                                   (zsh-token->string path
                                                      "directory hash path"))
                                  "\n"))))
          dir-hashes)))

(define (serialize-cdpath cdpath)
  (if (null? cdpath)
      ""
      (string-append
       "cdpath=("
       (apply string-append
              (map
               (lambda (path)
                 (string-append
                  (shell-single-quote
                   (zsh-token->string path "cdpath entry"))
                  " "))
               cdpath))
       ")\n")))

(define (serialize-options set-options unset-options autocd?)
  (string-append
   (if autocd? "setopt AUTO_CD\n" "")
   (apply string-append
          (map
           (lambda (option)
             (string-append "setopt "
                            (zsh-token->string option "setopt option")
                            "\n"))
           set-options))
   (apply string-append
          (map
           (lambda (option)
             (string-append "unsetopt "
                            (zsh-token->string option "unsetopt option")
                            "\n"))
           unset-options))))

(define (serialize-default-keymap keymap)
  (cond
   ((not keymap) "")
   ((eq? keymap 'emacs) "bindkey -e\n")
   ((eq? keymap 'vi) "bindkey -v\n")
   (else
    (string-append "bindkey -A "
                   (zsh-token->string keymap "default keymap")
                   " main\n"))))

(define (serialize-history history? history-size history-save history-file
                           share? ignore-dups? ignore-all-dups? save-no-dups?
                           find-no-dups? ignore-space? expire-duplicates-first?
                           ignore-patterns)
  (if (not history?)
      ""
      (string-append
       "HISTSIZE=" (number->string history-size) "\n"
       "SAVEHIST=" (number->string history-save) "\n"
       "HISTFILE=\"${HISTFILE:-" history-file "}\"\n"
       "mkdir -p \"${HISTFILE:h}\"\n"
       (serialize-options
        (append
         (if share?                   '(SHARE_HISTORY)          '())
         (if ignore-dups?             '(HIST_IGNORE_DUPS)       '())
         (if ignore-all-dups?         '(HIST_IGNORE_ALL_DUPS)   '())
         (if save-no-dups?            '(HIST_SAVE_NO_DUPS)      '())
         (if find-no-dups?            '(HIST_FIND_NO_DUPS)      '())
         (if ignore-space?            '(HIST_IGNORE_SPACE)      '())
         (if expire-duplicates-first? '(HIST_EXPIRE_DUPS_FIRST) '()))
        '()
        #f)
       (apply string-append
              (map
               (lambda (pattern)
                 (string-append "HISTORY_IGNORE="
                                (shell-single-quote
                                 (zsh-token->string pattern
                                                    "history ignore pattern"))
                                "\n"))
               ignore-patterns)))))

(define (serialize-completion completion? completion-init)
  (if completion?
      (ensure-final-newline completion-init)
      ""))

(define (zshrc-order ref name)
  (if ref
      (order #:name name #:after ref)
      (order #:name name #:at 'body)))

(define (zshrc-fragment order-name text)
  (and (not (string=? text ""))
       (order (zsh-text-matter text) #:name order-name)))

(define (ordered-matters->text-files prefix matters)
  (let loop ((rest matters)
             (index 0)
             (files '()))
    (if (null? rest)
        (reverse files)
        (let ((m (car rest)))
          (unless (matter? m)
            (error "home-zsh-recipe: ordered zsh entry must be matter" m))
          (loop (cdr rest)
                (1+ index)
                (cons (text-matter-file
                       (string-append prefix "-" (number->string index))
                       m)
                      files))))))

(define home-zsh-recipe
  (recipe 'home-zsh
    (options
      (enable boolean? #f)
      (package package? zsh)
      (xdg-flavor? boolean? #t)
      (environment-variables alist? '() (combining append))

      (zshenv   list? '() (ordering '(head body tail)))
      (zprofile list? '() (ordering '(head body tail)))
      (zshrc    list? '() (ordering '(head body tail)))
      (zlogin   list? '() (ordering '(head body tail)))
      (zlogout  list? '() (ordering '(head body tail)))

      (session-variables alist? '() (combining append))
      (local-variables   alist? '() (combining append))
      (shell-aliases     alist? '() (combining append))
      (global-aliases    alist? '() (combining append))
      (dir-hashes        alist? '() (combining append))
      (cdpath            list?  '() (combining append))

      (defaults?      boolean?      #t)
      (autocd?        boolean?      #f)
      (default-keymap maybe-symbol? #f)
      (set-options    list?         '() (combining append))
      (unset-options  list?         '() (combining append))

      (init list? '() (ordering '(head body tail)))

      (completion?     boolean? #t)
      (completion-init string?  %zsh-completion-init)

      (history?                         boolean? #t)
      (history-size                     integer? 10000)
      (history-save                     integer? 10000)
      (history-file                     string?
                                        (string-append
                                         "${XDG_STATE_HOME:-$HOME/.local/state}"
                                         "/zsh/history"))
      (history-share?                   boolean? #t)
      (history-ignore-dups?             boolean? #t)
      (history-ignore-all-dups?         boolean? #f)
      (history-save-no-dups?            boolean? #f)
      (history-find-no-dups?            boolean? #f)
      (history-ignore-space?            boolean? #f)
      (history-expire-duplicates-first? boolean? #f)
      (history-ignore-patterns          list?    '() (combining append)))

    (settings (&)
      (when (& enable)
        (setting
         (home-zsh-recipe
          (environment-variables (& session-variables))))

        (setting
         (home-zsh-recipe
          (zshenv
           (order (zsh-text-matter %zsh-ssh-profile-compat)
                  #:name 'home-zsh/ssh-profile-compat
                  #:at 'head))))

        (setting
         (home-zsh-recipe
          (zshrc (zshrc-order #f 'home-zsh/prelude))))

        (setting
         (home-zsh-recipe
          (zshrc (zshrc-order 'home-zsh/prelude 'home-zsh/cdpath))))
        (let ((fragment
               (zshrc-fragment 'home-zsh/cdpath
                               (serialize-cdpath (& cdpath)))))
          (when fragment
            (setting
             (home-zsh-recipe
              (zshrc fragment)))))

        (setting
         (home-zsh-recipe
          (zshrc (zshrc-order 'home-zsh/cdpath 'home-zsh/keymap))))
        (let ((fragment
               (zshrc-fragment 'home-zsh/keymap
                               (serialize-default-keymap
                                (& default-keymap)))))
          (when fragment
            (setting
             (home-zsh-recipe
              (zshrc fragment)))))

        (setting
         (home-zsh-recipe
          (zshrc (zshrc-order 'home-zsh/keymap
                              'home-zsh/local-variables))))
        (let ((fragment
               (zshrc-fragment 'home-zsh/local-variables
                               (serialize-local-variables
                                (& local-variables)))))
          (when fragment
            (setting
             (home-zsh-recipe
              (zshrc fragment)))))

        (setting
         (home-zsh-recipe
          (zshrc (zshrc-order 'home-zsh/local-variables
                              'home-zsh/compinit))))
        (let ((fragment
               (zshrc-fragment 'home-zsh/compinit
                               (serialize-completion
                                (and (& defaults?) (& completion?))
                                (& completion-init)))))
          (when fragment
            (setting
             (home-zsh-recipe
              (zshrc fragment)))))

        (setting
         (home-zsh-recipe
          (zshrc (zshrc-order 'home-zsh/compinit 'home-zsh/history))))
        (let ((fragment
               (zshrc-fragment 'home-zsh/history
                               (serialize-history
                                (and (& defaults?) (& history?))
                                (& history-size)
                                (& history-save)
                                (& history-file)
                                (& history-share?)
                                (& history-ignore-dups?)
                                (& history-ignore-all-dups?)
                                (& history-save-no-dups?)
                                (& history-find-no-dups?)
                                (& history-ignore-space?)
                                (& history-expire-duplicates-first?)
                                (& history-ignore-patterns)))))
          (when fragment
            (setting
             (home-zsh-recipe
              (zshrc fragment)))))

        (setting
         (home-zsh-recipe
          (zshrc (zshrc-order 'home-zsh/history 'home-zsh/options))))
        (let ((fragment
               (zshrc-fragment 'home-zsh/options
                               (serialize-options (& set-options)
                                                  (& unset-options)
                                                  (& autocd?)))))
          (when fragment
            (setting
             (home-zsh-recipe
              (zshrc fragment)))))

        (setting
         (home-zsh-recipe
          (zshrc (zshrc-order 'home-zsh/options 'home-zsh/aliases))))
        (let ((fragment
               (zshrc-fragment 'home-zsh/aliases
                               (string-append (serialize-shell-aliases
                                               (& shell-aliases)
                                               #:global? #f)
                                              (serialize-shell-aliases
                                               (& global-aliases)
                                               #:global? #t)))))
          (when fragment
            (setting
             (home-zsh-recipe
              (zshrc fragment)))))

        (setting
         (home-zsh-recipe
          (zshrc (zshrc-order 'home-zsh/aliases 'home-zsh/dir-hashes))))
        (let ((fragment
               (zshrc-fragment 'home-zsh/dir-hashes
                               (serialize-dir-hashes (& dir-hashes)))))
          (when fragment
            (setting
             (home-zsh-recipe
              (zshrc fragment)))))

        (setting
         (home-zsh-recipe
          (zshrc (zshrc-order 'home-zsh/dir-hashes 'home-zsh/prompt))))
        (setting
         (home-zsh-recipe
          (zshrc (zshrc-order 'home-zsh/prompt 'home-zsh/extra))))

        (for-each
         (lambda (entry)
           (setting
            (home-zsh-recipe
             (zshrc entry))))
         (& init))))

    (products (&)
      (when (& enable)
        (product
         (service
          home-zsh-service-type
          (home-zsh-configuration
            (package (& package))
            (xdg-flavor? (& xdg-flavor?))
            (environment-variables (& environment-variables))
            (zshenv
             (ordered-matters->text-files "home-zsh-zshenv"
                                          (& zshenv)))
            (zprofile
             (ordered-matters->text-files "home-zsh-zprofile"
                                          (& zprofile)))
            (zshrc
             (ordered-matters->text-files "home-zsh-zshrc"
                                          (& zshrc)))
            (zlogin
             (ordered-matters->text-files "home-zsh-zlogin"
                                          (& zlogin)))
            (zlogout
             (ordered-matters->text-files "home-zsh-zlogout"
                                          (& zlogout))))))))))
