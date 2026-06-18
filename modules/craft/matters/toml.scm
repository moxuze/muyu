;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (craft matters toml)
  #:export (toml-matter)

  ;; Frameworks
  #:use-module ((craft matter protocol)
                #:select (make-matter
                          make-matter-type))
  #:use-module ((craft matters text)
                #:select (text-matter)))

(define %toml-matter-type
  (make-matter-type
   'toml
   '((craft matters toml gexp) . %toml-matter-gexp-handler)))

(define (toml-matter input)
  (make-matter %toml-matter-type
               (text-matter input)))
