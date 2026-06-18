;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (tests all)
  #:export (run-all-tests)

  ;; Tests
  #:autoload (tests craft) (run-craft-tests))

(define (run-all-tests)
  (run-craft-tests))
