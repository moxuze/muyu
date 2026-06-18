;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (craft recipe protocol)
  #:export (make-recipe
            recipe?
            recipe-name
            recipe-option
            recipe-options
            recipe-products
            recipe-settings

            make-option
            option?
            option-default-evaluator
            option-name
            option-predicate
            option-rule

            make-option-rule
            option-rule?
            option-rule-name
            option-rule-apply

            make-option-revision
            option-revision?
            option-revision-apply

            produce)

  ;; Common
  #:use-module ((srfi srfi-1)
                #:select (append-map
                          every
                          find))
  #:use-module ((srfi srfi-9)
                #:select (define-record-type))
  #:use-module ((srfi srfi-9 gnu)
                #:select (set-record-type-printer!))
  #:use-module ((srfi srfi-11)
                #:select (let-values))
  #:use-module ((srfi srfi-13)
                #:select (string-join)))

;; Error formatting

(define (describe-symbol x)
  (if (symbol? x)
      (format #f "'~a" x)
      (format #f "~s" x)))

(define (describe-option recipe-name option-name)
  (format #f "(recipe ~a ~a)"
          (describe-symbol recipe-name)
          (describe-symbol option-name)))

;; Option rules

(define-record-type <option-rule>
  (%make-option-rule name procedure)
  option-rule?
  (name      option-rule-name)
  (procedure option-rule-procedure))

(define (make-option-rule name procedure)
  (unless (symbol? name)
    (error (format #f "recipe: option rule name must be a symbol, got: ~s"
                   name)))
  (unless (procedure? procedure)
    (error (format #f "recipe: option rule ~a procedure expected, got: ~s"
                   (describe-symbol name) procedure)))
  (%make-option-rule name procedure))

(define (ensure-accumulated who accumulated)
  (unless (and (list? accumulated) (pair? accumulated))
    (error (format #f "recipe: ~a must be a non-empty accumulated settings \
list, got: ~s"
                   who accumulated)))
  accumulated)

(define (option-rule-apply rule accumulated-settings)
  "Apply RULE to ACCUMULATED-SETTINGS and return the final option value.
ACCUMULATED-SETTINGS must be a non-empty setting stream whose first item is
the option default setting."
  (unless (option-rule? rule)
    (error (format #f "recipe: option rule expected, got: ~s" rule)))
  ((option-rule-procedure rule)
   (ensure-accumulated 'option-rule-apply accumulated-settings)))

;; Option revisions
;;
;; An option revision is a setting-stream transformer.  It is evaluated while
;; an option's settings are being accumulated from left to right.  The revision
;; procedure receives:
;;
;;   default-setting
;;     The option's default setting.
;;
;;   accumulated-settings
;;     The non-empty list of settings that have been seen before this revision.
;;     It always starts with default-setting.
;;
;;   apply-rule
;;     A helper procedure for applying the option's current rule to any
;;     accumulated-settings list.
;;
;; The revision must return the new complete accumulated-settings list.  It
;; does not return merely the settings to append.  This lets a revision append,
;; reset, trim, or otherwise rewrite the option's accumulated settings before
;; later settings continue to be processed.

(define-record-type <option-revision>
  (%make-option-revision procedure)
  option-revision?
  (procedure option-revision-procedure))

(define (make-option-revision procedure)
  "Return an option revision wrapping PROCEDURE.
PROCEDURE is called as (PROCEDURE DEFAULT-SETTING ACCUMULATED-SETTINGS
APPLY-RULE) and must return the new complete accumulated-settings list."
  (unless (procedure? procedure)
    (error (format #f "recipe: option revision procedure expected, got: ~s"
                   procedure)))
  (%make-option-revision procedure))

(define (ensure-revised-settings who settings)
  (ensure-accumulated who settings)
  (for-each (lambda (setting)
              (when (option-revision? setting)
                (error "recipe: revise cannot return another revise")))
            settings)
  settings)

(define (option-revision-apply revision
                               default-setting
                               accumulated-settings
                               apply-rule)
  "Apply REVISION to the current option setting stream.
DEFAULT-SETTING is the option's default setting.  ACCUMULATED-SETTINGS is the
non-empty list of settings already seen before the revision, starting with
DEFAULT-SETTING.  APPLY-RULE applies the option rule to an accumulated-settings
list.  Return the new complete accumulated-settings list; this is not merely a
list of settings to append."
  (unless (option-revision? revision)
    (error (format #f "recipe: option revision expected, got: ~s"
                   revision)))
  (ensure-accumulated 'option-revision accumulated-settings)
  (unless (procedure? apply-rule)
    (error (format #f "recipe: apply-rule expected procedure, got: ~s"
                   apply-rule)))
  (ensure-revised-settings
   'option-revision
   ((option-revision-procedure revision)
    default-setting
    accumulated-settings
    apply-rule)))

;; Options

(define-record-type <option>
  (%make-option name predicate default-evaluator rule)
  option?
  (name              option-name)
  (predicate         option-predicate)
  (default-evaluator option-default-evaluator)
  (rule              option-rule))

(define (make-option name predicate default-evaluator rule)
  (unless (symbol? name)
    (error (format #f "recipe: option name must be a symbol, got: ~s" name)))
  (unless (procedure? predicate)
    (error (format #f "recipe: option ~a predicate must be a procedure, \
got: ~s"
                   (describe-symbol name) predicate)))
  (unless (procedure? default-evaluator)
    (error (format #f "recipe: option ~a default evaluator must be a \
procedure, got: ~s"
                   (describe-symbol name) default-evaluator)))
  (unless (option-rule? rule)
    (error (format #f "recipe: option ~a rule expected, got: ~s"
                   (describe-symbol name) rule)))
  (%make-option name predicate default-evaluator rule))

;; Recipes

(define-record-type <recipe>
  (%make-recipe name options settings products)
  recipe?
  (name      recipe-name)
  (options   recipe-options)
  (settings  recipe-settings)
  (products  recipe-products))

(set-record-type-printer! <recipe>
  (lambda (recipe port)
    (format port "#<recipe ~a>" (recipe-name recipe))))

(define (%empty-products ref) '())

(define (normalize-products-procedure procedure)
  (cond
   ((not procedure) %empty-products)
   ((procedure? procedure) (lambda (ref) (or (procedure ref) '())))
   (else
    (error (format #f "recipe: #:products must be a procedure or #f, got: ~s"
                   procedure)))))

(define (normalize-settings-procedure procedure)
  (cond
   ((not procedure) #f)
   ((procedure? procedure) (lambda (ref) (or (procedure ref) '())))
   (else
    (error (format #f "recipe: #:settings must be a procedure or #f, got: ~s"
                   procedure)))))

(define* (make-recipe name options
                      #:key
                      (settings #f)
                      (products #f))
  (unless (symbol? name)
    (error (format #f "recipe: recipe name must be a symbol, got: ~s"
                   name)))
  (unless (and (list? options) (every option? options))
    (error (format #f "recipe: recipe ~a options must be a list of \
option records, got: ~s"
                   (describe-symbol name) options)))
  (let ((recipe-name name)
        (seen '()))
    (for-each (lambda (option)
                (let ((option-name (option-name option)))
                  (when (memq option-name seen)
                    (error
                     (format #f "recipe: duplicate option ~a in recipe ~a"
                             (describe-symbol option-name)
                             (describe-symbol recipe-name))))
                  (set! seen (cons option-name seen))))
              options))
  (%make-recipe name
                options
                (normalize-settings-procedure settings)
                (normalize-products-procedure products)))

(define (recipe-option recipe name)
  (find (lambda (option)
          (eq? (option-name option) name))
        (recipe-options recipe)))

;; Produce

(define (evaluate-option-default option self ref)
  (let ((value ((option-default-evaluator option) self ref)))
    (unless ((option-predicate option) value)
      (error (format #f "recipe: invalid default for option ~a, got: ~s"
                     (describe-symbol (option-name option))
                     value)))
    value))

;; Process settings for one option in source order.  Ordinary values are
;; appended to accumulated-settings.  A revision sees only the settings before
;; itself and returns the complete accumulated-settings to use from that point
;; onward; later settings are then processed after the revised list.
(define (accumulate-settings option default-setting stream-items)
  (let ((current-rule (option-rule option)))
    (define (apply-rule accumulated-settings)
      (option-rule-apply current-rule accumulated-settings))
    (let loop ((rest stream-items)
               (accumulated-settings (list default-setting)))
      (cond
       ((null? rest) accumulated-settings)
       ((option-revision? (car rest))
        (let ((revised-settings
               (option-revision-apply (car rest)
                                      default-setting
                                      accumulated-settings
                                      apply-rule)))
          (loop (cdr rest) revised-settings)))
       (else
        (loop (cdr rest)
              (append accumulated-settings (list (car rest)))))))))

(define (compute-option-value option option-default stream-items)
  (let* ((accumulated-settings
          (accumulate-settings option option-default stream-items))
         (value
          (option-rule-apply (option-rule option) accumulated-settings)))
    (unless ((option-predicate option) value)
      (error (format #f "recipe: type error for option ~a, got: ~s"
                     (describe-symbol (option-name option))
                     value)))
    value))

(define (validate-target-fragments! fragments register!)
  (unless (list? fragments)
    (error (format #f "recipe: settings procedure must return a list or \
#f, got: ~s"
                   fragments)))
  (for-each
   (lambda (fragment)
     (unless (and (list? fragment)
                  (pair? fragment)
                  (recipe? (car fragment)))
       (error (format #f "recipe: target fragment must be \
(recipe (option value) ...), got: ~s"
                      fragment)))
     (register! (car fragment))
     (for-each
      (lambda (option-setting)
        (unless (and (list? option-setting)
                     (= (length option-setting) 2)
                     (symbol? (car option-setting)))
          (error (format #f "recipe: option setting must be (name value), \
got: ~s"
                         option-setting)))
        (unless (recipe-option (car fragment) (car option-setting))
          (error (format #f "recipe: unknown option ~a, declared options: ~s"
                         (describe-option
                          (recipe-name (car fragment))
                          (car option-setting))
                         (map option-name
                              (recipe-options (car fragment)))))))
      (cdr fragment)))
   fragments))

;; Preserve user-visible order while indexing by recipe and option.
;;
;; The outer list is ordered by the list passed to produce.  Each setting
;; procedure returns fragments in order, and each fragment contains option
;; settings in order.  Values are consed into the per-option bucket for cheap
;; accumulation, so one-pass reverses each bucket before computing the option
;; value.
(define (setting-index fragments)
  (let ((index (make-hash-table)))
    (for-each
     (lambda (fragment-list)
       (for-each
        (lambda (fragment)
          (let* ((recipe (car fragment))
                 (table (or (hashq-ref index recipe)
                            (let ((h (make-hash-table)))
                              (hashq-set! index recipe h)
                              h))))
            (for-each
             (lambda (option-setting)
               (hashq-set! table
                           (car option-setting)
                           (cons (cadr option-setting)
                                 (or (hashq-ref table
                                                (car option-setting))
                                     '()))))
             (cdr fragment))))
        fragment-list))
     fragments)
    index))

(define (snapshot-ref snapshot recipe option fallback)
  (let ((table (hashq-ref snapshot recipe)))
    (if table
        (hashq-ref table (option-name option) fallback)
        fallback)))

(define* (make-produce-engine user-setting-procedures
                              #:key
                              (max-depth 20)
                              (trace? #f))
  ;; user-setting-procedures keeps the order supplied to produce.  Recipe-local
  ;; settings are discovered during fixed-point resolution and are inserted
  ;; before user settings, so explicit user settings can override recipe-local
  ;; defaults with last-wins rules such as (combining replace).
  (let ((known-recipes (make-hash-table))
        (recipe-settings-seen (make-hash-table))
        (recipe-order '())
        (setting-procedures user-setting-procedures))

    (define (register-recipe! recipe)
      (unless (hashq-ref known-recipes recipe)
        (hashq-set! known-recipes recipe #t)
        (set! recipe-order
              (append recipe-order (list recipe)))))

    (define evaluating-defaults '())

    (define (same-option-key? a b)
      (and (eq? (car a) (car b))
           (eq? (cdr a) (cdr b))))

    (define (option-key->string key)
      (format #f "~a.~a"
              (recipe-name (car key))
              (cdr key)))

    (define (option-default-from-snapshot snapshot recipe option)
      (let ((key (cons recipe (option-name option))))
        (when (find (lambda (k) (same-option-key? k key))
                    evaluating-defaults)
          (error (format #f "recipe: option dependency cycle: ~a"
                         (string-join
                          (map option-key->string
                               (reverse (cons key evaluating-defaults)))
                          " -> "))))
        (set! evaluating-defaults (cons key evaluating-defaults))
        (dynamic-wind
            (lambda () #t)
            (lambda ()
              (define (ref other option-name)
                (register-recipe! other)
                (let ((other-option (recipe-option other option-name)))
                  (unless other-option
                    (error (format #f "recipe: unknown option ~a"
                                   (describe-option
                                    (recipe-name other)
                                    option-name))))
                  (snapshot-ref snapshot
                                other
                                other-option
                                (option-default-from-snapshot
                                 snapshot
                                 other
                                 other-option))))
              (evaluate-option-default option recipe ref))
            (lambda ()
              (set! evaluating-defaults
                    (cdr evaluating-defaults))))))

    (define (snapshot->option-ref snapshot)
      (lambda (recipe option-name)
        (register-recipe! recipe)
        (let ((option (recipe-option recipe option-name)))
          (unless option
            (error (format #f "recipe: unknown option ~a"
                           (describe-option (recipe-name recipe)
                                            option-name))))
          (snapshot-ref snapshot
                        recipe
                        option
                        (option-default-from-snapshot
                         snapshot
                         recipe
                         option)))))

    (define (final-snapshot->option-ref snapshot)
      (lambda (recipe option-name)
        (unless (hashq-ref known-recipes recipe)
          (error (format #f "recipe: cannot read recipe ~a during \
products because it was not registered during resolution"
                         (describe-symbol (recipe-name recipe)))))
        (let ((option (recipe-option recipe option-name)))
          (unless option
            (error (format #f "recipe: unknown option ~a"
                           (describe-option (recipe-name recipe)
                                            option-name))))
          (snapshot-ref snapshot
                        recipe
                        option
                        (option-default-from-snapshot
                         snapshot
                         recipe
                         option)))))

    (define (one-pass option-ref snapshot)
      (let* ((fragments
              (map (lambda (procedure)
                     (let ((out (or (procedure option-ref) '())))
                       (validate-target-fragments! out register-recipe!)
                       out))
                   setting-procedures))
             (indexed (setting-index fragments))
             (new-snapshot (make-hash-table)))
        (for-each
         (lambda (recipe)
           (let ((table (make-hash-table))
                 (recipe-index (hashq-ref indexed recipe)))
             (for-each
              (lambda (option)
                (let* ((option-name (option-name option))
                       (raw-values
                        (and recipe-index
                             (let ((v (hashq-ref recipe-index
                                                 option-name)))
                               ;; setting-index conses values in reverse for
                               ;; each option bucket; reverse here restores the
                               ;; source order seen by rules and revisions.
                               (and v (reverse v)))))
                       (option-default
                        (option-default-from-snapshot
                         snapshot recipe option))
                       (option-value
                        (compute-option-value
                         option option-default (or raw-values '()))))
                  (hashq-set! table option-name option-value)))
              (recipe-options recipe))
             (hashq-set! new-snapshot recipe table)))
         recipe-order)
        new-snapshot))

    (define (value=? a b)
      (cond
       ((and (pair? a) (pair? b))
        (and (value=? (car a) (car b))
             (value=? (cdr a) (cdr b))))
       (else (equal? a b))))

    (define (snapshot=? a b)
      (and (= (hash-count (lambda args #t) a)
              (hash-count (lambda args #t) b))
           (call-with-current-continuation
            (lambda (return)
              (for-each
               (lambda (recipe)
                 (let ((ta (hashq-ref a recipe))
                       (tb (hashq-ref b recipe)))
                   (cond
                    ((not ta) (when tb (return #f)))
                    ((not tb) (return #f))
                    (else
                     (hash-for-each
                      (lambda (option-name va)
                        (unless (value=? va
                                         (hashq-ref tb
                                                    option-name
                                                    %unset))
                          (return #f)))
                      ta)))))
               recipe-order)
              #t))))

    (define %unset (list 'unset))

    (define (collect-recipe-settings!)
      (let ((new-procedures '()))
        (for-each
         (lambda (recipe)
           (when (and (recipe-settings recipe)
                      (not (hashq-ref recipe-settings-seen
                                      recipe)))
             (hashq-set! recipe-settings-seen recipe #t)
             (set! new-procedures
                   (append new-procedures
                           (list
                            (lambda (option-ref)
                              ((recipe-settings recipe)
                               option-ref)))))))
         recipe-order)
        ;; Recipe-local settings must be seen before user settings, so
        ;; explicit user settings can override them with `(combining replace)'.
        (unless (null? new-procedures)
          (set! setting-procedures
                (append new-procedures setting-procedures)))))

    (define (resolve-all!)
      (let loop ((snapshot (make-hash-table)) (n 0))
        (when (>= n max-depth)
          (error (format #f "recipe: fixed-point did not converge after ~a \
iterations, likely a circular dependency"
                         max-depth)))
        (let* ((procedure-count (length setting-procedures))
               (new (one-pass (snapshot->option-ref snapshot)
                              snapshot)))
          (collect-recipe-settings!)
          (let ((grew? (> (length setting-procedures) procedure-count))
                (same? (snapshot=? snapshot new)))
            (if (and same? (not grew?))
                (begin
                  (when trace?
                    (format (current-error-port)
                            "recipe: converged after ~a iteration~:p, "
                            (1+ n))
                    (format (current-error-port)
                            "~a recipe~:p\n"
                            (length recipe-order)))
                  new)
                (loop new (1+ n)))))))

    (let ((final-snapshot #f))
      (values (lambda (recipe option-name)
                (unless final-snapshot
                  (error "recipe: not resolved yet"))
                ((final-snapshot->option-ref final-snapshot)
                 recipe
                 option-name))
              (lambda ()
                (set! final-snapshot (resolve-all!)))
              (lambda () recipe-order)))))

(define* (produce setting-procedures #:key (max-depth 20) (trace? #f))
  "Produce recipe products from SETTING-PROCEDURES.
SETTING-PROCEDURES is an ordered list: procedures are read from left to right,
and each settings form preserves the order written in that form.  For the same
recipe option, this order is the setting stream consumed by option rules and
option revisions.  Recipe-local settings are placed before user-supplied
settings, so later user settings can override them."
  (unless (and (list? setting-procedures)
               (every procedure? setting-procedures))
    (error (format #f "recipe: produce expects a list of setting procedures, \
got: ~s"
                   setting-procedures)))
  (let-values (((option-ref resolve-all! get-recipes)
                (make-produce-engine setting-procedures
                                     #:max-depth max-depth
                                     #:trace? trace?)))
    (resolve-all!)
    (append-map
     (lambda (recipe)
       (let ((out ((recipe-products recipe) option-ref)))
         (unless (list? out)
           (error (format #f "recipe: products procedure for recipe ~a must \
return a list or #f, got: ~s"
                          (describe-symbol (recipe-name recipe))
                          out)))
         out))
     (get-recipes))))
