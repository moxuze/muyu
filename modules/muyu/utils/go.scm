;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;; SPDX-FileCopyrightText: 2025 Hilton Chain <hako@ultrarare.space>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (muyu utils go)
  #:export (%go-imported-modules
            %go-imported-modules/copy+gnu
            %go-modules
            %go-modules/copy+gnu
            go-install/copy
            go-install-license-files-phase/gnu
            go-install-phase/copy
            go-mod-vendor
            go-unpack-phase/gnu)

  ;; Frameworks
  #:use-module ((guix build-system copy)
                #:select (%copy-build-system-modules))
  #:use-module ((guix build-system gnu)
                #:select (%default-gnu-imported-modules))
  #:use-module ((guix build-system go)
                #:select (%go-build-system-modules))
  #:use-module ((guix gexp)
                #:select (gexp
                          gexp->derivation
                          with-imported-modules))
  #:use-module ((guix utils)
                #:select (%current-system))
  ;; Packages
  #:use-module ((gnu packages golang)
                #:select (go)))

(define %go-imported-modules
  %go-build-system-modules)

(define %go-imported-modules/copy+gnu
  (append %copy-build-system-modules
          %default-gnu-imported-modules
          %go-build-system-modules))

(define %go-modules
  '((guix build go-build-system)
    (guix build union)
    (guix build utils)))

(define %go-modules/copy+gnu
  (cons* '((guix build copy-build-system) #:prefix copy:)
         '((guix build gnu-build-system) #:prefix gnu:)
         %go-modules))

(define-syntax go-unpack-phase/gnu
  (syntax-rules ()
    ((_ %vendored-input)
     #~(lambda args
         (unsetenv "GO111MODULE")
         (apply (assoc-ref gnu:%standard-phases 'unpack) args)
         (copy-recursively (assoc-ref (cadr (memq #:inputs args))
                                      %vendored-input)
                           "vendor")))))

(define-syntax go-install/copy
  (syntax-rules ()
    ((_ %args %install-plan)
     (go-install/copy %args () %install-plan))
    ((_ %args %available-helpers %install-plan)
     #~(apply (assoc-ref copy:%standard-phases 'install)
              #:install-plan %install-plan
              %args))))

(define-syntax go-install-phase/copy
  (syntax-rules ()
    ((_ %install-plan)
     (go-install-phase/copy () %install-plan))
    ((_ %available-helpers %install-plan)
     #~(lambda args
         #+(go-install/copy args %available-helpers %install-plan)))))

(define-syntax go-install-license-files-phase/gnu
  (syntax-rules ()
    ((_)
     #~(assoc-ref gnu:%standard-phases 'install-license-files))))

(define* (go-mod-vendor #:key (go go))
  (lambda* (src hash-algo hash name #:key (system (%current-system)))
    (let ((nss-certs (module-ref (resolve-interface '(gnu packages nss))
                                 'nss-certs)))
      (gexp->derivation
       name
       (with-imported-modules %default-gnu-imported-modules
         #~(begin
             (use-modules (guix build gnu-build-system)
                          (guix build utils))
             ;; Support Unicode in file name
             (setlocale LC_ALL "C.UTF-8")
             ;; For HTTPS support
             (setenv "SSL_CERT_DIR" (in-vicinity #+nss-certs "etc/ssl/certs"))
             ((assoc-ref %standard-phases 'unpack) #:source #+src)
             (invoke (in-vicinity #+go "bin/go") "mod" "vendor")
             (copy-recursively "vendor" #$output)))
       #:system system
       #:hash-algo hash-algo
       #:hash hash
       ;; Is a directory
       #:recursive? #t
       #:env-vars '(("GOCACHE" . "/tmp/go-cache")
                    ("GOPATH" . "/tmp/go"))
       ;; Honor the user's proxy and locale settings
       #:leaked-env-vars '("GOPROXY"
                           "http_proxy" "https_proxy"
                           "LC_ALL" "LC_MESSAGES" "LANG"
                           "COLUMNS")
       #:local-build? #t))))
