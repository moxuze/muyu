#!/usr/bin/env guile
!#
;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(use-modules
  ;; Common
  ((ice-9 format)
   #:select (format))
  ((ice-9 rdelim)
   #:select (read-line))
  ((srfi srfi-1)
   #:select (fold))
  ((srfi srfi-11)
   #:select (let-values)))

(define %default-limit 80)
(define %default-tab-width 8)

(define (usage program)
  (format #t "Usage: ~a [--strict] [--limit N] FILE...~%" program)
  (format #t "Warn about lines wider than N columns; default N is 80.~%"))

(define (next-tab-column column tab-width)
  (* tab-width (+ 1 (quotient column tab-width))))

(define* (line-width line #:key (tab-width %default-tab-width))
  (fold (lambda (char column)
          (if (char=? char #\tab)
              (next-tab-column column tab-width)
              (+ column 1)))
        0
        (string->list line)))

(define (scan-file file limit)
  (call-with-input-file file
    (lambda (port)
      (let loop ((line-number 1)
                 (count 0))
        (let ((line (read-line port)))
          (if (eof-object? line)
              count
              (let ((width (line-width line)))
                (when (> width limit)
                  (format #t "~a:~a: warning: line is ~a columns (> ~a)~%"
                          file line-number width limit))
                (loop (+ line-number 1)
                      (if (> width limit) (+ count 1) count)))))))))

(define (parse-arguments args)
  (let loop ((args args)
             (strict? #f)
             (limit %default-limit)
             (files '()))
    (cond
     ((null? args)
      (values strict? limit (reverse files)))
     ((string=? (car args) "--strict")
      (loop (cdr args) #t limit files))
     ((string=? (car args) "--limit")
      (when (null? (cdr args))
        (error "--limit requires an integer argument"))
      (let ((value (string->number (cadr args))))
        (unless (and value (integer? value) (> value 0))
          (error "--limit requires a positive integer" (cadr args)))
        (loop (cddr args) strict? value files)))
     ((string=? (car args) "--help")
      (usage (car (command-line)))
      (exit 0))
     (else
      (loop (cdr args) strict? limit (cons (car args) files))))))

(define (main)
  (let-values (((strict? limit files)
                (parse-arguments (cdr (command-line)))))
    (when (null? files)
      (usage (car (command-line)))
      (exit 0))
    (let ((count (fold (lambda (file total)
                         (+ total (scan-file file limit)))
                       0
                       files)))
      (when (> count 0)
        (format #t "line-length: ~a overlong line(s) found.~%" count))
      (exit (if (and strict? (> count 0)) 1 0)))))

(main)
