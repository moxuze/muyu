;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (muyu packages rust-sources)
  #:export (rust-nucleo-for-television
            rust-steel-for-any)

  ;; frameworks
  #:use-module ((guix build-system cargo)
                #:select (cargo-build-system))
  #:use-module ((guix git-download)
                #:select (git-fetch
                          git-file-name
                          git-reference
                          git-version))
  #:use-module ((guix licenses)
                #:prefix license:)
  #:use-module ((guix packages)
                #:select (base32
                          hidden-package
                          origin
                          package))
  ;; packages
  #:use-module ((muyu utils cargo)
                #:select (muyu-cargo-inputs)))

(define rust-nucleo-for-television
  (let ((commit   "4a5b53c7fa7abb8d777c49dc5850033ae108683e")
        (revision "0"))
    (hidden-package
     (package
       (name "rust-nucleo")
       (version (git-version "0.5.0" revision commit))
       (source
        (origin
          (method git-fetch)
          (uri
           (git-reference
            (url "https://github.com/alexpasmantier/nucleo")
            (commit commit)))
          (file-name (git-file-name name version))
          (sha256
           (base32 "1lqk4c4v7a18cqs9ng5waahh447kf5k6mchgci37f88qxr5whjgi"))))
       (build-system cargo-build-system)
       (arguments
        (list #:skip-build? #t
              #:cargo-package-crates
              ''("nucleo-matcher"
                 "nucleo")))
       (inputs (muyu-cargo-inputs 'rust-nucleo-for-television))
       (home-page "https://github.com/alexpasmantier/nucleo")
       (synopsis "A fast and convenient fuzzy matcher library for rust")
       (description
        "Nucleo is a highly performant fuzzy matcher written in Rust.  It aims
to fill the same use case as Fzf and Skim.")
       (license license:mpl2.0)))))

(define rust-steel-for-any
  (let ((commit   "0d51199cd85b08878da70ce126b46fb371d305fd")
        (revision "3"))
    (hidden-package
     (package
       (name "rust-steel")
       (version (git-version "0.8.2" revision commit))
       (source
        (origin
          (method git-fetch)
          (uri
           (git-reference
            (url "https://github.com/mattwparas/steel")
            (commit commit)))
          (file-name (git-file-name name version))
          (sha256
           (base32 "1shzz7kvw7iqbmgj8aii7kajp9jxn5fs549171m87alkfrzfx1bm"))
          (modules '((guix build utils)))
          (snippet
           '(substitute* "crates/steel-core/Cargo.toml"
              ((",?\\s*\"vendored-openssl\"") "")))))
       (build-system cargo-build-system)
       (arguments
        (list #:skip-build? #t
              #:cargo-package-crates
              ''("cargo-steel-lib"
                 "steel-derive"
                 "steel-gen"
                 "steel-parser"
                 "steel-rc"
                 "steel-quickscope"
                 "steel-core"
                 "steel-doc")))
       (inputs (muyu-cargo-inputs 'rust-steel-for-any))
       (home-page "https://github.com/mattwparas/steel")
       (synopsis "An embeddable and extensible scheme dialect built in Rust")
       (description
        "Steel is an embeddable scheme interpreter, with a standalone
interpreter/REPL included as well.  The language is implemented as a bytecode
virtual machine.")
       (license (list license:asl2.0 license:expat))))))
