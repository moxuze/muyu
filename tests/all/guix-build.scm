;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (tests all guix-build)
  #:export (run-all-guix-build-tests)

  ;; Tests
  #:autoload (tests craft guix-build) (run-craft-guix-build-tests))

(define (run-all-guix-build-tests)
  (run-craft-guix-build-tests))
