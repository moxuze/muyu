;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (tests craft matter yaml gexp-build)
  #:export (run-tests
            run-craft-matter-yaml-gexp-build-tests)

  ;; Common
  #:use-module ((ice-9 textual-ports)
                #:select (get-string-all))
  #:use-module ((srfi srfi-13)
                #:select (string-contains))
  #:use-module ((srfi srfi-64)
                #:select (test-assert
                          test-begin
                          test-end))
  ;; Frameworks
  #:use-module ((craft matter)
                #:select (matter
                          matter-fuse))
  #:use-module ((craft matters template)
                #:select (template-matter))
  #:use-module ((craft matters yaml)
                #:select (yaml-matter))
  #:autoload (craft matters yaml gexp) (yaml-matter-file)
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
    (format #t "Skipping craft matter yaml gexp-build tests. Set RUN_GUIX_BUILD=1 to run.\n"))
   ((not (guix-available?))
    (format #t "Skipping craft matter yaml gexp-build tests: module (guix gexp) is not available.\n"))
   (else
    (define (build-and-read store file-like)
      (let ((drv (run-with-store store (lower-object file-like))))
        (build-derivations store (list drv))
        (call-with-input-file (derivation->output-path drv)
          get-string-all)))

    (let ((store (open-connection)))
      (test-begin "craft matter yaml gexp-build")

      (set-build-options store #:use-substitutes? #f)

      (test-assert "builds yaml-matter-file with build-side merge"
        (let ((output
               (build-and-read
                store
                (yaml-matter-file
                 "theme.yaml"
                 (matter-fuse
                  (yaml-matter "palette:
  aqua: '#689d6a'
")
                  (matter '(("palette" . (("red" . "#cc241d"))))))))))
          (and (string-contains output "palette")
               (string-contains output "aqua")
               (string-contains output "#689d6a")
               (string-contains output "red")
               (string-contains output "#cc241d"))))

      (test-assert "builds yaml-matter-file with templated YAML input"
        (let ((output
               (build-and-read
                store
                (yaml-matter-file
                 "theme-template.yaml"
                 (yaml-matter
                  (template-matter
                   "palette:
  aqua: '@COLOR_AQUA@'
"
                   '(("COLOR_AQUA" . "#689d6a"))))))))
          (and (string-contains output "palette")
               (string-contains output "aqua")
               (string-contains output "#689d6a"))))

      (test-end "craft matter yaml gexp-build")))))

(define run-craft-matter-yaml-gexp-build-tests run-tests)
