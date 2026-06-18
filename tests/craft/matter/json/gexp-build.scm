;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (tests craft matter json gexp-build)
  #:export (run-tests
            run-craft-matter-json-gexp-build-tests)

  ;; Common
  #:use-module ((ice-9 textual-ports)
                #:select (get-string-all))
  #:use-module ((srfi srfi-64)
                #:select (test-begin
                          test-end
                          test-equal))
  ;; Frameworks
  #:use-module ((craft matter)
                #:select (matter
                          matter-fuse))
  #:use-module ((craft matters json)
                #:select (json-matter))
  #:use-module ((craft matters template)
                #:select (template-matter))
  #:autoload (craft matters json gexp) (json-matter-file)
  #:autoload (guix gexp) (lower-object)
  #:autoload (guix store) (open-connection
                           run-with-store
                           set-build-options)
  #:autoload (guix derivations) (derivation->output-path
                                 build-derivations))

(define (guix-available?)
  (catch #t
         (lambda ()
           lower-object
           #t)
         (lambda _ #f)))

(define (run-tests)
  (cond
   ((not (getenv "RUN_GUIX_BUILD"))
    (format #t "Skipping craft matter json gexp-build tests. Set RUN_GUIX_BUILD=1 to run.\n"))
   ((not (guix-available?))
    (format #t "Skipping craft matter json gexp-build tests: module (guix gexp) is not available.\n"))
   (else
    (define (build-and-read store file-like)
      (let ((drv (run-with-store store (lower-object file-like))))
        (build-derivations store (list drv))
        (call-with-input-file (derivation->output-path drv)
          get-string-all)))

    (let ((store (open-connection)))
      (test-begin "craft matter json gexp-build")

      (set-build-options store #:use-substitutes? #f)

      (test-equal "builds json-matter-file with build-side merge"
        "{\n  \"palette\": {\n    \"aqua\": \"#689d6a\",\n    \"red\": \"#cc241d\"\n  }\n}"
        (build-and-read
         store
         (json-matter-file
          "theme.json"
          (matter-fuse
           (json-matter "{\"palette\":{\"aqua\":\"#689d6a\"}}")
           (matter '(("palette" . (("red" . "#cc241d")))))))))

      (test-equal "builds json-matter-file with templated JSON input"
        "{\n  \"palette\": {\n    \"aqua\": \"#689d6a\"\n  }\n}"
        (build-and-read
         store
         (json-matter-file
          "theme-template.json"
          (json-matter
           (template-matter
            "{\"palette\":{\"aqua\":\"@COLOR_AQUA@\"}}"
            '(("COLOR_AQUA" . "#689d6a")))))))

      (test-end "craft matter json gexp-build")))))

(define run-craft-matter-json-gexp-build-tests run-tests)
