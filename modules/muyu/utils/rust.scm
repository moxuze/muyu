;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (muyu utils rust)
  #:export (%rust-imported-modules
            %rust-imported-modules/copy
            %rust-modules
            %rust-modules/copy
            muyu-cargo-inputs
            rust-install/copy
            rust-install-phase/copy)

  ;; Commmon
  #:use-module ((srfi srfi-26)
                #:select (cut))
  ;; Frameworks
  #:use-module ((guix build-system cargo)
                #:select (%cargo-build-system-modules
                          cargo-inputs))
  #:use-module ((guix build-system copy)
                #:select (%copy-build-system-modules))
  #:use-module ((guix gexp)
                #:select (gexp)))

(define %rust-imported-modules
  %cargo-build-system-modules)

(define %rust-imported-modules/copy
  (append %cargo-build-system-modules
          %copy-build-system-modules))

(define %rust-modules
  '((guix build cargo-build-system)
    (guix build utils)))

(define %rust-modules/copy
  (cons '((guix build copy-build-system) #:prefix copy:)
        %rust-modules))

(define-syntax rust-install/copy
  (syntax-rules ()
    ((_ %args %install-plan)
     (rust-install/copy %args () %install-plan))
    ((_ %args %available-helpers %install-plan)
     #~(let ((target
              (and (memq 'target (quote %available-helpers))
                   (lambda (item)
                     (let* ((arg
                             (lambda (keyword)
                               (let ((value (memq keyword %args)))
                                 (and value (cadr value)))))
                            (target       (arg #:target))
                            (cargo-target (arg #:cargo-target)))
                       (if target
                           (format #f "target/~a/~a" cargo-target item)
                           (format #f "target/~a" item))))))
             (release
              (and (memq 'release (quote %available-helpers))
                   (lambda (item)
                     (let* ((arg
                             (lambda (keyword)
                               (let ((value (memq keyword %args)))
                                 (and value (cadr value)))))
                            (target       (arg #:target))
                            (cargo-target (arg #:cargo-target)))
                       (if target
                           (format #f "target/~a/release/~a" cargo-target item)
                           (format #f "target/release/~a" item)))))))
         (apply (assoc-ref copy:%standard-phases 'install)
                #:install-plan %install-plan
                %args)))))

(define-syntax rust-install-phase/copy
  (syntax-rules ()
    ((_ %install-plan)
     (rust-install-phase/copy () %install-plan))
    ((_ %available-helpers %install-plan)
     #~(lambda args
         #+(rust-install/copy args %available-helpers %install-plan)))))

(define muyu-cargo-inputs
  (cut cargo-inputs <> #:module '(muyu packages rust-crates)))
