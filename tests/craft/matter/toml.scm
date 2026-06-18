;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (tests craft matter toml)
  #:export (run-tests
            run-craft-matter-toml-tests)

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
  #:use-module ((craft matters toml)
                #:select (toml-matter)))

(define (run-tests)
  (test-begin "craft matter toml")

  (test-equal "toml-matter has its own matter type"
    'toml
    (matter-type-name (matter-type (toml-matter "add_newline = true\n"))))

  (test-equal "toml-matter accepts template-matter input opaquely"
    'toml
    (matter-type-name
     (matter-type
      (toml-matter
       (template-matter
        "[palette]\naqua = \"@COLOR_AQUA@\"\n"
        '(("COLOR_AQUA" . "#689d6a")))))))

  (test-end "craft matter toml"))

(define run-craft-matter-toml-tests run-tests)
