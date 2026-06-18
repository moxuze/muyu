;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (craft matters template)
  #:export (%default-template-pattern
            template-matter)

  ;; Frameworks
  #:use-module ((craft matter protocol)
                #:select (make-matter
                          make-matter-type)))


;; Autoconf-like @VAR@ syntax.  Do not match arbitrary text between two
;; at-signs: a template key must look like a shell/C identifier.  This keeps
;; literal prompt fragments such as "[@](...)" untouched.
(define %default-template-pattern
  (cons "@([A-Za-z_][A-Za-z0-9_]*)@" 1))

(define %template-matter-type
  (make-matter-type
   'template
   '((craft matters template gexp) . %template-matter-gexp-handler)))

;; REST is a lightweight keyword parser for #:pattern without depending on
;; optional keyword modules at run time.
(define (template-matter template bindings . rest)
  (let ((pattern (let loop ((xs rest))
                   (cond
                    ((null? xs) #f)
                    ((and (pair? xs) (eq? (car xs) #:pattern) (pair? (cdr xs)))
                     (cadr xs))
                    (else (loop (cdr xs)))))))
    (make-matter %template-matter-type
                 `((template . ,template)
                   (bindings . ,bindings)
                   (pattern . ,pattern)))))
