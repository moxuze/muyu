;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (tests craft matter toml gexp-build)
  #:export (run-tests
            run-craft-matter-toml-gexp-build-tests)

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
  #:use-module ((craft matters template)
                #:select (template-matter))
  #:use-module ((craft matters toml)
                #:select (toml-matter))
  #:autoload (craft matters toml gexp) (toml-matter-file)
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
    (format #t "Skipping craft matter toml gexp-build tests. Set RUN_GUIX_BUILD=1 to run.\n"))
   ((not (guix-available?))
    (format #t "Skipping craft matter toml gexp-build tests: module (guix gexp) is not available.\n"))
   (else
    (define (build-and-read store file-like)
      (let ((drv (run-with-store store (lower-object file-like))))
        (build-derivations store (list drv))
        (call-with-input-file (derivation->output-path drv)
          get-string-all)))

    (let ((store (open-connection)))
      (test-begin "craft matter toml gexp-build")

      (set-build-options store #:use-substitutes? #f)

      (test-equal "builds toml-matter-file with build-side merge"
        "[palette]\naqua = \"#689d6a\"\nred = \"#cc241d\"\n"
        (build-and-read
         store
         (toml-matter-file
          "theme.toml"
          (matter-fuse
           (toml-matter "[palette]\naqua = \"#689d6a\"\n")
           (matter '(("palette" . (("red" . "#cc241d")))))))))

      (test-equal "builds toml-matter-file with three-way build-side merge"
        "add_newline = true\n[palette]\naqua = \"#689d6a\"\nred = \"#cc241d\"\n[character]\nsuccess_symbol = \"ok\"\n"
        (build-and-read
         store
         (toml-matter-file
          "three-way-theme.toml"
          (matter-fuse
           (toml-matter "[palette]\naqua = \"#689d6a\"\n")
           (matter '(("palette" . (("red" . "#cc241d")))))
           (matter '(("add_newline" . #t)
                     ("character"
                      ("success_symbol" . "ok"))))))))

      (test-equal "builds toml-matter-file with templated TOML input"
        "[palette]\naqua = \"#689d6a\"\n"
        (build-and-read
         store
         (toml-matter-file
          "theme-template.toml"
          (toml-matter
           (template-matter
            "[palette]\naqua = \"@COLOR_AQUA@\"\n"
            '(("COLOR_AQUA" . "#689d6a")))))))

      (test-end "craft matter toml gexp-build")))))

(define run-craft-matter-toml-gexp-build-tests run-tests)
