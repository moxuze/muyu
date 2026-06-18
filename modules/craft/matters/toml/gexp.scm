;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (craft matters toml gexp)
  #:export (%toml-matter-gexp-handler
            toml-matter-file)

  ;; Common
  #:use-module ((srfi srfi-1)
                #:select (delete-duplicates))
  ;; Frameworks
  #:use-module ((guix gexp)
                #:select (computed-file
                          gexp
                          with-extensions
                          with-imported-modules))
  #:use-module ((craft build)
                #:select (datum-normalize))
  #:use-module ((craft matter gexp)
                #:select (%matter-gexp-module-roots
                          make-matter-gexp-handler
                          matter->gexp
                          matter-gexp-extensions
                          matter-gexp-imported-modules
                          matter-gexp-module-roots))
  #:use-module ((craft matter protocol)
                #:select (matter?
                          matter-payload))
  ;; Packages
  #:use-module ((muyu packages scheme)
                #:select (guile-toml)))

(define (toml-gexp-extensions m)
  (delete-duplicates
   (cons guile-toml
         (matter-gexp-extensions m))))

(define (toml-matter->gexp m)
  #~(begin
      (use-modules (craft build)
                   (toml parser))
      (datum-normalize
       (toml-string->scm #$(matter->gexp (matter-payload m))
                         #:json-friendly? #t))))

(define %toml-matter-gexp-handler
  (make-matter-gexp-handler
   toml-matter->gexp
   (lambda (m)
     (delete-duplicates
      (append %matter-gexp-module-roots
              (matter-gexp-module-roots (matter-payload m)))))
   #:extensions
   (lambda (m)
     (toml-gexp-extensions (matter-payload m)))))

(define (toml-matter-file name m)
  (unless (string? name)
    (error "toml-matter-file: name must be a string" name))
  (unless (matter? m)
    (error "toml-matter-file: expected matter" m))
  (let ((final-gexp (matter->gexp m))
        (extensions (toml-gexp-extensions m))
        (modules (matter-gexp-imported-modules
                  m #:extra-roots %matter-gexp-module-roots)))
    (computed-file
     name
     (with-extensions extensions
       (with-imported-modules modules
         #~(begin
             (use-modules (craft build)
                          (toml builder))
             (call-with-output-file #$output
               (lambda (port)
                 (display
                  (scm->toml-string (datum-normalize #$final-gexp)
                                    #:json-friendly? #t)
                  port)))))))))
