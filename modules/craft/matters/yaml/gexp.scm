;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (craft matters yaml gexp)
  #:export (%yaml-matter-gexp-handler
            yaml-matter-file)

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
  #:use-module ((gnu packages guile-xyz)
                #:select (guile-yamlpp)))

(define (yaml-gexp-extensions m)
  (delete-duplicates
   (cons guile-yamlpp
         (matter-gexp-extensions m))))

(define (yaml-matter->gexp m)
  #~(begin
      (use-modules (craft build)
                   (yamlpp))
      (datum-normalize
       (yaml-load #$(matter->gexp (matter-payload m))))))

(define %yaml-matter-gexp-handler
  (make-matter-gexp-handler
   yaml-matter->gexp
   (lambda (m)
     (delete-duplicates
      (append %matter-gexp-module-roots
              (matter-gexp-module-roots (matter-payload m)))))
   #:extensions
   (lambda (m)
     (yaml-gexp-extensions (matter-payload m)))))

(define (yaml-matter-file name m)
  (unless (string? name)
    (error "yaml-matter-file: name must be a string" name))
  (unless (matter? m)
    (error "yaml-matter-file: expected matter" m))
  (let ((final-gexp (matter->gexp m))
        (extensions (yaml-gexp-extensions m))
        (modules (matter-gexp-imported-modules
                  m #:extra-roots %matter-gexp-module-roots)))
    (computed-file
     name
     (with-extensions extensions
       (with-imported-modules modules
         #~(begin
             (use-modules (craft build)
                          (yamlpp))
             (call-with-output-file #$output
               (lambda (port)
                 (let ((emitter (make-yaml-emitter)))
                   (yaml-emit! emitter (datum-normalize #$final-gexp))
                   (display (yaml-emitter-string emitter) port))))))))))
