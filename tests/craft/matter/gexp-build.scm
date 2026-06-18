;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (tests craft matter gexp-build)
  #:export (run-tests
            run-craft-matter-gexp-build-tests)

  ;; Common
  #:use-module ((ice-9 textual-ports)
                #:select (get-string-all))
  #:use-module ((srfi srfi-64)
                #:select (test-begin
                          test-end
                          test-equal))
  ;; Frameworks
  #:use-module ((craft matter)
                #:select (matter
                          matter-aspect))
  #:use-module ((craft matters template)
                #:select (template-matter))
  #:use-module ((craft matters text)
                #:select (text-matter))
  #:autoload (craft matters text gexp) (text-matter-file)
  #:autoload (guix gexp) (lower-object)
  #:autoload (guix store) (open-connection
                           run-with-store
                           set-build-options)
  #:autoload (guix derivations) (derivation->output-path
                                 build-derivations))

(define (guix-available?)
  (catch #t
         (lambda ()
           lower-object
           #t)
         (lambda _ #f)))

(define (run-tests)
  (cond
   ((not (getenv "RUN_GUIX_BUILD"))
    (format #t "Skipping craft matter gexp-build tests. Set RUN_GUIX_BUILD=1 to run.\n"))
   ((not (guix-available?))
    (format #t "Skipping craft matter gexp-build tests: module (guix gexp) is not available.\n"))
   (else
    (define (build-and-read store file-like)
      (let ((drv (run-with-store store (lower-object file-like))))
        (build-derivations store (list drv))
        (call-with-input-file (derivation->output-path drv)
          get-string-all)))

    (let ((store (open-connection)))
      (test-begin "craft matter gexp-build")

      (set-build-options store #:use-substitutes? #f)

      (test-equal "build-side text-matter-file writes text-matter"
        "hello\n"
        (build-and-read store (text-matter-file "hello.txt" (text-matter "hello\n"))))

      (test-equal "build-side template-matter supports matter-aspect bindings"
        "color=#689d6a\n"
        (let ((theme (matter '(("palette" . (("aqua" . "#689d6a")))))))
          (build-and-read
           store
           (text-matter-file
            "template-ref.txt"
            (template-matter
             "color=@COLOR_AQUA@\n"
             `(("COLOR_AQUA" . ,(matter-aspect theme '("palette" "aqua")))))))))

      (test-equal "build-side template-matter supports custom pattern"
        "color=#689d6a\n"
        (build-and-read
         store
         (text-matter-file
          "template-custom.txt"
          (template-matter
           "color=${COLOR_AQUA}\n"
           '(("COLOR_AQUA" . "#689d6a"))
           #:pattern (cons "\\$\\{([^}]+)\\}" 1)))))

      (test-end "craft matter gexp-build")))))

(define run-craft-matter-gexp-build-tests run-tests)
