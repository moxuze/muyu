;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (muyu packages shellutils)
  #:export (jd
            mise
            pixi
            television)

  ;; Frameworks
  #:use-module ((guix build-system cargo)
                #:select (cargo-build-system))
  #:use-module ((guix build-system go)
                #:select (go-build-system))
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
                          package
                          package-source
                          this-package
                          this-package-native-input))
  #:use-module ((muyu utils go)
                #:select (%go-imported-modules/copy+gnu
                          %go-modules/copy+gnu
                          go-install-license-files-phase/gnu
                          go-install-phase/copy
                          go-mod-vendor
                          go-unpack-phase/gnu))
  #:use-module ((muyu utils icons)
                #:select (%icons-native-inputs
                          icons-install-phase))
  #:use-module ((muyu utils rust)
                #:select (%rust-imported-modules/copy
                          %rust-modules/copy
                          muyu-cargo-inputs
                          rust-install-phase/copy
                          rust-install/copy))
  ;; Packages
  #:use-module ((gnu packages compression)
                #:select (zstd))
  #:use-module ((gnu packages pkg-config)
                #:select (pkg-config))
  #:use-module ((gnu packages tls)
                #:select (openssl)))

(define jd
  (package
    (name "jd")
    (version "2.5.0")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/josephburnett/jd")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "0l05wchxixjcfzxxxxkznar0y49zwpbs3iyfl4ik5dx7xg0ryzjq"))))
    (build-system go-build-system)
    (arguments
     (list
      #:imported-modules %go-imported-modules/copy+gnu
      #:modules %go-modules/copy+gnu
      #:import-path "."
      #:install-source? #f
      #:phases
      #~(modify-phases %standard-phases
          (replace 'unpack
            #+(go-unpack-phase/gnu
                (this-package-native-input "vendored-go-dependencies")))
          (add-after 'install 'install-extras
            #+(go-install-phase/copy
                '(("README.md" "share/doc/jd/README.md"))))
          (add-after 'install 'install-icons
            #+(icons-install-phase
                "logo.png"
                "jd.png"
                '(16 24 32 48 64 128 256)))
          (replace 'install-license-files
            #+(go-install-license-files-phase/gnu)))))
    (native-inputs
     (cons* pkg-config
            (origin
              (method (go-mod-vendor))
              (uri (package-source this-package))
              (file-name "vendored-go-dependencies")
              (sha256
               (base32
                "18i2nr1fj01n16cj0p2bnhi7bd2qqix6ndrl8igyxm78sd0p2apf")))
            %icons-native-inputs)) ; for install-icons phase
    (home-page "https://github.com/josephburnett/jd")
    (synopsis "JSON diff and patch")
    (description
     "Jd is a commandline utility and Go library for diffing and patching JSON
and YAML values.  It supports a native jd format (similar to unified format) as
well as JSON Merge Patch (RFC 7386) and a subset of JSON Patch (RFC 6902).")
    (license license:expat)))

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

(define pixi
  (package
    (name "pixi")
    (version "0.66.0")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/prefix-dev/pixi")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "1lsjly77kv0d9r0dz20pdz9d1dl60zlkj7d2mgnj3x2swhd31nnn"))
       (modules
        '((guix build utils)
          (ice-9 regex)
          (ice-9 textual-ports)))
       (snippet
        #~(begin
            (for-each
             delete-file
             (find-files "crates/uv-trampoline/trampolines" "\\.exe$"))
            (substitute* "Cargo.toml"
              (("(.* = \\{) git = \"[^,]+\", tag = \"[^ ]+\"" all prefix)
               (string-append prefix " version = \"*\""))
              (("(.* = \\{) git = \"[^,]+\", rev = \"[^ ]+\"" all prefix)
               (string-append prefix " version = \"*\"")))
            (substitute* "Cargo.toml"
              (("(reqwest-middleware.* version = )\"\\*\"" all prefix)
               (string-append prefix "\"=0.4.2\""))
              (("(reqwest-retry.* version = )\"\\*\"" all prefix)
               (string-append prefix "\"=0.7.0\"")))
            (with-atomic-file-replacement "Cargo.toml"
              (lambda (in out)
                (regexp-substitute/global
                  out
                  "\\[patch\\.crates-io\\][^\\[]*"
                  (get-string-all in)
                  'pre 'post)))))))
    (build-system cargo-build-system)
    (arguments
     (list
      #:imported-modules %rust-imported-modules/copy
      #:modules %rust-modules/copy
      ;; As the version is updated, the number of failed tests continues to grow
      ;; https://github.com/NixOS/nixpkgs/blob/46db2e09e1d3f113a13c0d7b81e2f221c63b8ce9/pkgs/by-name/pi/pixi/package.nix#L43
      #:tests? #f
      #:install-source? #f
      #:phases
      #~(modify-phases %standard-phases
          (replace 'install
            #+(rust-install-phase/copy (release)
                `((,(release "pixi") "bin/pixi"))))
          (add-after 'install 'install-extras
            (lambda args
              (let ((pixi (in-vicinity #$output "bin/pixi")))
                (for-each
                 (lambda (item)
                   (let ((source (car item))
                         (target (format #f "~a/~a" #$output (cadr item))))
                     (mkdir-p (dirname target))
                     (with-output-to-file target
                       (lambda ()
                         (invoke pixi "completion" "--shell" source)))))
                 '(("bash"    "share/bash-completion/completions/pixi")
                   ("elvish"  "share/elvish/lib/pixi")
                   ("fish"    "share/fish/vendor_completions.d/pixi.fish")
                   ("nushell" "share/nushell/vendor/autoload/pixi")
                   ("zsh"     "share/zsh/site-functions/_pixi"))))
              #+(rust-install/copy args
                  '(("README.md" "share/doc/pixi/README.md"))))))))
    (native-inputs (list pkg-config))
    (inputs
     (cons* (list zstd "lib")
            (muyu-cargo-inputs 'pixi)))
    (home-page "https://pixi.sh")
    (synopsis "A package management and workflow tool")
    (description
     "Pixi is a cross-platform, multi-language package manager and workflow
tool built on the foundation of the conda ecosystem.  It provides developers
with an exceptional experience similar to popular package managers like Cargo
or NPM, but for any language.")
    (license license:bsd-3)))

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
      ;; Investigate selectively disabling some tests, or fixing them
      ;; https://github.com/NixOS/nixpkgs/pull/423662#issuecomment-3156362941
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
