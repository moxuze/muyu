;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (craft matters text)
  #:export (text-matter)

  ;; Frameworks
  #:use-module ((craft matter protocol)
                #:select (make-matter
                          make-matter-type)))

(define %text-matter-type
  (make-matter-type
   'text
   '((craft matters text gexp) . %text-matter-gexp-handler)))

(define (text-matter input)
  (make-matter %text-matter-type input))
