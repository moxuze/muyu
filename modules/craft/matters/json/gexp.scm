;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (craft matters json gexp)
  #:export (%json-matter-gexp-handler
            json-matter-file)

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
  #:use-module ((gnu packages guile)
                #:select (guile-json-4)))

(define (json-gexp-extensions m)
  (delete-duplicates
   (cons guile-json-4
         (matter-gexp-extensions m))))

(define (json-matter->gexp m)
  #~(begin
      (use-modules (craft build)
                   (json))
      (datum-normalize
       (json-string->scm #$(matter->gexp (matter-payload m))
                         #:null 'null
                         #:ordered #t))))

(define %json-matter-gexp-handler
  (make-matter-gexp-handler
   json-matter->gexp
   (lambda (m)
     (delete-duplicates
      (append %matter-gexp-module-roots
              (matter-gexp-module-roots (matter-payload m)))))
   #:extensions
   (lambda (m)
     (json-gexp-extensions (matter-payload m)))))

(define (json-matter-file name m)
  (unless (string? name)
    (error "json-matter-file: name must be a string" name))
  (unless (matter? m)
    (error "json-matter-file: expected matter" m))
  (let ((final-gexp (matter->gexp m))
        (extensions (json-gexp-extensions m))
        (modules (matter-gexp-imported-modules
                  m #:extra-roots %matter-gexp-module-roots)))
    (computed-file
     name
     (with-extensions extensions
       (with-imported-modules modules
         #~(begin
             (use-modules (craft build)
                          (json))
             (call-with-output-file #$output
               (lambda (port)
                 (display
                  (scm->json-string (datum-normalize #$final-gexp)
                                    #:null 'null
                                    #:validate #t
                                    #:pretty #t)
                  port)))))))))
