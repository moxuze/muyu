;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (craft matters text gexp)
  #:export (%text-matter-gexp-handler
            text-input->gexp
            text-matter-file)

  ;; Common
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

(define %text-matter-gexp-handler
  (make-matter-gexp-handler
   (lambda (m)
     (text-input->gexp (matter-payload m)))
   (lambda (m)
     (delete-duplicates
      (append %matter-gexp-module-roots
              (matter-payload-gexp-module-roots (matter-payload m)))))
   #:extensions
   (lambda (m)
     (matter-payload-gexp-extensions (matter-payload m)))))

(define (text-input->gexp input)
  (cond
   ((string? input)
    #~#$input)
   ((matter? input)
    #~(let ((value #$(matter->gexp input)))
        (unless (string? value)
          (error "text-matter: expected string" value))
        value))
   (else
    #~(begin
        (use-modules (ice-9 textual-ports))
        (call-with-input-file #$input get-string-all)))))

(define (text-matter-file name m)
  (matter-file name m #:encoder 'text))
