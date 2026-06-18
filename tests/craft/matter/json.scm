;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (tests craft matter json)
  #:export (run-tests
            run-craft-matter-json-tests)

  ;; Common
  #:use-module ((srfi srfi-64)
                #:select (test-begin
                          test-end
                          test-equal))
  ;; Frameworks
  #:use-module ((craft matter protocol)
                #:select (matter-type
                          matter-type-name))
  #:use-module ((craft matters json)
                #:select (json-matter))
  #:use-module ((craft matters template)
                #:select (template-matter)))

(define (run-tests)
  (test-begin "craft matter json")

  (test-equal "json-matter has its own matter type"
    'json
    (matter-type-name (matter-type (json-matter "{\"enabled\":true}"))))

  (test-equal "json-matter accepts template-matter input opaquely"
    'json
    (matter-type-name
     (matter-type
      (json-matter
       (template-matter
        "{\"color\":\"@COLOR@\"}"
        '(("COLOR" . "#689d6a")))))))

  (test-end "craft matter json"))

(define run-craft-matter-json-tests run-tests)
