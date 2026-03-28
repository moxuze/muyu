;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (muyu packages shellutils)
  #:export (mise
            television)

  ;; Frameworks
  #:use-module ((guix build-system cargo)
                #:select (cargo-build-system))
  #:use-module ((guix gexp)
                #:select (gexp))
  #:use-module ((guix git-download)
                #:select (git-fetch
                          git-file-name
                          git-reference))
  #:use-module ((guix licenses)
                #:prefix license:)
  #:use-module ((guix packages)
                #:select (base32
                          origin
                          package))
  #:use-module ((muyu utils rust)
                #:select (%rust-imported-modules/copy
                          %rust-modules/copy
                          muyu-cargo-inputs
                          rust-install-phase/copy))
  ;; Packages
  #:use-module ((gnu packages compression)
                #:select (zstd))
  #:use-module ((gnu packages pkg-config)
                #:select (pkg-config))
  #:use-module ((gnu packages tls)
                #:select (openssl)))

(define mise
  (package
    (name "mise")
    (version "2026.3.17")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/jdx/mise")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "1kk3slmm01b3vlxr07gl0hhp8zdp394z2kkhd93728733jz4lm25"))))
    (build-system cargo-build-system)
    (arguments
     (list
      #:imported-modules %rust-imported-modules/copy
      #:modules %rust-modules/copy
      ;; Some tests access the same folders, don't test in parallel to avoid race conditions
      ;; https://github.com/NixOS/nixpkgs/blob/46db2e09e1d3f113a13c0d7b81e2f221c63b8ce9/pkgs/by-name/mi/mise/package.nix#L84
      #:parallel-tests? #f
      #:cargo-test-flags
      '(list "--"
             ;; last_modified will always be different in guix
             ;; https://github.com/NixOS/nixpkgs/blob/46db2e09e1d3f113a13c0d7b81e2f221c63b8ce9/pkgs/by-name/mi/mise/package.nix#L74
             "--skip=tera::tests::test_last_modified")
      #:install-source? #f
      #:phases
      #~(modify-phases %standard-phases
          (add-after 'configure 'set-env
            (lambda _
              ;; Dynamic libraries
              (setenv "OPENSSL_NO_VENDOR" "1")))
          (replace 'install
            #+(rust-install-phase/copy (release)
                `((,(release "mise") "bin/mise")
                  ("/dev/null" "lib/mise/.disable-self-update"))))
          (add-after 'install 'install-extras
            #+(rust-install-phase/copy
                `(("completions/mise.bash"
                   "share/bash-completion/completions/mise")
                  ("completions/mise.fish"
                   "share/fish/vendor_completions.d/mise.fish")
                  ("completions/_mise"
                   "share/zsh/site-functions/_mise")
                  ("man/man1/mise.1"
                   "share/man/man1/mise.1")
                  ("README.md"
                   "share/doc/mise/README.md")
                  ("tasks.md"
                   "share/doc/mise/tasks.md")))))))
    (native-inputs (list pkg-config))
    (inputs
     (cons* openssl
            (list zstd "lib")
            (muyu-cargo-inputs 'mise)))
    (home-page "https://mise.jdx.dev")
    (synopsis "The front-end to your dev env")
    (description
     "Mise is a tool that manages installations of programming language
runtimes and other tools for local development.  For example, it can be used to
manage multiple versions of Node.js, Python, Ruby, Go, etc.  on the same
machine.")
    (license license:expat)))

(define television
  (package
    (name "television")
    (version "0.15.4")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/alexpasmantier/television")
          (commit version)))
       (file-name (git-file-name name version))
       (sha256
        (base32 "1hz4kbrvsc860kbggsj8db6cdh8m0i4dfpqbajmix50p93lp3mnj"))))
    (build-system cargo-build-system)
    (arguments
     (list
      #:imported-modules %rust-imported-modules/copy
      #:modules %rust-modules/copy
      ;; https://github.com/NixOS/nixpkgs/blob/2fc6539b481e1d2569f25f8799236694180c0993/pkgs/by-name/te/television/package.nix#L40
      #:tests? #f
      #:install-source? #f
      #:phases
      #~(modify-phases %standard-phases
          (replace 'install
            #+(rust-install-phase/copy (release)
                `((,(release "tv") "bin/tv"))))
          (add-after 'install 'install-extras
            #+(rust-install-phase/copy (target)
                `((,(target "assets/tv.1")
                   "share/man/man1/tv.1")
                  ("README.md"
                   "share/doc/television/README.md")))))))
    (inputs (muyu-cargo-inputs 'television))
    (home-page "https://alexpasmantier.github.io/television")
    (synopsis "A very fast, portable and hackable fuzzy finder")
    (description
     "Television is a fast, portable fuzzy finder for the terminal.  It lets
you search in real-time through any kind of data source such as files, text,
git repositories, environment variables, docker containers, and more.")
    (license license:expat)))
