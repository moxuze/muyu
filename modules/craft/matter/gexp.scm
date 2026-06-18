;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (craft matter gexp)
  #:export (%matter-gexp-module-roots

            %aspect-matter-gexp-handler
            %fuse-matter-gexp-handler
            %value-matter-gexp-handler

            make-matter-gexp-handler
            matter-gexp-handler?
            matter-gexp-handler-extensions
            matter-gexp-handler-lower
            matter-gexp-handler-module-roots

            matter->gexp
            matter-gexp-extensions
            matter-gexp-imported-modules
            matter-gexp-module-roots

            matter-payload->gexp
            matter-payload-gexp-extensions
            matter-payload-gexp-module-roots

            matter-file)

  ;; Common
  #:use-module ((srfi srfi-1)
                #:select (append-map
                          delete-duplicates))
  #:use-module ((srfi srfi-9)
                #:select (define-record-type))
  ;; Frameworks
  #:use-module ((guix gexp)
                #:select (computed-file
                          gexp
                          with-extensions
                          with-imported-modules))
  #:use-module ((guix modules)
                #:select (guix-module-name?
                          source-module-closure))
  #:use-module ((rnrs bytevectors)
                #:select (bytevector?))
  #:use-module ((craft build)
                #:select (datum-aspect
                          datum-fuse
                          datum-normalize))
  #:use-module ((craft matter protocol)
                #:select (matter?
                          matter-payload
                          matter-type
                          matter-type-gexp-handler-binding
                          matter-type-name)))

;; Build-side module roots shared by matter gexp handlers.

(define %matter-gexp-module-roots
  '((craft build)))

;; Gexp handlers

(define-record-type <matter-gexp-handler>
  (make-raw-matter-gexp-handler lower module-roots extensions)
  matter-gexp-handler?
  (lower        matter-gexp-handler-lower)
  (module-roots matter-gexp-handler-module-roots)
  (extensions   matter-gexp-handler-extensions))

(define* (make-matter-gexp-handler lower module-roots
                                   #:key
                                   (extensions (lambda (m) '())))
  (unless (procedure? lower)
    (error "make-matter-gexp-handler: lower must be a procedure" lower))
  (unless (procedure? module-roots)
    (error "make-matter-gexp-handler: module-roots must be a procedure"
           module-roots))
  (unless (procedure? extensions)
    (error "make-matter-gexp-handler: extensions must be a procedure"
           extensions))
  (make-raw-matter-gexp-handler lower module-roots extensions))

(define (resolve-matter-gexp-handler m)
  (let* ((type (matter-type m))
         (binding (matter-type-gexp-handler-binding type)))
    (unless binding
      (error "matter->gexp: matter type has no gexp handler"
             (matter-type-name type)))
    (let* ((module-name (car binding))
           (variable-name (cdr binding))
           (module (resolve-interface module-name))
           (handler (module-ref module variable-name)))
      (unless (matter-gexp-handler? handler)
        (error "matter->gexp: invalid matter gexp handler" binding handler))
      handler)))

;; Matter lowering queries

(define (matter->gexp m)
  (unless (matter? m)
    (error "matter->gexp: expected matter" m))
  ((matter-gexp-handler-lower (resolve-matter-gexp-handler m)) m))

(define (matter-gexp-module-roots m)
  (unless (matter? m)
    (error "matter-gexp-module-roots: expected matter" m))
  ((matter-gexp-handler-module-roots (resolve-matter-gexp-handler m)) m))

(define (matter-gexp-extensions m)
  (unless (matter? m)
    (error "matter-gexp-extensions: expected matter" m))
  (delete-duplicates
   ((matter-gexp-handler-extensions (resolve-matter-gexp-handler m)) m)))

(define (channel-module-name? name)
  (and (pair? name)
       (memq (car name) '(craft muyu bimuyu))))

(define (build-side-module-name? name)
  (or (channel-module-name? name)
      (guix-module-name? name)))

(define* (matter-gexp-imported-modules m #:key (extra-roots '()))
  (source-module-closure
   (delete-duplicates
    (append extra-roots (matter-gexp-module-roots m)))
   #:select? build-side-module-name?))

;; Matter payload lowering queries

(define (matter-payload->gexp value)
  (cond
   ((matter? value)
    (matter->gexp value))
   ((null? value)
    #~'())
   ((pair? value)
    #~(cons #$(matter-payload->gexp (car value))
            #$(matter-payload->gexp (cdr value))))
   ((vector? value)
    (let ((items (map matter-payload->gexp (vector->list value))))
      #~(list->vector (list #$@items))))
   ((symbol? value)
    #~'#$value)
   (else
    #~#$value)))

(define (matter-payload-gexp-extensions value)
  (cond
   ((matter? value)
    (matter-gexp-extensions value))
   ((pair? value)
    (delete-duplicates
     (append (matter-payload-gexp-extensions (car value))
             (matter-payload-gexp-extensions (cdr value)))))
   ((vector? value)
    (delete-duplicates
     (append-map matter-payload-gexp-extensions (vector->list value))))
   (else '())))

(define (matter-payload-gexp-module-roots value)
  (cond
   ((matter? value)
    (matter-gexp-module-roots value))
   ((pair? value)
    (delete-duplicates
     (append (matter-payload-gexp-module-roots (car value))
             (matter-payload-gexp-module-roots (cdr value)))))
   ((vector? value)
    (delete-duplicates
     (append-map matter-payload-gexp-module-roots (vector->list value))))
   (else '())))

;; Built-in matter gexp handlers

(define %aspect-matter-gexp-handler
  (make-matter-gexp-handler
   (lambda (m)
     (let* ((payload (matter-payload m))
            (inner (assq-ref payload 'matter))
            (selector (assq-ref payload 'selector)))
       #~(begin
           (use-modules (craft build))
           (datum-aspect #$(matter->gexp inner)
                         #$(matter-payload->gexp selector)))))
   (lambda (m)
     (delete-duplicates
      (append %matter-gexp-module-roots
              (matter-gexp-module-roots
               (assq-ref (matter-payload m) 'matter)))))
   #:extensions
   (lambda (m)
     (matter-gexp-extensions
      (assq-ref (matter-payload m) 'matter)))))

(define %fuse-matter-gexp-handler
  (make-matter-gexp-handler
   (lambda (m)
     (let ((items (map matter->gexp (matter-payload m))))
       #~(begin
           (use-modules (craft build))
           (let ((items (list #$@items)))
             (let loop ((result (car items))
                        (rest   (cdr items)))
               (if (null? rest)
                   result
                   (loop (datum-fuse result (car rest))
                         (cdr rest))))))))
   (lambda (m)
     (delete-duplicates
      (append %matter-gexp-module-roots
              (append-map matter-gexp-module-roots (matter-payload m)))))
   #:extensions
   (lambda (m)
     (delete-duplicates
      (append-map matter-gexp-extensions (matter-payload m))))))

(define %value-matter-gexp-handler
  (make-matter-gexp-handler
   (lambda (m)
     #~(begin
         (use-modules (craft build))
         (datum-normalize #$(matter-payload->gexp (matter-payload m)))))
   (lambda (m)
     (delete-duplicates
      (append %matter-gexp-module-roots
              (matter-payload-gexp-module-roots (matter-payload m)))))
   #:extensions
   (lambda (m)
     (matter-payload-gexp-extensions (matter-payload m)))))

;; Matter files

(define* (matter-file name m #:key (encoder 'text))
  (unless (string? name)
    (error "matter-file: name must be a string" name))
  (unless (matter? m)
    (error "matter-file: expected matter" m))
  (unless (memq encoder '(text binary))
    (error "matter-file: unsupported encoder" encoder))
  (let ((modules (matter-gexp-imported-modules m))
        (extensions (matter-gexp-extensions m))
        (value-gexp (matter->gexp m)))
    (computed-file
     name
     (with-extensions extensions
       (with-imported-modules modules
         (case encoder
           ((text)
            #~(call-with-output-file #$output
                (lambda (port)
                  (let ((value #$value-gexp))
                    (unless (string? value)
                      (error "matter-file: expected string for text encoder"
                             value))
                    (display value port)))))
           ((binary)
            #~(begin
                (use-modules (ice-9 binary-ports))
                (call-with-output-file #$output
                  (lambda (port)
                    (let ((value #$value-gexp))
                      (unless (bytevector? value)
                        (error (string-append
                                "matter-file: expected bytevector for "
                                "binary encoder")
                               value))
                      (put-bytevector port value))))))))))))
