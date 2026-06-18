;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (tests craft guix)
  #:export (run-craft-guix-tests)

  ;; Common
  #:use-module ((srfi srfi-64)
                #:select (test-runner-fail-count
                          test-runner-simple
                          test-runner-xpass-count
                          test-with-runner))
  ;; Tests
  #:autoload (tests craft matter gexp) (run-craft-matter-gexp-tests)
  #:autoload (tests craft matter toml gexp) (run-craft-matter-toml-gexp-tests)
  #:autoload (tests craft matter json gexp) (run-craft-matter-json-gexp-tests)
  #:autoload (tests craft matter yaml gexp) (run-craft-matter-yaml-gexp-tests))

(define (run-test-thunks thunks)
  (for-each (lambda (thunk) (thunk)) thunks))

(define (run-with-runner thunk)
  (let ((runner (test-runner-simple)))
    (test-with-runner runner
                      (thunk))
    (zero? (+ (test-runner-fail-count runner)
              (test-runner-xpass-count runner)))))

(define (run-craft-guix-tests)
  (run-with-runner
   (lambda ()
     (run-test-thunks
      (list (lambda () (run-craft-matter-gexp-tests))
            (lambda () (run-craft-matter-toml-gexp-tests))
            (lambda () (run-craft-matter-json-gexp-tests))
            (lambda () (run-craft-matter-yaml-gexp-tests)))))))
