;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (craft recipe rules ordering)
  #:export (ordering
            order
            order?
            order-name
            order-value
            order-at
            order-before
            order-after)

  ;; Common
  #:use-module ((rnrs sorting)
                #:select (list-sort))
  #:use-module ((srfi srfi-1)
                #:select (every
                          filter
                          find
                          fold))
  #:use-module ((srfi srfi-9)
                #:select (define-record-type))
  ;; Frameworks
  #:use-module ((craft recipe protocol)
                #:select (make-option-rule)))

(define (describe-symbol x)
  (if (symbol? x)
      (format #f "'~a" x)
      (format #f "~s" x)))

(define %no-order-value (list 'no-order-value))

(define (order-value-missing? value)
  (eq? value %no-order-value))

(define-record-type <order>
  (%make-order name value at before after)
  order?
  (name   order-name)
  (value  order-value)
  (at     order-at)
  (before order-before)
  (after  order-after))

(define (ensure-symbol! who field value)
  (unless (symbol? value)
    (error (format #f "recipe: ~a expected ~a to be a symbol, got: ~s"
                   who field value))))

(define (normalize-order-refs who field refs)
  (cond
   ((not refs) '())
   ((symbol? refs) (list refs))
   ((and (list? refs) (every symbol? refs)) refs)
   (else
    (error (format #f "recipe: ~a expected ~a to be a symbol or list of \
symbols, got: ~s"
                   who field refs)))))

(define* (order #:optional (value %no-order-value)
                #:key name at before after)
  (when name
    (ensure-symbol! 'order '#:name name))
  (when (and (not name)
             (order-value-missing? value))
    (error "recipe: anonymous order needs a value"))
  (when at
    (ensure-symbol! 'order '#:at at))
  (%make-order name
               value
               at
               (normalize-order-refs 'order '#:before before)
               (normalize-order-refs 'order '#:after after)))

(define (order-list? xs)
  (and (list? xs)
       (every order? xs)))

(define (normalize-orders value)
  (cond
   ((null? value) '())
   ((order? value) (list value))
   ((order-list? value) value)
   (else
    (error (format #f "recipe: expected order or list of orders, got: ~s"
                   value)))))

(define (previous-order orders ref)
  (let loop ((prev #f) (rest orders))
    (cond
     ((null? rest) #f)
     ((eq? (car rest) ref) prev)
     (else (loop (car rest) (cdr rest))))))

(define (next-order orders ref)
  (let loop ((rest orders))
    (cond
     ((null? rest) #f)
     ((eq? (car rest) ref)
      (and (pair? (cdr rest)) (cadr rest)))
     (else (loop (cdr rest))))))

(define (consq* x xs)
  (if (memq x xs) xs (append xs (list x))))

(define (append-unique-symbols xs ys)
  (fold consq* xs ys))

(define (collect-orders declared-orders orders)
  (unless (order-list? orders)
    (error (format #f "recipe: ordering expected orders, got: ~s" orders)))
  (when (null? declared-orders)
    (error "recipe: ordering needs at least one declared order"))

  (define (declared-order? x) (memq x declared-orders))

  (define order-states '())
  (define order-sequence '())

  (define (make-state name value at before after index)
    (vector name value at before after index))

  (define (state-name st)   (vector-ref st 0))
  (define (state-value st)  (vector-ref st 1))
  (define (state-at st)     (vector-ref st 2))
  (define (state-before st) (vector-ref st 3))
  (define (state-after st)  (vector-ref st 4))
  (define (state-index st)  (vector-ref st 5))

  (define (set-state-value! st v)  (vector-set! st 1 v))
  (define (set-state-at! st v)     (vector-set! st 2 v))
  (define (set-state-before! st v) (vector-set! st 3 v))
  (define (set-state-after! st v)  (vector-set! st 4 v))

  (define (order-state name)
    (assq-ref order-states name))

  (let loop ((rest orders) (i 0))
    (unless (null? rest)
      (let* ((o        (car rest))
             (raw-name (order-name o))
             (name     (or raw-name (gensym "anonymous-order"))))
        (when (declared-order? name)
          (error (format #f "recipe: order name ~a conflicts with declared \
order"
                         (describe-symbol name))))
        (let ((at (order-at o)))
          (when at
            (unless (declared-order? at)
              (error (format #f "recipe: order #:at target must be a \
declared order, got ~a"
                             (describe-symbol at))))))
        (let ((st (order-state name)))
          (unless st
            (set! st (make-state name
                                 %no-order-value
                                 #f
                                 '()
                                 '()
                                 i))
            (set! order-states (cons (cons name st) order-states))
            (set! order-sequence (append order-sequence (list name))))
          (let ((at (order-at o)))
            (when at
              (let ((old (state-at st)))
                (cond
                 ((not old) (set-state-at! st at))
                 ((not (eq? old at))
                  (error (format #f "recipe: conflicting #:at for order \
~a: ~a and ~a"
                                 (describe-symbol name)
                                 (describe-symbol old)
                                 (describe-symbol at))))))))
          (unless (order-value-missing? (order-value o))
            (unless (order-value-missing? (state-value st))
              (error (format #f "recipe: duplicate value for order ~a"
                             (describe-symbol name))))
            (set-state-value! st (order-value o)))
          (set-state-before!
           st
           (append-unique-symbols (state-before st)
                                  (order-before o)))
          (set-state-after!
           st
           (append-unique-symbols (state-after st)
                                  (order-after o))))
        (loop (cdr rest) (1+ i)))))

  (define known-orders (append declared-orders order-sequence))

  (define (known-order? ref)
    (memq ref known-orders))

  (for-each (lambda (name)
              (let ((st (order-state name)))
                (for-each (lambda (ref)
                            (unless (known-order? ref)
                              (error (format #f "recipe: unknown order ~a"
                                             (describe-symbol ref)))))
                          (append (state-before st)
                                  (state-after st)))))
            order-sequence)

  (define section-cache (make-hash-table))
  (define section-stack (make-hash-table))

  (define (section=? a b)
    (and (equal? (car a) (car b))
         (equal? (cdr a) (cdr b))))

  (define (add-section candidate sections)
    (if (find (lambda (s)
                (section=? s candidate))
              sections)
        sections
        (cons candidate sections)))

  (define (ref-section-for-after ref)
    (if (declared-order? ref)
        (cons ref (next-order declared-orders ref))
        (order-section ref)))

  (define (ref-section-for-before ref)
    (if (declared-order? ref)
        (cons (previous-order declared-orders ref) ref)
        (order-section ref)))

  (define (order-section name)
    (or (hashq-ref section-cache name)
        (let ((st (order-state name)))
          (unless st
            (error (format #f "recipe: unknown order ~a"
                           (describe-symbol name))))
          (when (hashq-ref section-stack name)
            (error "recipe: cyclic order section references"))
          (hashq-set! section-stack name #t)
          (let* ((at (state-at st))
                 (sections
                  (fold add-section
                        (fold add-section
                              '()
                              (map ref-section-for-after
                                   (state-after st)))
                        (map ref-section-for-before
                             (state-before st)))))
            (let ((section
                   (cond
                    (at
                     (let ((declared-section
                            (cons at (next-order declared-orders at))))
                       (for-each
                        (lambda (candidate)
                          (unless (section=? declared-section candidate)
                            (error (format #f "recipe: order ~a has \
inconsistent section constraints"
                                           (describe-symbol name)))))
                        sections)
                       declared-section))
                    ((null? sections)
                     (error (format #f "recipe: order ~a needs #:at or a \
relative order"
                                    (describe-symbol name))))
                    ((null? (cdr sections))
                     (car sections))
                    (else
                     (error (format #f "recipe: order ~a has inconsistent \
section constraints"
                                    (describe-symbol name)))))))
              (hashq-remove! section-stack name)
              (hashq-set! section-cache name section)
              section)))))

  (for-each order-section order-sequence)

  (define nodes (append declared-orders order-sequence))
  (define adjacency (make-hash-table))
  (define indegree  (make-hash-table))

  (define (ensure-node! node)
    (unless (hashq-ref adjacency node)
      (hashq-set! adjacency node '()))
    (unless (hashq-ref indegree node)
      (hashq-set! indegree node 0)))

  (define (add-edge! from to)
    (when (and from to)
      (ensure-node! from)
      (ensure-node! to)
      (let ((outs (hashq-ref adjacency from)))
        (unless (memq to outs)
          (hashq-set! adjacency from (cons to outs))
          (hashq-set! indegree to
                      (1+ (hashq-ref indegree to 0)))))))

  (for-each ensure-node! nodes)

  (let loop ((rest declared-orders))
    (when (and (pair? rest) (pair? (cdr rest)))
      (add-edge! (car rest) (cadr rest))
      (loop (cdr rest))))

  (for-each
   (lambda (name)
     (let* ((st    (order-state name))
            (sec   (order-section name))
            (left  (car sec))
            (right (cdr sec)))
       (add-edge! left name)
       (add-edge! name right)
       (for-each (lambda (ref) (add-edge! name ref))
                 (state-before st))
       (for-each (lambda (ref) (add-edge! ref name))
                 (state-after st))))
   order-sequence)

  (define node-rank
    (let loop ((rest nodes) (i 0) (acc '()))
      (if (null? rest)
          acc
          (loop (cdr rest) (1+ i) (cons (cons (car rest) i) acc)))))

  (define (rank node)
    (or (assq-ref node-rank node) 1000000))

  (define (sort-ready ready)
    (list-sort (lambda (a b) (< (rank a) (rank b))) ready))

  (let loop ((ready  (sort-ready
                      (filter (lambda (node)
                                (zero? (hashq-ref indegree node 0)))
                              nodes)))
             (sorted '())
             (seen   0))
    (cond
     ((null? ready)
      (if (= seen (length nodes))
          (let collect ((rest (reverse sorted))
                        (values '()))
            (if (null? rest)
                (reverse values)
                (let* ((node (car rest))
                       (st   (order-state node)))
                  (if (and st
                           (not (order-value-missing?
                                 (state-value st))))
                      (collect (cdr rest)
                               (cons (state-value st) values))
                      (collect (cdr rest) values)))))
          (error "recipe: cyclic orders")))
     (else
      (let* ((node (car ready))
             (rest-ready (cdr ready))
             (new-ready rest-ready))
        (for-each (lambda (to)
                    (let ((n (1- (hashq-ref indegree to 0))))
                      (hashq-set! indegree to n)
                      (when (zero? n)
                        (set! new-ready (cons to new-ready)))))
                  (reverse (hashq-ref adjacency node '())))
        (loop (sort-ready new-ready)
              (cons node sorted)
              (1+ seen)))))))

(define (symbol-list? xs)
  (and (list? xs)
       (every symbol? xs)))

(define (ordering orders)
  (unless (symbol-list? orders)
    (error (format #f "recipe: ordering expected orders to be a list of \
symbols, got: ~s"
                   orders)))
  (when (null? orders)
    (error "recipe: ordering needs at least one order"))
  (make-option-rule
   'ordering
   (lambda (accumulated)
     (let ((initial (normalize-orders (car accumulated))))
       (let loop ((collected initial)
                  (rest (cdr accumulated)))
         (if (null? rest)
             (collect-orders orders collected)
             (let ((payload (car rest)))
               (loop (append collected
                             (normalize-orders payload))
                     (cdr rest)))))))))
