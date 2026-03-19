;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (muyu utils go)
  #:export (go-inputs
            muyu-go-inputs)

  ;; commmon
  #:use-module ((srfi srfi-26)
                #:select (cut))
  ;; frameworks
  #:use-module ((guix diagnostics)
                #:select (warning))
  #:use-module ((guix i18n)
                #:select (G_)))

(define* (go-inputs name #:key (module '(muyu packages go-libs)))
  "Lookup Go inputs for NAME defined in MODULE, return an empty list if
unavailable."
  (let ((lookup (module-ref (resolve-interface module) 'lookup-go-inputs)))
    (or (lookup name)
        (begin
          (warning (G_ "no Go inputs available for '~a'~%") name)
          '()))))

(define muyu-go-inputs
  (cut go-inputs <>))
