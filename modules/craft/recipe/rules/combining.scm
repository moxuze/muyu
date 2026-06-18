;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (craft recipe rules combining)
  #:export (combining
            merge
            replace)

  ;; Common
  #:use-module ((srfi srfi-1)
                #:select (every
                          fold))
  ;; Frameworks
  #:use-module ((craft recipe protocol)
                #:select (make-option-rule)))

(define (replace old new)
  new)

(define (alist-setting? value)
  (and (list? value)
       (every pair? value)))

(define (replace-entry entries key value)
  (map (lambda (entry)
         (if (equal? (car entry) key)
             (cons key value)
             entry))
       entries))

(define (merge-value old new)
  (if (and (alist-setting? old)
           (alist-setting? new))
      (merge old new)
      new))

(define (merge old new)
  "Deep-merge alist settings OLD and NEW.
Entries are processed from left to right.  For the same key, NEW overrides OLD;
if both values are alists, merge them recursively.  New keys from NEW are
appended, while existing keys keep their original position."
  (unless (alist-setting? old)
    (error (format #f "recipe: merge expected an alist, got: ~s" old)))
  (unless (alist-setting? new)
    (error (format #f "recipe: merge expected an alist, got: ~s" new)))
  (fold (lambda (entry result)
          (let* ((key          (car entry))
                 (new-value    (cdr entry))
                 (old-entry    (assoc key result))
                 (merged-value (if old-entry
                                   (merge-value (cdr old-entry) new-value)
                                   new-value)))
            (if old-entry
                (replace-entry result key merged-value)
                (append result (list entry)))))
        old
        new))

(define (combining combine)
  (unless (procedure? combine)
    (error (format #f "recipe: combining expected a procedure, got: ~s"
                   combine)))
  (make-option-rule
   'combining
   (lambda (accumulated)
     (fold (lambda (setting value)
             (combine value setting))
           (car accumulated)
           (cdr accumulated)))))
