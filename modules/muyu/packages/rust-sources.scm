;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (muyu packages rust-sources)
  #:export (rust-nucleo-0.5.0.4a5b53c
            rust-nucleo-matcher-0.3.1.4a5b53c

            %steel-values
            rust-steel-0.8.2.5587687)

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

(define rust-nucleo-0.5.0.4a5b53c
  (let ((commit "4a5b53c7fa7abb8d777c49dc5850033ae108683e")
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
              #:cargo-package-crates ''("nucleo")))
       (inputs (muyu-cargo-inputs 'rust-nucleo-0.5.0.4a5b53c))
       (home-page "https://github.com/alexpasmantier/nucleo")
       (synopsis "A fast and convenient fuzzy matcher library for rust")
       (description
        "Nucleo is a highly performant fuzzy matcher written in Rust. It aims
to fill the same use case as Fzf and Skim.")
       (license license:mpl2.0)))))

(define rust-nucleo-matcher-0.3.1.4a5b53c
  (let ((commit "4a5b53c7fa7abb8d777c49dc5850033ae108683e")
        (revision "0"))
    (hidden-package
     (package
       (name "rust-nucleo-matcher")
       (version (git-version "0.3.1" revision commit))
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
              #:cargo-package-crates ''("nucleo-matcher")))
       (inputs (muyu-cargo-inputs 'rust-nucleo-matcher-0.3.1.4a5b53c))
       (home-page "https://github.com/alexpasmantier/nucleo")
       (synopsis
        "A fast and convenient fuzzy matcher library for rust (matcher part)")
       (description
        "Nucleo (matcher part) is a highly performant fuzzy matcher written in
Rust. It aims to fill the same use case as Fzf and Skim.")
       (license license:mpl2.0)))))

(define %steel-values
  (let* ((commit
          "55876877a61ec1ed199346a9ff754ab731fef91b")
         (uri
          (git-reference
           (url "https://github.com/mattwparas/steel")
           (commit commit)))
         (version
          (git-version "0.8.2" "2" commit))
         (source
          (lambda (name)
            (origin
             (method git-fetch)
             (uri uri)
             (file-name (git-file-name name version))
             (sha256
              (base32
               "0kcixrm33jmslgmwv1j6jvy3p67rplhcg8yrnhmkk5q319n5jh89")))))
         (home-page
          "https://github.com/mattwparas/steel")
         (synopsis
          "An embeddable and extensible scheme dialect built in Rust")
         (description
          "Steel is an embeddable scheme interpreter, with a standalone
interpreter/REPL included as well. The language is implemented as a bytecode
virtual machine.")
         (license
          (list license:asl2.0 license:expat)))
    `((uri . ,uri)
      (version . ,version)
      (source . ,source)
      (home-page . ,home-page)
      (synopsis . ,synopsis)
      (description . ,description)
      (license . ,license))))

(define rust-steel-0.8.2.5587687
  (hidden-package
   (package
     (name "rust-steel")
     (version (assq-ref %steel-values 'version))
     (source ((assq-ref %steel-values 'source) name))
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
     (inputs (muyu-cargo-inputs 'steel))
     (home-page (assq-ref %steel-values 'home-page))
     (synopsis (assq-ref %steel-values 'synopsis))
     (description (assq-ref %steel-values 'description))
     (license (assq-ref %steel-values 'license)))))
