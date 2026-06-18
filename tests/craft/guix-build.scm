;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (tests craft guix-build)
  #:export (run-craft-guix-build-tests)

  ;; Common
  #:use-module ((srfi srfi-64)
                #:select (test-runner-fail-count
                          test-runner-simple
                          test-runner-xpass-count
                          test-with-runner))
  ;; Tests
  #:autoload (tests craft matter gexp-build) (run-craft-matter-gexp-build-tests)
  #:autoload (tests craft matter toml gexp-build) (run-craft-matter-toml-gexp-build-tests)
  #:autoload (tests craft matter json gexp-build) (run-craft-matter-json-gexp-build-tests)
  #:autoload (tests craft matter yaml gexp-build) (run-craft-matter-yaml-gexp-build-tests))

(define (run-test-thunks thunks)
  (for-each (lambda (thunk) (thunk)) thunks))

(define (run-with-runner thunk)
  (let ((runner (test-runner-simple)))
    (test-with-runner runner
                      (thunk))
    (zero? (+ (test-runner-fail-count runner)
              (test-runner-xpass-count runner)))))

(define (run-craft-guix-build-tests)
  (run-with-runner
   (lambda ()
     (run-test-thunks
      (list (lambda () (run-craft-matter-gexp-build-tests))
            (lambda () (run-craft-matter-toml-gexp-build-tests))
            (lambda () (run-craft-matter-json-gexp-build-tests))
            (lambda () (run-craft-matter-yaml-gexp-build-tests)))))))
