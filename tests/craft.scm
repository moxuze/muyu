;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (tests craft)
  #:export (run-craft-tests)

  ;; Common
  #:use-module ((srfi srfi-64)
                #:select (test-runner-fail-count
                          test-runner-simple
                          test-runner-xpass-count
                          test-with-runner))
  ;; Tests
  #:autoload (tests craft build) (run-craft-build-tests)
  #:autoload (tests craft matter) (run-craft-matter-tests)
  #:autoload (tests craft matter template) (run-craft-matter-template-tests)
  #:autoload (tests craft matter toml) (run-craft-matter-toml-tests)
  #:autoload (tests craft matter json) (run-craft-matter-json-tests)
  #:autoload (tests craft matter yaml) (run-craft-matter-yaml-tests)
  #:autoload (tests craft recipe) (run-craft-recipe-tests))

(define (run-test-thunks thunks)
  (for-each (lambda (thunk) (thunk)) thunks))

(define (run-with-runner thunk)
  (let ((runner (test-runner-simple)))
    (test-with-runner runner
                      (thunk))
    (zero? (+ (test-runner-fail-count runner)
              (test-runner-xpass-count runner)))))

(define (run-craft-tests)
  (run-with-runner
   (lambda ()
     (run-test-thunks
      (list (lambda () (run-craft-build-tests))
            (lambda () (run-craft-matter-tests))
            (lambda () (run-craft-matter-template-tests))
            (lambda () (run-craft-matter-toml-tests))
            (lambda () (run-craft-matter-json-tests))
            (lambda () (run-craft-matter-yaml-tests))
            (lambda () (run-craft-recipe-tests)))))))
