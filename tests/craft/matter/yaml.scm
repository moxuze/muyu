;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (tests craft matter yaml)
  #:export (run-tests
            run-craft-matter-yaml-tests)

  ;; Common
  #:use-module ((srfi srfi-64)
                #:select (test-begin
                          test-end
                          test-equal))
  ;; Frameworks
  #:use-module ((craft matter protocol)
                #:select (matter-type
                          matter-type-name))
  #:use-module ((craft matters template)
                #:select (template-matter))
  #:use-module ((craft matters yaml)
                #:select (yaml-matter)))

(define (run-tests)
  (test-begin "craft matter yaml")

  (test-equal "yaml-matter has its own matter type"
    'yaml
    (matter-type-name (matter-type (yaml-matter "enabled: true\n"))))

  (test-equal "yaml-matter accepts template-matter input opaquely"
    'yaml
    (matter-type-name
     (matter-type
      (yaml-matter
       (template-matter
        "color: @COLOR@\n"
        '(("COLOR" . "#689d6a")))))))

  (test-end "craft matter yaml"))

(define run-craft-matter-yaml-tests run-tests)
