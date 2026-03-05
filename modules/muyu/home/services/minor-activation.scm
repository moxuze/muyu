;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (muyu home services minor-activation)
  #:export (home-minor-activation-configuration
            home-minor-activation-configuration?
            home-minor-activation-configuration-helper
            home-minor-activation-configuration-home-minor-environments
            home-minor-activation-configuration-id-environment-variables-name
            home-minor-activation-configuration-ids-separator

            home-minor-activation-service-type

            home-minor-environment
            home-minor-environment?
            home-minor-environment-id
            home-minor-environment-value)

  ;; common
  #:use-module ((srfi srfi-1)
                #:select (concatenate
                          fold))
  ;; frameworks
  #:use-module ((guix diagnostics)
                #:select (leave))
  #:use-module ((guix gexp)
                #:select (file-append
                          gexp
                          gexp->script
                          with-imported-modules))
  #:use-module ((guix i18n)
                #:select (G_))
  #:use-module ((guix memoization)
                #:select (mlambdaq))
  #:use-module ((guix modules)
                #:select (source-module-closure))
  #:use-module ((guix monads)
                #:select (mlet*
                          mapm
                          return))
  #:use-module ((guix packages)
                #:select (package?))
  #:use-module ((guix records)
                #:select (define-record-type*))
  #:use-module ((guix store)
                #:select (%store-monad))
  #:use-module ((gnu services)
                #:select (fold-services
                          service-extension
                          service-type
                          service-value
                          simple-service))
  #:use-module ((gnu services configuration)
                #:select (define-configuration/no-serialization
                          list-of))
  ;; services
  #:use-module ((gnu home)
                #:select (home-environment
                          home-environment-derivation
                          home-environment-services
                          home-environment-user-services
                          home-environment-with-provenance))
  #:use-module ((gnu home services)
                #:select (home-activation-service-type
                          home-environment-variables-service-type
                          home-profile-service-type
                          home-service-type))
  ;; packages
  #:use-module ((gnu packages guile)
                #:select (guile-3.0))
  #:use-module ((muyu packages minor-activation-helpers)
                #:select (guix-home-minor-activate)))

(define-record-type* <home-minor-environment>
  home-minor-environment make-home-minor-environment home-minor-environment?
  (id    home-minor-environment-id)     ; string
  (value home-minor-environment-value)) ; home-environment

(define list-of-home-minor-environments?
  (list-of home-minor-environment?))

(define (package-or-#f? value)
  (or (not value)
      (package? value)))

(define (string-or-#f? value)
  (or (not value)
      (string? value)))

(define-configuration/no-serialization home-minor-activation-configuration
  (home-minor-environments
   (list-of-home-minor-environments '())
   "The list of @code{home-minor-environment} instances you want to activate.")
  (helper
   (package-or-#f guix-home-minor-activate)
   "The helper package to invoke the @code{minor-activate}.")
  (ids-separator
   (string-or-#f "/")
   "The separator used to split nested home minor environment IDs.
Set to @code{#f} to disable nested ID representation.")
  (id-environment-variables-name
   (string-or-#f "GUIX_HOME_MINOR_ENVIRONMENT_ID")
   "The name part of an environment variable formed as
@code{<id-environment-variables-name>=<home-minor-environment-id>}
such as GUIX_HOME_MINOR_ENVIRONMENT_ID=\"my-home-minor-environment-id\"
in every instance of @code{home-minor-environments}.
Set to @code{#f} to disable ID environment variables."))

(define (home-minor-activation-environment-variables config id)
  (or (and=> (home-minor-activation-configuration-id-environment-variables-name
              config)
             (lambda (id-env-name)
               (list (cons id-env-name id))))
      '()))

(define (home-minor-activation-profile config)
  (or (and=> (home-minor-activation-configuration-helper config)
             list)
      '()))

(define (home-environment-with-minor-activation-services he config id)
  (home-environment
    (inherit he)
    (services
     (cons* (simple-service
             'home-minor-activation-environment-variables
             home-environment-variables-service-type
             (home-minor-activation-environment-variables config id))
            (simple-service
             'home-minor-activation-profile
             home-profile-service-type
             (home-minor-activation-profile config))
            (home-environment-user-services he)))))

(define (%flatten-home-minor-environments config id-path)
  (fold
   (lambda (hme flat-hmes)
     (let* ((id        (home-minor-environment-id hme))
            (he        (home-minor-environment-value hme))
            (separator (home-minor-activation-configuration-ids-separator
                        config))
            (he-config (and=> (false-if-exception
                               (fold-services
                                (home-environment-services he)
                                #:target-type
                                home-minor-activation-service-type))
                              service-value))
            (flat-id   (string-concatenate-reverse (cons id id-path)))
            (flat-he   (home-environment-with-minor-activation-services
                        he (or he-config config) flat-id)))
      (append flat-hmes
              (list (home-minor-environment
                      (id flat-id)
                      (value flat-he)))
              (if he-config
                  (%flatten-home-minor-environments
                   he-config
                   (if separator
                       (cons* separator id id-path)
                       '()))
                  '()))))
   '()
   (home-minor-activation-configuration-home-minor-environments config)))

(define (leave-if-has-duplicate-ids hmes)
  (let ((seen (make-hash-table)))
    (for-each
     (lambda (hme)
       (let ((id (home-minor-environment-id hme))
             (he (home-minor-environment-value hme)))
         (if (hash-ref seen id)
             (leave
               (G_ "Duplicate home minor environment IDs detected: ~s.~%")
               id)
             (hash-set! seen id #t))))
     hmes))
  #t)

(define (%display-available-home-minor-environment-ids-gexp ids id)
  #~(format
     #t
     "~a~%Available home minor environment IDs: ~s~%"
     #$(if id
           (format #f "Now the home minor environment ID is: ~s" id)
           "Now is in the major home minor environment")
     '#$ids))

(define flatten-home-minor-environments
  (mlambdaq (config)
    (let* ((hmes (%flatten-home-minor-environments config '()))
           (%    (leave-if-has-duplicate-ids hmes))
           (ids  (map home-minor-environment-id hmes)))
      (map
       (lambda (hme)
         (let ((id (home-minor-environment-id hme))
               (he (home-minor-environment-value hme)))
           (home-minor-environment
             (id id)
             (value
              (home-environment
                (inherit he)
                (services
                 (cons* (simple-service
                         'display-available-home-minor-environment-ids
                         home-activation-service-type
                         (%display-available-home-minor-environment-ids-gexp
                          ids
                          id))
                        (home-environment-user-services he))))))))
       hmes))))

(define (display-available-home-minor-environment-ids-gexp config)
  (let* ((hmes (flatten-home-minor-environments config))
         (ids  (map home-minor-environment-id hmes)))
    (%display-available-home-minor-environment-ids-gexp ids #f)))

(define (compute-minor-activate-script drvs)
  (gexp->script
   "minor-activate"
   (with-imported-modules (source-module-closure '(guix profiles))
     #~(let* ((activations '#$(map
                               (lambda (pair)
                                 #~(#$(car pair)
                                    .
                                    #$(file-append (cdr pair) "/activate")))
                               drvs))
              (ids         (map car activations))
              (args        (command-line))
              (default     (string-append (@ (guix profiles)
                                             %profile-directory)
                                          "/guix-home/activate"))
              (activate    (lambda (activation)
                             (setenv "GUIX_NEW_HOME" (dirname activation))
                             (primitive-load activation)
                             (setenv "GUIX_NEW_HOME" #f))))
         (case (length args)
           ((1)
            (activate default))
           ((2)
            (let* ((id         (cadr args))
                   (activation (assoc-ref activations id)))
              (if activation
                  (activate activation)
                  (format
                   #t
                   "Invalid home minor environment ID: ~s~%Available IDs: ~s~%"
                   id
                   ids))))
           (else
            (format
             #t
             "Usage: minor-activate [home-minor-environment-id]~%")))))
   #:guile guile-3.0))

(define (minor-activation-script-entry config)
  "Return, as a monadic value, an entry for the minor-activation script
in the home environment directory."
  (mlet* %store-monad
      ((hmes -> (flatten-home-minor-environments config))
       (drvs    (mapm %store-monad
                 (lambda (hme)
                   (mlet* %store-monad
                       ((id -> (home-minor-environment-id hme))
                        (he -> (home-minor-environment-value hme))
                        (he -> (home-environment-with-provenance he))
                        (drv   (home-environment-derivation he)))
                     (return (cons id drv))))
                 hmes))
       (script  (compute-minor-activate-script drvs)))
    (return `(("minor-activate" ,script)))))

(define home-minor-activation-service-type
  (service-type
    (name 'home-minor-activation)
    (extensions
     (list (service-extension
            home-activation-service-type
            display-available-home-minor-environment-ids-gexp)
           (service-extension
            home-profile-service-type
            home-minor-activation-profile)
           (service-extension
            home-service-type
            minor-activation-script-entry)))
    (compose concatenate)
    (extend
     (lambda (config hmes)
       (home-minor-activation-configuration
         (inherit config)
         (home-minor-environments
          (append (home-minor-activation-configuration-home-minor-environments
                   config)
                  hmes)))))
    (default-value (home-minor-activation-configuration))
    (description "Run gexps to activate the specified home minor environment
and update the state of the home directory.")))
