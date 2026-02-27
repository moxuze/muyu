;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (muyu utils template)
  #:export (template-tools)

  ;; frameworks
  #:use-module ((guix gexp)
                 #:select (computed-file
                           gexp
                           with-imported-modules)))

(define (alist->gexp alist)
  #~'#$(map
        (lambda (pair)
          #~(#$(car pair) . #$(cdr pair)))
        alist))

(define (pattern-pair string-or-pair)
  (if (string? string-or-pair)
      (cons string-or-pair 1)
      string-or-pair))

(define* (template-tools #:key (bindings '())
                               (pattern  "@\\$\\{(.+)\\}\\$@"))
  (let* ((template-bindings
          (make-parameter bindings alist->gexp))
         (template-pattern
          (make-parameter pattern pattern-pair))
         (template-file
          (lambda* (name file #:optional (bindings #f) #:key (pattern #f))
            (let* ((bindings        (or (and=> bindings alist->gexp)
                                        (template-bindings)))
                   (pattern-pair    (or (and=> pattern pattern-pair)
                                        (template-pattern)))
                   (pattern         (car pattern-pair))
                   (key-symbol      'key)
                   (matched-symbols (append (make-list (cdr pattern-pair) '_)
                                            (list key-symbol))))
              (computed-file
               name
               (with-imported-modules '((guix build utils))
                 #~(begin
                     (use-modules ((guix build utils) #:select (substitute*)))
                     (let* ((bindings #$bindings)
                            (pattern  #$pattern))
                       (copy-file #$file #$output)
                       (substitute* #$output
                         ((pattern #$@matched-symbols)
                          (or (assoc-ref bindings #$key-symbol)
                              (error
                               (format
                                #f
                                "The key ~s not found in the bindings: ~s."
                                #$key-symbol
                                bindings)))))))))))))
    (values template-file template-bindings template-pattern)))
