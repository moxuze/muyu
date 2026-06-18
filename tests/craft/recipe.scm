;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (tests craft recipe)
  #:export (run-tests
            run-craft-recipe-tests)

  ;; Common
  #:use-module ((srfi srfi-1)
                #:select (find))
  #:use-module ((srfi srfi-13)
                #:select (string-contains))
  #:use-module ((srfi srfi-64)
                #:select (test-assert
                          test-begin
                          test-end
                          test-equal
                          test-error
                          test-runner-current
                          test-with-runner))
  ;; Frameworks
  #:use-module ((craft recipe)
                #:select (combining
                          merge
                          options
                          order
                          ordering
                          produce
                          product
                          products
                          recipe
                          replace
                          revise
                          settings))
  #:use-module ((craft recipe protocol)
                #:select (make-option
                          make-option-revision
                          make-recipe
                          option-revision?
                          option-revision-apply
                          option-rule-apply
                          produce)
                #:prefix protocol:)
  #:use-module ((craft recipe rules ordering)
                #:select (order?
                          order-name)))

(define (mock-output name . fields)
  (cons name fields))

(define (output-ref outputs name)
  (find (lambda (output) (eq? name (car output))) outputs))

(define (output-option output key)
  (assq-ref (cdr output) key))

(define (output-option* setting-procedures output-name option-name)
  (output-option (output-ref (produce setting-procedures) output-name)
                 option-name))

(define helix-recipe
  (protocol:make-recipe
   'helix
   (options
     (enable boolean? #f)
     (theme string? "default"))
   #:products
   (lambda (ref)
     (if (ref helix-recipe 'enable)
         (list (mock-output 'helix
                            (cons 'theme
                                  (ref helix-recipe 'theme))))
         '()))))

(define zsh-recipe
  (recipe 'zsh
    (options
      (enable boolean? #f)
      (aliases list? '() (combining append))
      (init list? '() (ordering '(env plugins prompt late))))
    (products (&)
      (when (& enable)
        (product
         (mock-output 'zsh
                      (cons 'aliases (& aliases))
                      (cons 'init (& init))))))))

(define starship-recipe
  (recipe 'starship
    (options
      (enable boolean? #f)
      (zsh-integration boolean? #t))
    (products (&)
      (when (& enable)
        (product (mock-output 'starship))))
    (settings (&)
      (when (and (& enable)
                 (& zsh-integration)
                 (& zsh-recipe enable))
        (setting
         (zsh-recipe
          (init (order "eval starship"
                       #:name 'starship/zsh-init
                       #:at 'prompt))))))))

(define paths-recipe
  (recipe 'paths
    (options (&)
             (state-dir string? "/state")
             (history-file string?
                           (string-append (& state-dir) "/zsh/history")))
    (products (&)
      (product
       (mock-output 'paths
                    (cons 'state-dir (& state-dir))
                    (cons 'history-file (& history-file)))))))

(define theme-recipe
  (recipe 'theme
    (options
      (name string? "gruvbox"))
    (products)))

(define config-recipe
  (recipe 'config
    (options
      (data list? '() (combining merge)))
    (products (&)
      (product
       (mock-output 'config
                    (cons 'data (& data)))))))

(define starship-theme-recipe
  (recipe 'starship-theme
    (options (&)
             (palette string?
                      (string-append "from-" (& theme-recipe name))))
    (products (&)
      (product
       (mock-output 'starship-theme
                    (cons 'palette (& palette)))))))

(define cycle-a-recipe
  (recipe 'cycle-a
    (options (&)
             (x string? (& cycle-b-recipe y)))
    (products)))

(define cycle-b-recipe
  (recipe 'cycle-b
    (options (&)
             (y string? (& cycle-a-recipe x)))
    (products)))

(define local-target-recipe
  (recipe 'local-target
    (options
      (tag string? "original"))
    (products (&)
      (product
       (mock-output 'local-target
                    (cons 'tag (& tag)))))))

(define local-injector-recipe
  (recipe 'local-injector
    (options
      (enable boolean? #f))
    (settings (&)
      (when (& enable)
        (setting
         (local-target-recipe
          (tag "local")))))))

(define syntax-recipe
  (recipe 'syntax
    (options (&)
             (enable boolean? #f)
             (items list? '() (combining append))
             (when #t
               (option extra list? '(extra) (combining append)))
             (init list? '() (ordering '(head tail))))
    (products (&)
      (when (& enable)
        (product
         (mock-output 'syntax
                      (cons 'items (& items))
                      (cons 'extra (& extra))
                      (cons 'init (& init))))))))

(define (ordered-setting-name setting)
  (and (order? setting)
       (order-name setting)))

(define (captured-error-message thunk)
  (catch #t
         (lambda ()
           (thunk)
           #f)
         (lambda (key . args)
           (call-with-output-string
            (lambda (port)
              (apply display-error #f port args))))))

(define (error-message-contains? thunk needle)
  (let ((message (captured-error-message thunk)))
    (and message
         (string-contains message needle))))

(define (run-tests)
  (let ((runner (test-runner-current)))
    (test-with-runner
     runner
     (test-begin "recipe core")

     (test-equal "option default is used when omitted"
       "default"
       (output-option*
        (list (settings (helix-recipe (enable #t))))
        'helix
        'theme))

     (test-equal "replace is exported as a binary function"
       'new
       (replace 'old 'new))

     (test-assert "duplicate option error reports option and recipe names"
       (error-message-contains?
        (lambda ()
          (protocol:make-recipe
           'home-zsh
           (list (protocol:make-option 'enable boolean?
                                       (lambda (self ref) #f)
                                       (combining replace))
                 (protocol:make-option 'enable boolean?
                                       (lambda (self ref) #t)
                                       (combining replace)))))
        "duplicate option 'enable in recipe 'home-zsh"))

     (test-equal "protocol produce is exported"
       "default"
       (output-option
        (output-ref
         (protocol:produce
          (list (settings (helix-recipe (enable #t)))))
         'helix)
        'theme))

     (test-equal "protocol option revision is exported"
       '(default extra)
       (let ((revision
              (protocol:make-option-revision
               (lambda (default-setting accumulated-settings apply-rule)
                 (append accumulated-settings (list 'extra))))))
         (if (protocol:option-revision? revision)
             (protocol:option-revision-apply
              revision
              'default
              '(default)
              (lambda (settings) settings))
             'not-option-revision)))

     (test-equal "option rule interprets accumulated as one value"
       '(a b)
       (protocol:option-rule-apply (combining append)
                                   '((a) (b))))

     (test-equal "combining replace gives last-wins"
       "second"
       (output-option*
        (list (settings
                  (helix-recipe
                   (enable #t)
                   (theme "first")))
              (settings
                  (helix-recipe
                   (theme "second"))))
        'helix
        'theme))

     (test-equal "combining append composes ordinary values"
       '(("ll" . "ls -lah") ("gs" . "git status"))
       (output-option*
        (list (settings
                  (zsh-recipe
                   (enable #t)
                   (aliases '(("ll" . "ls -lah")))))
              (settings
                  (zsh-recipe
                   (aliases '(("gs" . "git status"))))))
        'zsh
        'aliases))

     (test-equal "merge is exported as a binary function"
       '((a . 2) (b . 3))
       (merge '((a . 1))
              '((a . 2) (b . 3))))

     (test-equal "combining merge overrides leaf values"
       '((theme . ((name . gruvbox)
                   (palette . ((bg . "#282828")
                               (fg . "#ffffff")))))
         (font . "sarasa"))
       (output-option*
        (list (settings
                  (config-recipe
                   (data '((theme . ((name . gruvbox)
                                     (palette . ((bg . "#282828")
                                                 (fg . "#ebdbb2")))))
                           (font . "monospace")))))
              (settings
                  (config-recipe
                   (data '((theme . ((palette . ((fg . "#ffffff")))))
                           (font . "sarasa"))))))
        'config
        'data))

     (test-equal "combining merge appends new keys and keeps old positions"
       '((a . 3) (b . 2) (c . 4))
       (output-option*
        (list (settings
                  (config-recipe
                   (data '((a . 1) (b . 2)))))
              (settings
                  (config-recipe
                   (data '((a . 3) (c . 4))))))
        'config
        'data))

     (test-equal "combining merge processes settings from left to right"
       '((a . ((x . 1) (y . 3) (z . 4))))
       (output-option*
        (list (settings
                  (config-recipe
                   (data '((a . ((x . 1)))))))
              (settings
                  (config-recipe
                   (data '((a . ((y . 2)))))))
              (settings
                  (config-recipe
                   (data '((a . ((y . 3) (z . 4))))))))
        'config
        'data))

     (test-equal "combining merge works with revise"
       '((a . 1) (b . 3))
       (output-option*
        (list (settings
                  (config-recipe
                   (data '((a . 1)))
                   (data '((b . 2)))
                   (data
                    (revise (default-setting accumulated-settings apply-rule)
                            (append accumulated-settings
                                    (list '((b . 3)))))))))
        'config
        'data))

     (test-error "combining merge rejects non-alist settings"
                 #t
                 (produce
                  (list (settings
                            (config-recipe
                             (data '(not-an-alist)))))))

     (test-equal "produce preserves setting procedure order"
       '(("a" . "A") ("b" . "B") ("a" . "A"))
       (output-option*
        (list (settings
                  (zsh-recipe
                   (enable #t)
                   (aliases '(("a" . "A")))))
              (settings
                  (zsh-recipe
                   (aliases '(("b" . "B")))))
              (settings
                  (zsh-recipe
                   (aliases
                    (revise (default-setting accumulated-settings apply-rule)
                            (append
                             accumulated-settings
                             (list (list-ref accumulated-settings 1))))))))
        'zsh
        'aliases))

     (test-equal "ordering orders accumulated settings"
       '("export EDITOR=hx" "source fzf" "eval starship")
       (output-option*
        (list (settings
                  (zsh-recipe
                   (enable #t)
                   (init (order "eval starship"
                                #:name 'starship/zsh-init
                                #:at 'prompt))))
              (settings
                  (zsh-recipe
                   (init (order "export EDITOR=hx"
                                #:name 'editor/env
                                #:at 'env))))
              (settings
                  (zsh-recipe
                   (init (order "source fzf"
                                #:name 'fzf/plugins
                                #:at 'plugins)))))
        'zsh
        'init))

     (test-equal "revise can append a setting"
       '("A" "B" "C")
       (output-option*
        (list (settings
                  (zsh-recipe
                   (enable #t)
                   (init (order "A" #:name 'a #:at 'env))
                   (init
                    (revise (default-setting accumulated-settings apply-rule)
                            (append accumulated-settings
                                    (list (order "B"
                                                 #:name 'b
                                                 #:at 'plugins)))))
                   (init (order "C" #:name 'c #:at 'prompt)))))
        'zsh
        'init))

     (test-equal "revise can compute the current option value"
       "gruvbox-dark"
       (output-option*
        (list (settings
                  (helix-recipe
                   (enable #t)
                   (theme "gruvbox")
                   (theme
                    (revise (default-setting accumulated-settings apply-rule)
                            (let ((current
                                   (apply-rule accumulated-settings)))
                              (append accumulated-settings
                                      (list (string-append current
                                                           "-dark")))))))))
        'helix
        'theme))

     (test-equal "revise can inspect accumulated settings and default"
       '(("ll" . "ls -lah") ("gs" . "git status"))
       (output-option*
        (list (settings
                  (zsh-recipe
                   (enable #t)
                   (aliases '(("ll" . "ls -lah")))
                   (aliases
                    (revise (default-setting accumulated-settings apply-rule)
                            (if (and (equal? default-setting '())
                                     (= (length accumulated-settings) 2))
                                (append accumulated-settings
                                        (list '(("gs" . "git status"))))
                                accumulated-settings))))))
        'zsh
        'aliases))

     (test-equal "revise can reset accumulated settings to default"
       '(("gs" . "git status"))
       (output-option*
        (list (settings
                  (zsh-recipe
                   (enable #t)
                   (aliases '(("ll" . "ls -lah")))
                   (aliases
                    (revise (default-setting accumulated-settings apply-rule)
                            (list default-setting)))
                   (aliases '(("gs" . "git status"))))))
        'zsh
        'aliases))

     (test-equal "revise can reuse the second-last accumulated setting"
       '(("a" . "A") ("b" . "B") ("c" . "C") ("b" . "B"))
       (output-option*
        (list (settings
                  (zsh-recipe
                   (enable #t)
                   (aliases '(("a" . "A")))
                   (aliases '(("b" . "B")))
                   (aliases '(("c" . "C")))
                   (aliases
                    (revise (default-setting accumulated-settings apply-rule)
                            (let ((n (length accumulated-settings)))
                              (if (< n 2)
                                  accumulated-settings
                                  (append
                                   accumulated-settings
                                   (list (list-ref accumulated-settings
                                                   (- n 2)))))))))))
        'zsh
        'aliases))

     (test-equal "revise can apply the option rule to explicit settings"
       '("A" "B" "C")
       (output-option*
        (list (settings
                  (zsh-recipe
                   (enable #t)
                   (init (order "A" #:name 'a #:at 'env))
                   (init
                    (revise (default-setting accumulated-settings apply-rule)
                            (if (equal?
                                 (apply-rule
                                  (list default-setting
                                        (order "B"
                                               #:name 'b
                                               #:at 'plugins)))
                                 '("B"))
                                (append accumulated-settings
                                        (list (order "B"
                                                     #:name 'b
                                                     #:at 'plugins)))
                                (append accumulated-settings
                                        (list (order "bad"
                                                     #:name 'bad
                                                     #:at 'late))))))
                   (init (order "C" #:name 'c #:at 'prompt)))))
        'zsh
        'init))

     (test-error "revise rejects nested revise values"
                 #t
                 (produce
                  (list (settings
                            (zsh-recipe
                             (enable #t)
                             (init
                              (revise (default-setting
                                        accumulated-settings
                                        apply-rule)
                                      (append
                                       accumulated-settings
                                       (list
                                        (revise (default-setting
                                                  accumulated-settings
                                                  apply-rule)
                                                (append
                                                 accumulated-settings
                                                 (list
                                                  (order "bad"
                                                         #:name 'bad
                                                         #:at 'env)))))))))))))

     (test-equal "option reader computes default from final local value"
       '("/tmp" "/tmp/zsh/history")
       (let ((out (output-ref
                   (produce
                    (list (settings
                              (paths-recipe
                               (state-dir "/tmp")))))
                   'paths)))
         (list (output-option out 'state-dir)
               (output-option out 'history-file))))

     (test-equal "option reader can read another recipe"
       "from-catppuccin"
       (output-option*
        (list (settings
                  (theme-recipe
                   (name "catppuccin")))
              (settings
                  (starship-theme-recipe)))
        'starship-theme
        'palette))

     (test-error "option dependency cycle is rejected"
                 #t
                 (produce
                  (list (settings
                            (cycle-a-recipe)))))

     (test-equal "recipe-local settings precede user settings"
       "user"
       (output-option*
        (list (settings
                  (local-injector-recipe
                   (enable #t))
                (local-target-recipe
                 (tag "user"))))
        'local-target
        'tag))

     (test-equal "recipe-local settings can inject another recipe"
       '("eval starship")
       (output-option*
        (list (settings
                  (zsh-recipe
                   (enable #t))
                (starship-recipe
                 (enable #t))))
        'zsh
        'init))

     (test-equal "top-level mixed syntax works in all sections"
       '((a b) (extra) ("start"))
       (let ((out
              (output-ref
               (produce
                (list (settings
                          (syntax-recipe
                           (enable #t)
                           (items '(a))
                           (items '(b))
                           (init (order "start"
                                        #:name 'start
                                        #:at 'head))))))
               'syntax)))
         (list (output-option out 'items)
               (output-option out 'extra)
               (output-option out 'init))))

     (test-error "combining option rejects ordered setting"
                 #t
                 (produce
                  (list (settings
                            (zsh-recipe
                             (enable #t)
                             (aliases (order '(bad)
                                             #:name 'bad
                                             #:at 'env)))))))

     (test-error "ordering rejects unknown relative order"
                 #t
                 (produce
                  (list (settings
                            (zsh-recipe
                             (enable #t)
                             (init (order "A"
                                          #:name 'a
                                          #:after 'missing)))))))

     (test-error "ordering rejects duplicate named value"
                 #t
                 (produce
                  (list (settings
                            (zsh-recipe
                             (enable #t)
                             (init (order "A" #:name 'a #:at 'env))
                             (init (order "B" #:name 'a #:at 'env)))))))

     (test-error "ordering option rejects non-order value"
                 #t
                 (produce
                  (list (settings
                            (zsh-recipe
                             (enable #t)
                             (init "not-order"))))))

     (test-error "unknown option is rejected"
                 #t
                 (produce
                  (list (settings
                            (helix-recipe
                             (enable #t)
                             (nope #t))))))

     (test-error "type error is rejected"
                 #t
                 (produce
                  (list (settings
                            (helix-recipe
                             (enable "yes"))))))

     (test-end "recipe core"))
    #t))

(define run-craft-recipe-tests run-tests)
