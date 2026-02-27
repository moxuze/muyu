;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (muyu utils cargo)
  #:export (muyu-cargo-inputs)

  ;; commmon
  #:use-module ((srfi srfi-26)
                #:select (cut))
  ;; frameworks
  #:use-module ((guix build-system cargo)
                #:select (cargo-inputs)))

(define muyu-cargo-inputs
  (cut cargo-inputs <> #:module '(muyu packages rust-crates)))
