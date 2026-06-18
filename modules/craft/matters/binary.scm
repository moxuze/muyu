;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (craft matters binary)
  #:export (binary-matter)

  ;; Frameworks
  #:use-module ((craft matter protocol)
                #:select (make-matter
                          make-matter-type)))

(define %binary-matter-type
  (make-matter-type
   'binary
   '((craft matters binary gexp) . %binary-matter-gexp-handler)))

(define (binary-matter input)
  (make-matter %binary-matter-type input))
