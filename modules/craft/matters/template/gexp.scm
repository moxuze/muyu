;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (craft matters template gexp)
  #:export (%template-matter-gexp-handler)

  ;; Common
  #:use-module ((ice-9 regex)
                #:select (match:end
                          match:start
                          match:substring))
  #:use-module ((srfi srfi-1)
                #:select (delete-duplicates))
  ;; Frameworks
  #:use-module ((guix gexp)
                #:select (gexp))
  #:use-module ((craft matter gexp)
                #:select (%matter-gexp-module-roots
                          make-matter-gexp-handler
                          matter-payload->gexp
                          matter-payload-gexp-extensions
                          matter-payload-gexp-module-roots))
  #:use-module ((craft matter protocol)
                #:select (matter-payload))
  #:use-module ((craft matters template)
                #:select (%default-template-pattern))
  #:use-module ((craft matters text gexp)
                #:select (text-input->gexp)))

(define (effective-bindings bindings)
  (or bindings '()))

(define (lookup-binding who bindings key)
  (let ((entry (assoc key bindings)))
    (if entry
        (cdr entry)
        (error (format #f "~a: missing template binding" who) key))))

(define (template-value->string value)
  (cond
   ((string? value) value)
   ((number? value) (number->string value))
   ((symbol? value) (symbol->string value))
   ((boolean? value) (if value "true" "false"))
   (else (format #f "~a" value))))

(define (pattern-pair pattern)
  (cond
   ((not pattern)
    %default-template-pattern)
   ((string? pattern)
    (cons pattern 1))
   ((and (pair? pattern)
         (string? (car pattern))
         (integer? (cdr pattern))
         (>= (cdr pattern) 0))
    pattern)
   (else
    (error "instantiate-template: invalid template pattern" pattern))))

(define (replace-regexp-template text bindings pattern)
  (let* ((pattern* (pattern-pair pattern))
         (regexp   (make-regexp (car pattern*) regexp/extended))
         (key-index (cdr pattern*))
         (len      (string-length text)))
    (let loop ((start 0)
               (pieces '()))
      (let ((match (regexp-exec regexp text start)))
        (if (not match)
            (apply string-append
                   (reverse (cons (substring text start len) pieces)))
            (let* ((from (match:start match 0))
                   (to   (match:end match 0))
                   (key  (match:substring match key-index)))
              (when (= from to)
                (error "instantiate-template: template pattern matched the \
empty string"
                       (car pattern*)))
              (unless key
                (error "instantiate-template: template pattern did not \
capture a key"
                       pattern* key-index))
              (loop to
                    (cons (template-value->string
                           (lookup-binding "instantiate-template" bindings key))
                          (cons (substring text start from)
                                pieces)))))))))

(define* (instantiate-template text bindings #:key (pattern #f))
  (unless (string? text)
    (error "instantiate-template: expected template text" text))
  (replace-regexp-template text (effective-bindings bindings) pattern))

(define %template-gexp-module-roots
  '((craft matters template gexp)))

(define (binding-value->gexp entry)
  (let ((key (car entry))
        (value (cdr entry)))
    #~(cons #$key
            (let ((v #$(matter-payload->gexp value)))
              (cond
               ((string? v) v)
               ((number? v) (number->string v))
               ((symbol? v) (symbol->string v))
               ((boolean? v) (if v "true" "false"))
               (else (format #f "~a" v)))))))

(define (template-matter->gexp m)
  (let* ((payload (matter-payload m))
         (template (assq-ref payload 'template))
         (bindings (assq-ref payload 'bindings))
         (pattern  (assq-ref payload 'pattern))
         (binding-items (map binding-value->gexp bindings)))
    #~((@@ (craft matters template gexp) instantiate-template)
       #$(text-input->gexp template)
       (list #$@binding-items)
       #:pattern '#$pattern)))

(define %template-matter-gexp-handler
  (make-matter-gexp-handler
   template-matter->gexp
   (lambda (m)
     (let ((payload (matter-payload m)))
       (delete-duplicates
        (append %matter-gexp-module-roots
                %template-gexp-module-roots
                (matter-payload-gexp-module-roots
                 (assq-ref payload 'template))
                (matter-payload-gexp-module-roots
                 (assq-ref payload 'bindings))))))
   #:extensions
   (lambda (m)
     (let ((payload (matter-payload m)))
       (delete-duplicates
        (append (matter-payload-gexp-extensions
                 (assq-ref payload 'template))
                (matter-payload-gexp-extensions
                 (assq-ref payload 'bindings))))))))
