;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (craft matter)
  #:export (matter
            matter-aspect
            matter-fuse)
  #:re-export (matter?)

  ;; Common
  #:use-module ((srfi srfi-1)
                #:select (every))
  ;; Frameworks
  #:use-module ((craft matter protocol)
                #:select (make-matter
                          make-matter-type
                          matter?)))

(define %value-matter-type
  (make-matter-type
   'value
   '((craft matter gexp) . %value-matter-gexp-handler)))

(define %aspect-matter-type
  (make-matter-type
   'aspect
   '((craft matter gexp) . %aspect-matter-gexp-handler)))

(define %fuse-matter-type
  (make-matter-type
   'fuse
   '((craft matter gexp) . %fuse-matter-gexp-handler)))

(define (proper-list? value)
  (let loop ((value value))
    (cond
     ((null? value) #t)
     ((pair? value) (loop (cdr value)))
     (else #f))))

(define (valid-matter-selector? selector)
  (cond
   ((or (string? selector) (symbol? selector) (integer? selector)) #t)
   ((proper-list? selector)
    (every (lambda (item)
             (or (string? item) (symbol? item) (integer? item)))
           selector))
   (else #f)))

(define (matter value)
  (if (matter? value)
      value
      (make-matter %value-matter-type value)))

(define (matter-aspect m selector)
  (unless (valid-matter-selector? selector)
    (error "matter-aspect: selector must be a key, index, or path" selector))
  (make-matter %aspect-matter-type
               `((matter . ,(matter m))
                 (selector . ,selector))))

(define (matter-fuse . matters)
  (cond
   ((null? matters)
    (error "matter-fuse: expected at least one matter"))
   ((null? (cdr matters))
    (matter (car matters)))
   (else
    (for-each (lambda (m)
                (unless (matter? m)
                  (error "matter-fuse: expected matter" m)))
              matters)
    (make-matter %fuse-matter-type matters))))
