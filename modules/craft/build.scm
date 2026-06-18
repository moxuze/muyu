;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (craft build)
  #:export (datum?
            datum-aspect
            datum-fuse
            datum-normalize

            atom-datum?
            sequence-datum?
            table-datum?)

  ;; Common
  #:use-module ((ice-9 match)
                #:select (match))
  #:use-module ((rnrs bytevectors)
                #:select (bytevector?))
  #:use-module ((srfi srfi-1)
                #:select (every
                          fold)))

(define (proper-list? value)
  (let loop ((value value))
    (cond
     ((null? value) #t)
     ((pair? value) (loop (cdr value)))
     (else #f))))

(define (datum-key? value)
  (or (string? value) (symbol? value)))

(define (normalize-key key)
  (cond
   ((string? key) key)
   ((symbol? key) (symbol->string key))
   (else
    (error "datum-normalize: table keys must be strings or symbols" key))))

(define (entry-like? value)
  (and (pair? value)
       (datum-key? (car value))))

(define (datum? value)
  (or (atom-datum? value)
      (table-datum? value)
      (sequence-datum? value)))

(define (datum-fuse-entry table entry)
  (let* ((key (car entry))
         (right (cdr entry))
         (existing (assoc key table)))
    (if existing
        (map (lambda (candidate)
               (if (equal? (car candidate) key)
                   (cons key (datum-fuse (cdr candidate) right))
                   candidate))
             table)
        (append table (list entry)))))

(define (datum-fuse-tables left right)
  (fold (lambda (entry table)
          (datum-fuse-entry table entry))
        left
        right))

(define (datum-fuse left right)
  (if (and (table-datum? left) (table-datum? right))
      (datum-fuse-tables left right)
      right))

(define (datum-normalize value)
  (define (normalize-entry entry)
    (cons (normalize-key (car entry))
          (datum-normalize (cdr entry))))
  (define (normalize-table entries)
    (fold (lambda (entry table)
            (datum-fuse-entry table (normalize-entry entry)))
          '()
          entries))
  (cond
   ((table-datum? value)
    (normalize-table value))
   ((vector? value)
    (list->vector (map datum-normalize (vector->list value))))
   ((and (proper-list? value)
         (not (table-datum? value)))
    (list->vector (map datum-normalize value)))
   ((atom-datum? value)
    value)
   (else
    (error "datum-normalize: invalid datum" value))))

(define (selector->path selector)
  (cond
   ((or (string? selector) (symbol? selector) (integer? selector))
    (list selector))
   ((proper-list? selector)
    selector)
   (else
    (error "datum-aspect: selector must be a key, index, or path" selector))))

(define (selector-key key)
  (cond
   ((string? key) key)
   ((symbol? key) (symbol->string key))
   (else key)))

(define (datum-aspect value selector)
  (let loop ((current (datum-normalize value))
             (path (selector->path selector)))
    (match path
      (() current)
      ((item . rest)
       (cond
        ((and (or (string? item) (symbol? item))
              (table-datum? current))
         (let ((entry (assoc (selector-key item) current)))
           (if entry
               (loop (cdr entry) rest)
               (error "datum-aspect: missing key" item selector))))
        ((and (integer? item) (vector? current))
         (if (and (>= item 0) (< item (vector-length current)))
             (loop (vector-ref current item) rest)
             (error "datum-aspect: index out of range" item selector)))
        (else
         (error "datum-aspect: cannot select aspect"
                current item selector)))))))

(define (atom-datum? value)
  (or (string? value)
      (number? value)
      (boolean? value)
      (symbol? value)
      (bytevector? value)))

(define (sequence-datum? value)
  (cond
   ((vector? value)
    (every datum? (vector->list value)))
   ((and (proper-list? value)
         (not (table-datum? value)))
    (every datum? value))
   (else #f)))

(define (table-datum? value)
  (and (proper-list? value)
       (every (lambda (entry)
                (and (entry-like? entry)
                     (datum? (cdr entry))))
              value)))
