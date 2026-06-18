;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (craft matters yaml)
  #:export (yaml-matter)

  ;; Frameworks
  #:use-module ((craft matter protocol)
                #:select (make-matter
                          make-matter-type))
  #:use-module ((craft matters text)
                #:select (text-matter)))

(define %yaml-matter-type
  (make-matter-type
   'yaml
   '((craft matters yaml gexp) . %yaml-matter-gexp-handler)))

(define (yaml-matter input)
  (make-matter %yaml-matter-type
               (text-matter input)))
