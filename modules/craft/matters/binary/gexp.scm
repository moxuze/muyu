;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (craft matters binary gexp)
  #:export (%binary-matter-gexp-handler
            binary-input->gexp
            binary-matter-file)

  ;; Common
  #:use-module ((rnrs bytevectors)
                #:select (bytevector?))
  #:use-module ((srfi srfi-1)
                #:select (delete-duplicates))
  ;; Frameworks
  #:use-module ((guix gexp)
                #:select (gexp))
  #:use-module ((craft matter gexp)
                #:select (%matter-gexp-module-roots
                          make-matter-gexp-handler
                          matter->gexp
                          matter-file
                          matter-payload-gexp-extensions
                          matter-payload-gexp-module-roots))
  #:use-module ((craft matter protocol)
                #:select (matter?
                          matter-payload)))

(define %binary-matter-gexp-handler
  (make-matter-gexp-handler
   (lambda (m)
     (binary-input->gexp (matter-payload m)))
   (lambda (m)
     (delete-duplicates
      (append %matter-gexp-module-roots
              (matter-payload-gexp-module-roots (matter-payload m)))))
   #:extensions
   (lambda (m)
     (matter-payload-gexp-extensions (matter-payload m)))))

(define (binary-input->gexp input)
  (cond
   ((bytevector? input)
    #~#$input)
   ((matter? input)
    #~(let ((value #$(matter->gexp input)))
        (unless (bytevector? value)
          (error "binary-matter: expected bytevector" value))
        value))
   (else
    #~(begin
        (use-modules (ice-9 binary-ports))
        (call-with-input-file #$input get-bytevector-all)))))

(define (binary-matter-file name m)
  (matter-file name m #:encoder 'binary))
