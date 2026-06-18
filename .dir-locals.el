;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

;; This file keeps Muyu's Scheme indentation close to GNU Guix.  The
;; Guix-derived block copies rules from Guix's .dir-locals.el for forms that
;; are common or relevant to this project.  The Muyu-specific block declares
;; project-only forms, files, and protected local DSLs.

((nil
  . ((fill-column . 78)
     (tab-width . 8)
     (sentence-end-double-space . t)))

 (scheme-mode
  .
  ((indent-tabs-mode . nil)

   ;; Guix-derived: gexp reader syntax.
   (eval . (modify-syntax-entry ?~ "'"))
   (eval . (modify-syntax-entry ?$ "'"))
   (eval . (modify-syntax-entry ?+ "'"))

   ;; Guix-derived: common Scheme / Guix forms.
   (eval . (put 'set-record-type-printer! 'scheme-indent-function 1))
   (eval . (put 'eval-when 'scheme-indent-function 1))
   (eval . (put 'call-with-prompt 'scheme-indent-function 1))
   (eval . (put 'test-assert 'scheme-indent-function 1))
   (eval . (put 'test-assertm 'scheme-indent-function 1))
   (eval . (put 'test-equalm 'scheme-indent-function 1))
   (eval . (put 'test-equal 'scheme-indent-function 1))
   (eval . (put 'test-eq 'scheme-indent-function 1))
   (eval . (put 'call-with-input-string 'scheme-indent-function 1))
   (eval . (put 'call-with-port 'scheme-indent-function 1))
   (eval . (put 'guard 'scheme-indent-function 1))
   (eval . (put 'lambda* 'scheme-indent-function 1))
   (eval . (put 'peekable-lambda 'scheme-indent-function 1))
   (eval . (put 'substitute* 'scheme-indent-function 1))
   (eval . (put 'match-record 'scheme-indent-function 3))
   (eval . (put 'match-record-lambda 'scheme-indent-function 2))
   (eval . (put 'with-fluids 'scheme-indent-function 2))
   (eval . (put 'let-keywords 'scheme-indent-function 3))
   (eval . (put 'modify-inputs 'scheme-indent-function 1))
   (eval . (put 'replace 'scheme-indent-function 1))
   (eval . (put 'modify-phases 'scheme-indent-function 1))
   (eval . (put 'add-before 'scheme-indent-function 2))
   (eval . (put 'add-after 'scheme-indent-function 2))
   (eval . (put 'modify-services 'scheme-indent-function 1))
   (eval . (put 'with-directory-excursion 'scheme-indent-function 1))
   (eval . (put 'with-file-lock 'scheme-indent-function 1))
   (eval . (put 'with-file-lock/no-wait 'scheme-indent-function 1))
   (eval . (put 'with-profile-lock 'scheme-indent-function 1))
   (eval . (put 'with-writable-file 'scheme-indent-function 2))
   (eval . (put 'package/inherit 'scheme-indent-function 1))
   (eval . (put 'substitute-keyword-arguments
                'scheme-indent-function 1))
   (eval . (put 'with-store 'scheme-indent-function 1))
   (eval . (put 'with-store/non-blocking 'scheme-indent-function 1))
   (eval . (put 'with-external-store 'scheme-indent-function 1))
   (eval . (put 'with-error-handling 'scheme-indent-function 0))
   (eval . (put 'with-mutex 'scheme-indent-function 1))
   (eval . (put 'with-atomic-file-output 'scheme-indent-function 1))
   (eval . (put 'call-with-compressed-output-port
                'scheme-indent-function 2))
   (eval . (put 'call-with-decompressed-port 'scheme-indent-function 2))
   (eval . (put 'call-with-gzip-input-port 'scheme-indent-function 1))
   (eval . (put 'call-with-gzip-output-port 'scheme-indent-function 1))
   (eval . (put 'call-with-lzip-input-port 'scheme-indent-function 1))
   (eval . (put 'call-with-lzip-output-port 'scheme-indent-function 1))
   (eval . (put 'signature-case 'scheme-indent-function 1))
   (eval . (put 'emacs-batch-eval 'scheme-indent-function 0))
   (eval . (put 'emacs-batch-edit-file 'scheme-indent-function 1))
   (eval . (put 'emacs-substitute-sexps 'scheme-indent-function 1))
   (eval . (put 'emacs-substitute-variables 'scheme-indent-function 1))
   (eval . (put 'with-derivation-narinfo 'scheme-indent-function 1))
   (eval . (put 'with-derivation-substitute 'scheme-indent-function 2))
   (eval . (put 'with-status-report 'scheme-indent-function 1))
   (eval . (put 'with-status-verbosity 'scheme-indent-function 1))
   (eval . (put 'with-build-handler 'scheme-indent-function 1))
   (eval . (put 'mlambda 'scheme-indent-function 1))
   (eval . (put 'mlambdaq 'scheme-indent-function 1))
   (eval . (put 'syntax-parameterize 'scheme-indent-function 1))
   (eval . (put 'with-monad 'scheme-indent-function 1))
   (eval . (put 'mbegin 'scheme-indent-function 1))
   (eval . (put 'mwhen 'scheme-indent-function 1))
   (eval . (put 'munless 'scheme-indent-function 1))
   (eval . (put 'mlet* 'scheme-indent-function 2))
   (eval . (put 'mlet 'scheme-indent-function 2))
   (eval . (put 'state-parameterize 'scheme-indent-function 2))
   (eval . (put 'store-parameterize 'scheme-indent-function 2))
   (eval . (put 'run-with-store 'scheme-indent-function 1))
   (eval . (put 'run-with-state 'scheme-indent-function 1))
   (eval . (put 'wrap-program 'scheme-indent-function 1))
   (eval . (put 'wrap-script 'scheme-indent-function 1))
   (eval . (put 'with-imported-modules 'scheme-indent-function 1))
   (eval . (put 'with-extensions 'scheme-indent-function 1))
   (eval . (put 'with-parameters 'scheme-indent-function 1))
   (eval . (put 'let-system 'scheme-indent-function 1))
   (eval . (put 'with-build-variables 'scheme-indent-function 2))
   (eval . (put 'with-database 'scheme-indent-function 2))
   (eval . (put 'call-with-database 'scheme-indent-function 1))
   (eval . (put 'call-with-transaction 'scheme-indent-function 1))
   (eval . (put 'call-with-retrying-transaction
                'scheme-indent-function 1))
   (eval . (put 'call-with-container 'scheme-indent-function 1))
   (eval . (put 'container-excursion 'scheme-indent-function 1))
   (eval . (put 'eventually 'scheme-indent-function 1))
   (eval . (put 'call-with-progress-reporter 'scheme-indent-function 1))
   (eval . (put 'with-repository 'scheme-indent-function 2))
   (eval . (put 'with-temporary-git-repository
                'scheme-indent-function 2))
   (eval . (put 'with-served-git-repository 'scheme-indent-function 2))
   (eval . (put 'with-environment-variables 'scheme-indent-function 1))
   (eval . (put 'with-fresh-gnupg-setup 'scheme-indent-function 1))
   (eval . (put 'with-paginated-output-port 'scheme-indent-function 1))
   (eval . (put 'with-shepherd-action 'scheme-indent-function 3))
   (eval . (put 'with-http-server 'scheme-indent-function 1))

   ;; Guix-derived: record constructors used or expected in this project.
   (eval . (put 'build-system 'scheme-indent-function 0))
   (eval . (put 'git-reference 'scheme-indent-function 0))
   (eval . (put 'home-bash-configuration 'scheme-indent-function 0))
   (eval . (put 'home-bash-extension 'scheme-indent-function 0))
   (eval . (put 'home-environment 'scheme-indent-function 0))
   (eval . (put 'home-fish-configuration 'scheme-indent-function 0))
   (eval . (put 'home-fish-extension 'scheme-indent-function 0))
   (eval . (put 'home-zsh-configuration 'scheme-indent-function 0))
   (eval . (put 'home-zsh-extension 'scheme-indent-function 0))
   (eval . (put 'origin 'scheme-indent-function 0))
   (eval . (put 'package 'scheme-indent-function 0))
   (eval . (put 'search-path-specification 'scheme-indent-function 0))
   (eval . (put 'service-type 'scheme-indent-function 0))
   (eval . (put 'home-zsh-configuration 'scheme-indent-function 0))
   (eval . (put 'home-zsh-extension 'scheme-indent-function 0))

   ;; Muyu-specific: project-local variables consumed by the formatter and
   ;; by interactive Emacs indentation.  Do not move these into
   ;; scripts/format-scheme.el; .dir-locals.el is the source of truth.
   (eval . (setq-local muyu-format-skip-file-regexp
                        (regexp-opt
                         '("/modules/muyu/packages/rust-crates.scm"))))
   (eval . (setq-local muyu-format-protected-form-operators
                        '("go-install/copy"
                          "go-install-license-files-phase/gnu"
                          "go-install-phase/copy"
                          "go-unpack-phase/gnu"
                          "icon-install-phase"
                          "rust-install/copy"
                          "rust-install-phase/copy")))

   ;; Muyu-specific: helpers for preserving project-local DSL layout.
   (eval .
         (defun muyu-format-skip-buffer-p ()
           "Return non-nil when the current buffer should not be formatted."
           (and buffer-file-name
                (boundp 'muyu-format-skip-file-regexp)
                (stringp muyu-format-skip-file-regexp)
                (string-match-p muyu-format-skip-file-regexp
                                buffer-file-name))))
   (eval .
         (defun muyu-scheme-forward-space-and-comments ()
           "Move forward across whitespace and line comments."
           (let ((moved t))
             (while moved
               (setq moved nil)
               (skip-chars-forward " \t\n")
               (when (looking-at-p ";")
                 (forward-line 1)
                 (setq moved t))))))
   (eval .
         (defun muyu-scheme-forward-leading-form-if (name)
           "Move across the current form if it starts with symbol NAME."
           (when (looking-at
                  (concat "(\\s-*" (regexp-quote name) "\\_>"))
             (forward-sexp)
             t)))
   (eval .
         (defun muyu-scheme-end-of-leading-import-block ()
           "Return position after leading define-module/use-modules forms."
           (save-excursion
             (goto-char (point-min))
             (let ((end nil)
                   (moved t))
               (while moved
                 (setq moved nil)
                 (muyu-scheme-forward-space-and-comments)
                 (cond
                  ((muyu-scheme-forward-leading-form-if "define-module")
                   (setq end (point))
                   (setq moved t))
                  ((muyu-scheme-forward-leading-form-if "use-modules")
                   (setq end (point))
                   (setq moved t))))
               end))))
   (eval .
         (defun muyu-scheme-in-leading-import-block-p ()
           "Return non-nil when point is in the leading import block."
           (let ((end (muyu-scheme-end-of-leading-import-block)))
             (and end (< (line-beginning-position) end)))))
   (eval .
         (defun muyu-scheme-operator-at-paren (paren-position)
           "Return the operator symbol string after PAREN-POSITION."
           (save-excursion
             (goto-char (1+ paren-position))
             (skip-syntax-forward " ")
             (let ((start (point)))
               (skip-chars-forward "^ \t\n()")
               (when (< start (point))
                 (buffer-substring-no-properties start (point)))))))
   (eval .
         (defun muyu-scheme-in-protected-form-p ()
           "Return non-nil when point is inside a protected Muyu DSL form."
           (let ((operators (and (boundp 'muyu-format-protected-form-operators)
                                 muyu-format-protected-form-operators))
                 (protected nil)
                 (probe (save-excursion
                          (back-to-indentation)
                          (point))))
             (when operators
               (save-excursion
                 (let ((ppss (syntax-ppss probe)))
                   (while (and (nth 1 ppss) (not protected))
                     (when (member (muyu-scheme-operator-at-paren
                                    (nth 1 ppss))
                                   operators)
                       (setq protected t))
                     (goto-char (nth 1 ppss))
                     (setq ppss (syntax-ppss (1- (point))))))))
             protected)))
   (eval .
         (defun muyu-scheme-indent-line ()
           "Indent Scheme line unless Muyu project rules protect it."
           (interactive)
           (unless (or (muyu-format-skip-buffer-p)
                       (muyu-scheme-in-leading-import-block-p)
                       (muyu-scheme-in-protected-form-p))
             (funcall muyu-scheme-base-indent-line-function))))
   (eval .
         (unless (local-variable-p 'muyu-scheme-base-indent-line-function)
           (setq-local muyu-scheme-base-indent-line-function
                       indent-line-function)))
   (eval . (setq-local indent-line-function #'muyu-scheme-indent-line))

   ;; Muyu-specific: declaration/import layout.
   (eval . (put 'use-modules 'scheme-indent-function 0))

   ;; Muyu-specific: project-local body forms.
   (eval . (put 'with-atomic-file-replacement 'scheme-indent-function 1))

   ;; Muyu-specific: record-like constructors.
   (eval . (put 'home-minor-activation-configuration 'scheme-indent-function 0))
   (eval . (put 'home-minor-environment 'scheme-indent-function 0))

   ;; Muyu-specific: craft recipe DSL body forms.
   (eval . (put 'recipe 'scheme-indent-function 1))
   (eval . (put 'options 'scheme-indent-function 0))
   (eval . (put 'settings 'scheme-indent-function 1))
   (eval . (put 'products 'scheme-indent-function 1)))))
