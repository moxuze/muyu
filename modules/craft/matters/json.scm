;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (craft matters json)
  #:export (json-matter)

  ;; Frameworks
  #:use-module ((craft matter protocol)
                #:select (make-matter
                          make-matter-type))
  #:use-module ((craft matters text)
                #:select (text-matter)))

(define %json-matter-type
  (make-matter-type
   'json
   '((craft matters json gexp) . %json-matter-gexp-handler)))

(define (json-matter input)
  (make-matter %json-matter-type
               (text-matter input)))
