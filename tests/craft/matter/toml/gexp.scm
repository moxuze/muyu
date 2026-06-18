;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (tests craft matter toml gexp)
  #:export (run-tests
            run-craft-matter-toml-gexp-tests)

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
  #:autoload (craft matters toml gexp) (toml-matter-file))

(define (guix-available?)
  (catch #t
         (lambda ()
           computed-file
           #t)
         (lambda _ #f)))

(define (run-tests)
  (if (not (guix-available?))
      (format #t "Skipping craft matter toml gexp tests: module (guix gexp) is not available.\n")
      (begin
        (test-begin "craft matter toml gexp")

        (test-assert "toml-matter-file returns a Guix file-like object"
          (toml-matter-file
           "theme.toml"
           (matter '(("palette" . (("aqua" . "#689d6a")))))))

        (test-error "toml-matter-file requires a string name" #t
                    (toml-matter-file #f (matter '())))

        (test-end "craft matter toml gexp"))))

(define run-craft-matter-toml-gexp-tests run-tests)
