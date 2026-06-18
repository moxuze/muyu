;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (tests craft matter yaml gexp)
  #:export (run-tests
            run-craft-matter-yaml-gexp-tests)

  ;; Common
  #:use-module ((srfi srfi-64)
                #:select (test-assert
                          test-begin
                          test-end
                          test-error))
  ;; Frameworks
  #:use-module ((craft matter)
                #:select (matter))
  #:autoload (guix gexp) (computed-file)
  #:autoload (craft matters yaml gexp) (yaml-matter-file))

(define (guix-available?)
  (catch #t
         (lambda ()
           computed-file
           #t)
         (lambda _ #f)))

(define (run-tests)
  (if (not (guix-available?))
      (format #t "Skipping craft matter yaml gexp tests: module (guix gexp) is not available.\n")
      (begin
        (test-begin "craft matter yaml gexp")

        (test-assert "yaml-matter-file returns a Guix file-like object"
          (yaml-matter-file
           "theme.yaml"
           (matter '(("palette" . (("aqua" . "#689d6a")))))))

        (test-error "yaml-matter-file requires a string name" #t
                    (yaml-matter-file #f (matter '())))

        (test-end "craft matter yaml gexp"))))

(define run-craft-matter-yaml-gexp-tests run-tests)
