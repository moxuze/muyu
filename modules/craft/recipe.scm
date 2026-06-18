;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (craft recipe)
  #:export (recipe

            option
            options

            setting
            settings

            product
            products

            revise)

  #:re-export (produce

               combining
               merge
               replace

               ordering
               order)

  ;; Common
  #:use-module ((srfi srfi-11)
                #:select (let-values))
  ;; Frameworks
  #:use-module ((craft recipe protocol)
                #:select (make-option
                          make-option-revision
                          make-recipe
                          produce))
  #:use-module ((craft recipe rules combining)
                #:select (combining
                          merge
                          replace))
  #:use-module ((craft recipe rules ordering)
                #:select (order
                          ordering)))

(define %current-recipe (make-parameter #f))

(define %current-option-ref
  (make-parameter
   (lambda args
     (error "recipe: & used outside recipe evaluation"))))

;; Target fragments

(define-syntax %target-fragments
  (syntax-rules ()
    ((_ (recipe (option value) ...) ...)
     (list
      (list recipe (list 'option value) ...)
      ...))))

;; Shared syntax classification helpers are kept inside individual macro
;; transformers because syntax objects are not ordinary runtime values.

;; Revision form used inside an option setting.
;;
;;   (revise (default-setting accumulated-settings apply-rule) body ...)
;;
;; body must return the new complete accumulated-settings list.  The input
;; accumulated-settings contains settings that appear before this revise form;
;; later settings in the same settings form, and later setting procedures
;; passed to produce, continue after the returned list.
(define-syntax revise
  (lambda (stx)
    (syntax-case stx ()
      ((_ (default-setting accumulated-settings apply-rule) body ...)
       (and (identifier? #'default-setting)
            (identifier? #'accumulated-settings)
            (identifier? #'apply-rule)
            (not (null? (syntax->datum #'(body ...)))))
       #'(make-option-revision
          (lambda (default-setting accumulated-settings apply-rule)
            body ...)))
      ((_ bad ...)
       (syntax-violation
        'revise
        (string-append
         "expected (revise (default-setting accumulated-settings apply-rule) "
         "body ...")
        stx)))))


;; Options

(define-syntax option
  (lambda (stx)
    (syntax-case stx ()
      ((_ name predicate option-default-expression)
       #'(make-option
          'name
          predicate
          (lambda (self option-ref)
            (parameterize ((%current-recipe self)
                           (%current-option-ref option-ref))
              option-default-expression))
          (combining replace)))
      ((_ name predicate option-default-expression rule)
       #'(make-option
          'name
          predicate
          (lambda (self option-ref)
            (parameterize ((%current-recipe self)
                           (%current-option-ref option-ref))
              option-default-expression))
          rule))
      ((_ bad ...)
       (syntax-violation 'option "bad option form" stx)))))

(define-syntax options
  (lambda (stx)
    (define (rewrite-reader expr reader-id)
      (if (not reader-id)
          expr
          (syntax-case expr (quote quasiquote)
            ((quote datum) expr)
            ((quasiquote datum) expr)
            ((head option)
             (and (identifier? #'head)
                  (eq? (syntax->datum #'head) '&))
             #'((%current-option-ref) self 'option))
            ((head recipe option)
             (and (identifier? #'head)
                  (eq? (syntax->datum #'head) '&))
             #'((%current-option-ref) recipe 'option))
            ((item ...)
             (with-syntax (((item* ...)
                            (map (lambda (x)
                                   (rewrite-reader x reader-id))
                                 #'(item ...))))
               #'(item* ...)))
            (_ expr))))
    (define (option-expression item reader-id)
      (define (build name predicate default rule)
        (if reader-id
            #`(make-option
               '#,name
               #,predicate
               (lambda (self option-ref)
                 (parameterize ((%current-recipe self)
                                (%current-option-ref option-ref))
                   #,(rewrite-reader default reader-id)))
               #,rule)
            #`(make-option
               '#,name
               #,predicate
               (lambda (self option-ref)
                 (parameterize ((%current-recipe self)
                                (%current-option-ref option-ref))
                   #,default))
               #,rule)))
      (syntax-case item ()
        ((head name predicate option-default-expression)
         (and (identifier? #'head)
              (eq? (syntax->datum #'head) 'option))
         (build #'name
                #'predicate
                #'option-default-expression
                #'(combining replace)))
        ((head name predicate option-default-expression rule)
         (and (identifier? #'head)
              (eq? (syntax->datum #'head) 'option))
         (build #'name
                #'predicate
                #'option-default-expression
                #'rule))
        ((name predicate option-default-expression)
         (build #'name
                #'predicate
                #'option-default-expression
                #'(combining replace)))
        ((name predicate option-default-expression rule)
         (build #'name
                #'predicate
                #'option-default-expression
                #'rule))
        (_
         (syntax-violation 'options "bad option body item" item))))
    (define (items-expression items reader-id)
      (with-syntax (((part ...)
                     (map (lambda (item)
                            (item-expression item reader-id))
                          items)))
        #'(append part ...)))
    (define (item-expression item reader-id)
      (syntax-case item (when unless begin if let let* letrec)
        ((when test body ...)
         (with-syntax ((body-list
                        (items-expression #'(body ...) reader-id)))
           #'(if test body-list '())))
        ((unless test body ...)
         (with-syntax ((body-list
                        (items-expression #'(body ...) reader-id)))
           #'(if test '() body-list)))
        ((begin body ...)
         (items-expression #'(body ...) reader-id))
        ((if test then else)
         (with-syntax ((then-list
                        (item-expression #'then reader-id))
                       (else-list
                        (item-expression #'else reader-id)))
           #'(if test then-list else-list)))
        ((let bindings body ...)
         (with-syntax ((body-list
                        (items-expression #'(body ...) reader-id)))
           #'(let bindings body-list)))
        ((let* bindings body ...)
         (with-syntax ((body-list
                        (items-expression #'(body ...) reader-id)))
           #'(let* bindings body-list)))
        ((letrec bindings body ...)
         (with-syntax ((body-list
                        (items-expression #'(body ...) reader-id)))
           #'(letrec bindings body-list)))
        (_
         (with-syntax ((option-record
                        (option-expression item reader-id)))
           #'(list option-record)))))
    (syntax-case stx ()
      ((_ (reader) body ...)
       (and (identifier? #'reader)
            (eq? (syntax->datum #'reader) '&))
       (items-expression #'(body ...) #'reader))
      ((_ body ...)
       (items-expression #'(body ...) #f)))))

;; Settings
;;
;; A settings form is order-preserving.  Its target fragments are emitted
;; in the same order they are written, including option settings inside one
;; target fragment.  produce also preserves the order of its
;; setting-procedures list, so revisions and ordering/combining rules can rely
;; on a stable setting stream.

(define-syntax setting
  (syntax-rules ()
    ((_ item ...)
     (%target-fragments item ...))))

(define-syntax settings
  (lambda (stx)
    (define (rewrite-reader expr)
      (syntax-case expr (quote quasiquote)
        ((quote datum) expr)
        ((quasiquote datum) expr)
        ((head option)
         (and (identifier? #'head)
              (eq? (syntax->datum #'head) '&))
         #'((%current-option-ref) (%current-recipe) 'option))
        ((head recipe option)
         (and (identifier? #'head)
              (eq? (syntax->datum #'head) '&))
         #'((%current-option-ref) recipe 'option))
        ((item ...)
         (with-syntax (((item* ...)
                        (map rewrite-reader #'(item ...))))
           #'(item* ...)))
        (_ expr)))
    (define (setting-expression item)
      (syntax-case item ()
        ((head target ...)
         (and (identifier? #'head)
              (eq? (syntax->datum #'head) 'setting))
         #'(%target-fragments target ...))
        (_
         (with-syntax ((target item))
           #'(%target-fragments target)))))
    (define (items-expression items)
      (with-syntax (((part ...)
                     (map item-expression items)))
        #'(append part ...)))
    (define (item-expression item)
      (syntax-case item (when unless begin if let let* letrec)
        ((when test body ...)
         (with-syntax ((body-list (items-expression #'(body ...))))
           #'(if test body-list '())))
        ((unless test body ...)
         (with-syntax ((body-list (items-expression #'(body ...))))
           #'(if test '() body-list)))
        ((begin body ...)
         (items-expression #'(body ...)))
        ((if test then else)
         (with-syntax ((then-list (item-expression #'then))
                       (else-list (item-expression #'else)))
           #'(if test then-list else-list)))
        ((let bindings body ...)
         (with-syntax ((body-list (items-expression #'(body ...))))
           #'(let bindings body-list)))
        ((let* bindings body ...)
         (with-syntax ((body-list (items-expression #'(body ...))))
           #'(let* bindings body-list)))
        ((letrec bindings body ...)
         (with-syntax ((body-list (items-expression #'(body ...))))
           #'(letrec bindings body-list)))
        (_
         (setting-expression item))))
    (syntax-case stx ()
      ((_ (reader) body ...)
       (and (identifier? #'reader)
            (eq? (syntax->datum #'reader) '&))
       (with-syntax ((body-list
                      (items-expression
                       (map rewrite-reader #'(body ...))))
                     (reader #'reader))
         #'(lambda (option-ref)
             (parameterize ((%current-option-ref option-ref))
               (let-syntax
                   ((reader
                     (syntax-rules ()
                       ((_ option)
                        ((%current-option-ref) (%current-recipe) 'option))
                       ((_ recipe option)
                        ((%current-option-ref) recipe 'option)))))
                 body-list)))))
      ((_ body ...)
       (with-syntax ((body-list (items-expression #'(body ...))))
         #'(lambda (option-ref)
             (parameterize ((%current-option-ref option-ref))
               body-list)))))))

;; Products

(define-syntax product
  (syntax-rules ()
    ((_ item ...)
     (list item ...))))

(define-syntax products
  (lambda (stx)
    (define (rewrite-reader expr)
      (syntax-case expr (quote quasiquote)
        ((quote datum) expr)
        ((quasiquote datum) expr)
        ((head option)
         (and (identifier? #'head)
              (eq? (syntax->datum #'head) '&))
         #'((%current-option-ref) (%current-recipe) 'option))
        ((head recipe option)
         (and (identifier? #'head)
              (eq? (syntax->datum #'head) '&))
         #'((%current-option-ref) recipe 'option))
        ((item ...)
         (with-syntax (((item* ...)
                        (map rewrite-reader #'(item ...))))
           #'(item* ...)))
        (_ expr)))
    (define (product-expression item)
      (syntax-case item ()
        ((head value ...)
         (and (identifier? #'head)
              (eq? (syntax->datum #'head) 'product))
         #'(list value ...))
        (_
         (with-syntax ((value item))
           #'(list value)))))
    (define (items-expression items)
      (with-syntax (((part ...)
                     (map item-expression items)))
        #'(append part ...)))
    (define (item-expression item)
      (syntax-case item (when unless begin if let let* letrec)
        ((when test body ...)
         (with-syntax ((body-list (items-expression #'(body ...))))
           #'(if test body-list '())))
        ((unless test body ...)
         (with-syntax ((body-list (items-expression #'(body ...))))
           #'(if test '() body-list)))
        ((begin body ...)
         (items-expression #'(body ...)))
        ((if test then else)
         (with-syntax ((then-list (item-expression #'then))
                       (else-list (item-expression #'else)))
           #'(if test then-list else-list)))
        ((let bindings body ...)
         (with-syntax ((body-list (items-expression #'(body ...))))
           #'(let bindings body-list)))
        ((let* bindings body ...)
         (with-syntax ((body-list (items-expression #'(body ...))))
           #'(let* bindings body-list)))
        ((letrec bindings body ...)
         (with-syntax ((body-list (items-expression #'(body ...))))
           #'(letrec bindings body-list)))
        (_
         (product-expression item))))
    (syntax-case stx ()
      ((_ (reader) body ...)
       (and (identifier? #'reader)
            (eq? (syntax->datum #'reader) '&))
       (with-syntax ((body-list
                      (items-expression
                       (map rewrite-reader #'(body ...))))
                     (reader #'reader))
         #'(lambda (option-ref)
             (parameterize ((%current-option-ref option-ref))
               (let-syntax
                   ((reader
                     (syntax-rules ()
                       ((_ option)
                        ((%current-option-ref) (%current-recipe) 'option))
                       ((_ recipe option)
                        ((%current-option-ref) recipe 'option)))))
                 body-list)))))
      ((_ body ...)
       (with-syntax ((body-list (items-expression #'(body ...))))
         #'(lambda (option-ref)
             (parameterize ((%current-option-ref option-ref))
               body-list)))))))

;; Recipe definition form

(define-syntax recipe
  (lambda (stx)
    (define (section-kind section)
      (syntax-case section (options settings products)
        ((options . _) 'options)
        ((settings . _) 'settings)
        ((products . _) 'products)
        (_ (syntax-violation 'recipe
                             "expected options, settings, or products section"
                             section))))
    (define (select-sections sections)
      (let loop ((rest sections)
                 (options-section #f)
                 (settings-section #f)
                 (products-section #f))
        (syntax-case rest ()
          (() (values options-section settings-section products-section))
          ((section more ...)
           (case (section-kind #'section)
             ((options)
              (when options-section
                (syntax-violation 'recipe
                                  "duplicate options section"
                                  #'section))
              (loop #'(more ...) #'section settings-section products-section))
             ((settings)
              (when settings-section
                (syntax-violation 'recipe
                                  "duplicate settings section"
                                  #'section))
              (loop #'(more ...) options-section #'section products-section))
             ((products)
              (when products-section
                (syntax-violation 'recipe
                                  "duplicate products section"
                                  #'section))
              (loop #'(more ...)
                    options-section
                    settings-section
                    #'section)))))))
    (define (compile-settings section)
      (syntax-case section (settings &)
        ((settings (&) body ...)
         #'(lambda (option-ref)
             (parameterize ((%current-recipe self))
               ((settings (&) body ...) option-ref))))
        ((settings body ...)
         #'(lambda (option-ref)
             (parameterize ((%current-recipe self))
               ((settings body ...) option-ref))))))
    (define (compile-products section)
      (syntax-case section (products &)
        ((products (&) body ...)
         #'(lambda (option-ref)
             (parameterize ((%current-recipe self))
               ((products (&) body ...) option-ref))))
        ((products body ...)
         #'(lambda (option-ref)
             (parameterize ((%current-recipe self))
               ((products body ...) option-ref))))))
    (syntax-case stx ()
      ((_ name section ...)
       (let-values (((options-section settings-section products-section)
                     (select-sections #'(section ...))))
         (unless options-section
           (syntax-violation 'recipe
                             "missing options section"
                             stx))
         (with-syntax ((option-records options-section)
                       (settings-procedure
                        (if settings-section
                            (compile-settings settings-section)
                            #'#f))
                       (products-procedure
                        (if products-section
                            (compile-products products-section)
                            #'#f)))
           #'(letrec ((self
                       (make-recipe
                        name
                        option-records
                        #:settings settings-procedure
                        #:products products-procedure)))
               self)))))))
