;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (muyu packages minor-activation-helpers)
  #:export (guix-home-minor-activate)

  ;; frameworks
  #:use-module ((guix build-system trivial)
                #:select (trivial-build-system))
  #:use-module ((guix gexp)
                #:select (gexp
                          program-file
                          with-imported-modules))
  #:use-module ((guix licenses)
                #:prefix license:)
  #:use-module ((guix modules)
                #:select (source-module-closure))
  #:use-module ((guix packages)
                #:select (package))
  ;; packages
  #:use-module ((gnu packages guile)
                #:select (guile-3.0)))

(define (computed-guix-home-minor-activate-script guile)
  (program-file
   "guix-home-minor-activate"
   (with-imported-modules (source-module-closure '(guix profiles))
     #~(let ((args   (command-line))
             (script (string-append (@ (guix profiles) %profile-directory)
                                    "/guix-home/minor-activate")))
         (cond
          (((negate file-exists?) script)
           (format
            #t
            "It seems like ~s does not exist.
  Did you configure `home-minor-activation-service-type' in `home-environment'?
  Remember not to install the `guix-home-minor-activate' package directly.~%"
            script))
          ((memv (length args) '(1 2))
           (apply system* script (cdr args)))
          (else
           (format
            #t
            "Usage: guix-home-minor-activate [home-minor-environment-id]~%")))))
   #:guile guile))

(define guix-home-minor-activate
  (package
    (name "guix-home-minor-activate")
    (version "0.1.0")
    (source #f)
    (build-system trivial-build-system)
    (arguments
     (list #:modules '((guix build utils))
           #:builder
           #~(begin
               (use-modules (guix build utils))
               (let ((bin (string-append #$output "/bin")))
                 (mkdir-p bin)
                 (copy-file #$(computed-guix-home-minor-activate-script
                               guile-3.0)
                            (string-append bin "/guix-home-minor-activate"))))))
    (home-page #f)
    (synopsis "Activate your configured home minor environments by ID")
    (description "A helper used by @code{home-minor-activation-service-type}
can activate your configured home minor environments by ID.
DO NOT INSTALL THIS PACKAGE DIRECTLY.")
    (license license:gpl3+)))
