;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (tests craft matter json gexp)
  #:export (run-tests
            run-craft-matter-json-gexp-tests)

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
  #:autoload (craft matters json gexp) (json-matter-file))

(define (guix-available?)
  (catch #t
         (lambda ()
           computed-file
           #t)
         (lambda _ #f)))

(define (run-tests)
  (if (not (guix-available?))
      (format #t "Skipping craft matter json gexp tests: module (guix gexp) is not available.\n")
      (begin
        (test-begin "craft matter json gexp")

        (test-assert "json-matter-file returns a Guix file-like object"
          (json-matter-file
           "theme.json"
           (matter '(("palette" . (("aqua" . "#689d6a")))))))

        (test-error "json-matter-file requires a string name" #t
                    (json-matter-file #f (matter '())))

        (test-end "craft matter json gexp"))))

(define run-craft-matter-json-gexp-tests run-tests)
