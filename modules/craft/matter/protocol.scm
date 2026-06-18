;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (craft matter protocol)
  #:export (make-matter-type
            matter-type?
            matter-type-gexp-handler-binding
            matter-type-name

            make-matter
            matter?
            matter-payload
            matter-type)

  ;; Common
  #:use-module ((srfi srfi-9)
                #:select (define-record-type)))

(define-record-type <matter-type>
  (make-raw-matter-type name gexp-handler-binding)
  matter-type?
  (name                 matter-type-name)
  (gexp-handler-binding matter-type-gexp-handler-binding))

(define (valid-gexp-handler-binding? binding)
  (and (pair? binding)
       (list? (car binding))
       (symbol? (cdr binding))))

(define (make-matter-type name gexp-handler-binding)
  (unless (symbol? name)
    (error "make-matter-type: name must be a symbol" name))
  (when gexp-handler-binding
    (unless (valid-gexp-handler-binding? gexp-handler-binding)
      (error "make-matter-type: invalid gexp handler binding"
             gexp-handler-binding)))
  (make-raw-matter-type name gexp-handler-binding))

(define-record-type <matter>
  (make-raw-matter type payload)
  matter?
  (type    matter-type)
  (payload matter-payload))

(define (make-matter type payload)
  (unless (matter-type? type)
    (error "make-matter: expected matter type" type))
  (make-raw-matter type payload))
