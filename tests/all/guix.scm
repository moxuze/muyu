;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (tests all guix)
  #:export (run-all-guix-tests)

  ;; Tests
  #:autoload (tests craft guix) (run-craft-guix-tests))

(define (run-all-guix-tests)
  (run-craft-guix-tests))
