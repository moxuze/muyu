;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (muyu packages scheme)
  #:export (guile-toml
            steel)

  ;; Frameworks
  #:use-module ((guix build-system cargo)
                #:select (cargo-build-system))
  #:use-module ((guix build-system gnu)
                #:select (gnu-build-system))
  #:use-module ((guix git-download)
                #:select (git-fetch
                          git-file-name
                          git-reference))
  #:use-module ((guix gexp)
                #:select (gexp))
  #:use-module ((guix licenses)
                #:prefix license:)
  #:use-module ((guix packages)
                #:select (base32
                          origin
                          modify-inputs
                          package
                          package-description
                          package-home-page
                          package-inputs
                          package-license
                          package-source
                          package-synopsis
                          package-version
                          prepend))
  #:use-module ((guix search-paths)
                #:select (search-path-specification))
  #:use-module ((muyu utils rust)
                #:select (%rust-imported-modules/copy
                          %rust-modules/copy
                          rust-install/copy
                          rust-install-phase/copy))
  ;; Packages
  #:use-module ((gnu packages autotools)
                #:select (autoconf
                          automake))
  #:use-module ((gnu packages c)
                #:select (mimalloc))
  #:use-module ((gnu packages compression)
                #:select (zlib))
  #:use-module ((gnu packages guile)
                #:select (guile-3.0))
  #:use-module ((gnu packages pkg-config)
                #:select (pkg-config))
  #:use-module ((gnu packages ssh)
                #:select (libssh2))
  #:use-module ((gnu packages tls)
                #:select (openssl))
  #:use-module ((gnu packages version-control)
                #:select (libgit2))
  #:use-module ((muyu packages rust-sources)
                #:select (rust-steel-for-any)))

(define guile-toml
  (package
    (name "guile-toml")
    (version "0.4.2")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://codeberg.org/dariqq/guile-toml")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "1i4hdqyjqgrdk1j5386z0yd6gqd28lkbn6b4h91yw8fjlfjhk5pv"))))
    (build-system gnu-build-system)
    (native-inputs
     (list autoconf
           automake
           pkg-config
           guile-3.0))
    (inputs
     (list guile-3.0))
    (home-page "https://codeberg.org/dariqq/guile-toml")
    (synopsis "TOML parser and serializer for Guile")
    (description
     "Guile-TOML provides TOML parsing and serialization for Guile.
It supports TOML 1.1.0, including array-of-tables syntax, and exposes Scheme
interfaces for converting between TOML and native Scheme data.")
    (license license:gpl3+)))

(define steel
  (package
    (name "steel")
    (version (package-version rust-steel-for-any))
    (source (package-source rust-steel-for-any))
    (build-system cargo-build-system)
    (arguments
     (list
      #:cargo-build-flags
      ''("--release"
         "--package=cargo-steel-lib"
         "--package=steel-forge"
         "--package=steel-interpreter"
         "--package=steel-language-server")
      #:imported-modules %rust-imported-modules/copy
      #:modules %rust-modules/copy
      #:install-source? #f
      #:phases
      #~(modify-phases %standard-phases
          (add-after 'unpack 'patch
            (lambda _
              (substitute* "crates/forge/installer/download.scm"
                (("\"cargo-steel-lib\"")
                 (format #f "\"~a/bin/cargo-steel-lib\"" #$output)))))
          (add-after 'configure 'set-env
            (lambda _
              ;; Dynamic libraries
              (setenv "LIBGIT2_NO_VENDOR" "1")
              (setenv "OPENSSL_NO_VENDOR" "1")
              ;; Shared steel home
              (let ((home (in-vicinity #$output "lib/steel")))
                (setenv "STEEL_HOME" home))))
          ;; Tests may use files in the $STEEL_HOME
          (add-after 'build 'install-home
            (lambda _
              (let ((home  (in-vicinity #$output "lib/steel"))
                    (steel (canonicalize-path "target/release/steel")))
                (mkdir-p home)
                (with-directory-excursion "cogs"
                  (invoke steel "install.scm")))))
          (replace 'install
            #+(rust-install-phase/copy (release)
                `((,(release "cargo-steel-lib")
                   "bin/cargo-steel-lib")
                  (,(release "forge")
                   "bin/forge")
                  (,(release "steel")
                   "bin/steel")
                  (,(release "steel-language-server")
                   "bin/steel-language-server"))))
          (add-after 'install 'patch-home
            (lambda _
              (let ((home  (in-vicinity #$output "lib/steel"))
                    (steel (in-vicinity #$output "bin/steel")))
                (substitute* (in-vicinity home "bin/repl-connect")
                  (("^#!/usr/bin/env steel")
                   (string-append "#!" steel))))))
          (add-after 'patch-home 'symlink-home/bin/*->bin/*
            (lambda _
              (let ((home (in-vicinity #$output "lib/steel")))
                (for-each (lambda (path)
                            (symlink path
                                     (format #f "~a/bin/~a"
                                             #$output (basename path))))
                          (find-files (in-vicinity home "bin"))))))
          (add-after 'install 'install-extras
            (lambda args
              (let ((steel
                     (in-vicinity #$output "bin/steel"))
                    (completions
                     '(("bash"   "share/bash-completion/completions/steel")
                       ("elvish" "share/elvish/lib/steel")
                       ("fish"   "share/fish/vendor_completions.d/steel.fish")
                       ("zsh"    "share/zsh/site-functions/_steel"))))
                (for-each (lambda (item)
                            (let ((source (car item))
                                  (target (format #f "~a/~a"
                                                  #$output (cadr item))))
                              (mkdir-p (dirname target))
                              (with-output-to-file target
                                (lambda ()
                                  (invoke steel "completions" source)))))
                          completions))
              #+(rust-install/copy args
                  '(("README.md" "share/doc/steel/README.md"))))))))
    (native-inputs (list pkg-config))
    (inputs
     (modify-inputs (package-inputs rust-steel-for-any)
       (prepend libgit2
                libssh2
                mimalloc
                openssl
                zlib)))
    (native-search-paths
     (list (search-path-specification
             (variable "STEEL_SEARCH_PATHS")
             (files '("lib/steel/cogs")))))
    (home-page (package-home-page rust-steel-for-any))
    (synopsis (package-synopsis rust-steel-for-any))
    (description (package-description rust-steel-for-any))
    (license (package-license rust-steel-for-any))))
