;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;; SPDX-FileCopyrightText: 2025 Murilo <murilo@disroot.org>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (muyu packages rust-apps)
  #:export (resvg
            rmpc
            steel
            television
            %yazi-available-optional-input-names
            %yazi-default-optional-inputs
            wrap-yazi
            yazi
            yazi-minimal
            ycwd)

  ;; common
  #:use-module ((srfi srfi-1)
                #:select (filter-map))
  ;; frameworks
  #:use-module ((guix build-system cargo)
                #:select (cargo-build-system))
  #:use-module ((guix gexp)
                #:select (file-append
                          gexp))
  #:use-module ((guix git-download)
                #:select (git-fetch
                          git-file-name
                          git-reference
                          git-version))
  #:use-module ((guix licenses)
                #:prefix license:)
  #:use-module ((guix packages)
                #:select (base32
                          origin
                          package
                          package-arguments
                          package-inputs
                          package-name
                          package/inherit
                          this-package-input))
  #:use-module ((guix search-paths)
                #:select (search-path-specification))
  #:use-module ((guix utils)
                #:select (substitute-keyword-arguments))
  ;; packages
  #:use-module ((gnu packages assembly)
                #:select (nasm))
  #:use-module ((gnu packages bash)
                #:select (bash-minimal))
  #:use-module ((gnu packages compression)
                #:select (7zip))
  #:use-module ((gnu packages file)
                #:select (file))
  #:use-module ((gnu packages image-viewers)
                #:select (chafa))
  #:use-module ((gnu packages imagemagick)
                #:select (imagemagick))
  #:use-module ((gnu packages jemalloc)
                #:select (jemalloc))
  #:use-module ((gnu packages pdf)
                #:select (poppler))
  #:use-module ((gnu packages perl)
                #:select (perl))
  #:use-module ((gnu packages pkg-config)
                #:select (pkg-config))
  #:use-module ((gnu packages rust)
                #:select (rust-1.88
                          rust-1.90
                          rust-1.92))
  #:use-module ((gnu packages rust-apps)
                #:select (fd
                          ripgrep
                          zoxide))
  #:use-module ((gnu packages terminals)
                #:select (fzf))
  #:use-module ((gnu packages textutils)
                #:select (oniguruma))
  #:use-module ((gnu packages video)
                #:select (ffmpeg))
  #:use-module ((gnu packages web)
                #:select (jq))
  #:use-module ((muyu utils cargo)
                #:select (muyu-cargo-inputs)))

(define resvg
  (let ((commit   "3a0fdba53ccf2d346b54cc53ba7adf0ee60d0707")
        (revision "0"))
    (package
      (name "resvg")
      (version (git-version "0.47.0" revision commit))
      (source
       (origin
         (method git-fetch)
         (uri
          (git-reference
           (url "https://github.com/linebender/resvg")
           (commit commit)))
         (file-name (git-file-name name version))
         (sha256
          (base32 "0b5la42vr991zzviggksvyfp3855qp67w9l7xrkfd945wma269h4"))))
      (build-system cargo-build-system)
      (outputs '("out" "lib" "doc"))
      (arguments
       (list #:install-source? #f
             #:cargo-build-flags
             ''("--release"
                "--package=resvg"
                "--package=resvg-capi"
                "--package=usvg")
             #:phases
             #~(modify-phases %standard-phases
                 (add-after 'build 'build-documents
                   (lambda _
                     (invoke "cargo" "doc"
                             "--release"
                             "--no-deps"
                             "--package" "resvg-capi")))
                 (replace 'install
                   (lambda _
                     (let ((bin (string-append #$output "/bin"))
                           (lib (string-append #$output:lib "/lib"))
                           (inc (string-append #$output:lib "/include"))
                           (doc (string-append #$output:doc "/share/doc/resvg")))
                       (install-file "target/release/resvg" bin)
                       (install-file "target/release/usvg" bin)
                       (install-file "target/release/libresvg.so" lib)
                       (install-file "crates/c-api/resvg.h" inc)
                       (mkdir-p doc)
                       (copy-recursively "target/doc" doc)))))))
      (inputs (muyu-cargo-inputs 'resvg))
      (home-page "https://github.com/linebender/resvg")
      (synopsis "An SVG rendering library")
      (description
       "Resvg is an SVG rendering library. It can be used as a Rust library,
as a C library, and as a CLI application to render static SVG files.")
      (license (list license:asl2.0 license:expat)))))

(define rmpc
  (let ((commit   "5ed98dcec3cc18373c4e46973a3f4daffbcde339")
        (revision "0"))
    (package
      (name "rmpc")
      (version (git-version "0.11.0" revision commit))
      (source
       (origin
         (method git-fetch)
         (uri
          (git-reference
           (url "https://github.com/mierak/rmpc")
           (commit commit)))
         (file-name (git-file-name name version))
         (sha256
          (base32 "1kby3m6rhlhv3y3jl1758rj75zrhnvriwr1zajvagllnc3vqhhmm"))))
      (build-system cargo-build-system)
      (arguments
       (list #:install-source? #f
             #:rust rust-1.88
             #:phases
             #~(modify-phases %standard-phases
                 (add-after 'install 'install-extras
                   (lambda _
                     (let ((completions (string-append
                                         #$output
                                         "/share/bash-completion/completions")))
                       (mkdir-p completions)
                       (copy-file
                        "target/completions/rmpc.bash"
                        (string-append completions "/rmpc")))
                     (install-file
                      "target/completions/rmpc.fish"
                      (string-append #$output
                                     "/share/fish/vendor_completions.d"))
                     (install-file
                      "target/completions/_rmpc"
                      (string-append #$output
                                     "/share/zsh/site-functions"))
                     (install-file
                      "target/man/rmpc.1"
                      (string-append #$output
                                     "/share/man/man1"))
                     (install-file
                      "README.md"
                      (string-append #$output
                                     "/share/doc/rmpc")))))))
      (inputs (muyu-cargo-inputs 'rmpc))
      (home-page "https://mierak.github.io/rmpc")
      (synopsis "A beautiful and configurable TUI client for MPD")
      (description
       "This package provides a beautiful and configurable TUI client for MPD.")
      (license license:bsd-3))))

(define steel
  (let ((commit   "57bcc84f7102162e541dbed7965a28a729ff11ed")
        (revision "0"))
    (package
      (name "steel")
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
          (base32 "0ign2qm7qszgqdgxnahg5crvbhb8rnbi0h03lcwxvb0gphz72mj2"))))
      (build-system cargo-build-system)
      (arguments
       (list #:install-source? #f
             ;; https://github.com/NixOS/nixpkgs/blob/2fc6539b481e1d2569f25f8799236694180c0993/pkgs/by-name/st/steel/package.nix#L69
             #:tests? #f
             #:cargo-build-flags
             ''("--release"
                "--package=cargo-steel-lib"
                "--package=steel-forge"
                "--package=steel-interpreter"
                "--package=steel-language-server")
             #:phases
             #~(modify-phases %standard-phases
                 (add-after 'unpack 'patch
                   (lambda _
                     (substitute* "crates/forge/installer/download.scm"
                       (("\"cargo-steel-lib\"")
                        (string-append "\""
                                       #$output
                                       "/bin/cargo-steel-lib\"")))))
                 (add-after 'unpack 'set-env
                   (lambda _
                     (setenv
                      "STEEL_HOME"
                      (string-append #$output "/lib/steel"))))
                 ;; XXX: For low memory, this phase can be removed safely
                 (replace 'build
                   (lambda _
                     (for-each
                      (lambda (package)
                        (invoke "cargo" "build"
                                "--offline"
                                "--jobs" (number->string (parallel-job-count))
                                "--release"
                                (string-append "--package=" package)))
                      '("cargo-steel-lib"
                        "steel-forge"
                        "steel-interpreter"
                        "steel-language-server"))))
                 (replace 'install
                   (lambda _
                     (let ((bin (string-append #$output "/bin")))
                       (for-each
                        (lambda (file)
                          (install-file
                           (string-append "target/release/" file)
                           bin))
                        '("cargo-steel-lib"
                          "forge"
                          "steel"
                          "steel-language-server")))))
                 (add-after 'install 'wrap-with-steel-home
                   (lambda _
                     (for-each
                      (lambda (file)
                        (let* ((bin
                                (string-append #$output "/bin"))
                               (target
                                (string-append bin "/" file))
                               (real
                                (string-append bin "/." file "-real"))
                               (steel-home
                                (string-append #$output "/lib/steel")))
                          (rename-file target real)
                          (call-with-output-file target
                            (lambda (port)
                              (format
                               port
                               "#!~a~%~a~%exec -a \"${0##*/}\" \"~a\" \"$@\"~%"
                               (string-append #$bash-minimal "/bin/bash")
                               (string-append "export STEEL_HOME=\""
                                              "${STEEL_HOME:-" steel-home "}\"")
                               real)))
                          (chmod target #o755)))
                      '("cargo-steel-lib"
                        "forge"
                        "steel"
                        "steel-language-server"))))
                 (add-after 'install 'install-lib
                   (lambda _
                     (let* ((bin
                             (string-append #$output "/bin"))
                            (steel
                             (string-append bin "/steel"))
                            (steel-home
                             (string-append #$output "/lib/steel"))
                            (repl-connect
                             (string-append steel-home "/bin/repl-connect")))
                       (mkdir-p steel-home)
                       (with-directory-excursion "cogs"
                         (invoke steel "install.scm"))
                       (substitute* repl-connect
                         (("^#!/usr/bin/env steel$")
                          (string-append "#!" #$output "/bin/steel")))
                       (symlink
                        repl-connect
                        (string-append bin "/repl-connect")))))
                 (add-after 'install 'install-shell-completions
                   (lambda _
                     (let ((steel (string-append #$output "/bin/steel"))
                           (share (string-append #$output "/share")))
                       (for-each
                        (lambda (task)
                          (let ((shell
                                 (assq-ref task 'shell))
                                (dir
                                 (string-append share (assq-ref task 'dir)))
                                (file
                                 (assq-ref task 'file)))
                            (mkdir-p dir)
                            (with-output-to-file (string-append dir file)
                              (lambda ()
                                (invoke steel "completions" shell)))))
                        '(((shell . "bash")
                           (dir   . "/bash-completion/completions")
                           (file  . "/steel"))
                          ((shell . "elvish")
                           (dir   . "/elvish/lib")
                           (file  . "/steel.elv"))
                          ((shell . "fish")
                           (dir   . "/fish/vendor_completions.d")
                           (file  . "/steel.fish"))
                          ((shell . "zsh")
                           (dir   . "/zsh/site-functions")
                           (file  . "/_steel"))))))))))
      (native-inputs (list perl))
      (inputs (cons bash-minimal ; for wrapping with STEEL_HOME
                    (muyu-cargo-inputs 'steel)))
      (native-search-paths
       (list (search-path-specification
              (variable "STEEL_SEARCH_PATHS")
              (files '("lib/steel/cogs")))))
      (home-page "https://github.com/mattwparas/steel")
      (synopsis "An embeddable and extensible scheme dialect built in Rust")
      (description
       "Steel is an embeddable scheme interpreter, with a standalone
interpreter/REPL included as well. The language is implemented as a bytecode
virtual machine.")
      (license (list license:asl2.0 license:expat)))))

(define television
  (let ((commit   "074dc172a599d178d8a6a8fd2e97ce93eff1137b")
        (revision "0"))
    (package
      (name "television")
      (version (git-version "0.15.2" revision commit))
      (source
       (origin
         (method git-fetch)
         (uri
          (git-reference
           (url "https://github.com/alexpasmantier/television")
           (commit commit)))
         (file-name (git-file-name name version))
         (sha256
          (base32 "12jmn562sqa7cpb3in7730lrpppz7la2jghxhm8fbwi2m0z7zm4y"))
         (modules '((guix build utils)))
         (snippet
          '(substitute* "Cargo.toml"
             ;; https://github.com/alexpasmantier/television/blob/074dc172a599d178d8a6a8fd2e97ce93eff1137b/Cargo.toml#L41
             (("nucleo = \\{[^}]+\\}") "nucleo = \"*\"")))))
      (build-system cargo-build-system)
      (arguments
       (list #:install-source? #f
             ;; https://github.com/NixOS/nixpkgs/blob/2fc6539b481e1d2569f25f8799236694180c0993/pkgs/by-name/te/television/package.nix#L40
             #:tests? #f
             #:rust rust-1.90
             #:phases
             #~(modify-phases %standard-phases
                 (add-after 'install 'install-extras
                   (lambda _
                     (install-file
                      "man/tv.1"
                      (string-append #$output
                                     "/share/man/man1"))
                     (install-file
                      "README.md"
                      (string-append #$output
                                     "/share/doc/television")))))))
      (inputs (muyu-cargo-inputs 'television))
      (home-page "https://alexpasmantier.github.io/television")
      (synopsis "A very fast, portable and hackable fuzzy finder")
      (description
       "Television is a fast, portable fuzzy finder for the terminal. It lets
you search in real-time through any kind of data source such as files, text,
git repositories, environment variables, docker containers, and more.")
      (license license:expat))))

;; https://codeberg.org/guix/guix/pulls/2220/commits/06ffb1c95c57a61a5c9ea62058274b599ca4db4e
(define yazi-minimal
  (let ((commit   "884c265de1b4a05c96233fe1d4c37955ff0c032e")
        (revision "0"))
    (package
      (name "yazi-minimal")
      (version (git-version "26.1.22" revision commit))
      (source
       (origin
         (method git-fetch)
         (uri
          (git-reference
           (url "https://github.com/sxyazi/yazi")
           (commit commit)))
         (file-name (git-file-name name version))
         (sha256
          (base32 "1226xg6g9f64s9j0b20f8b2yrvynn3gcgwmgnfngqq3w2v0fcbzq"))))
      (build-system cargo-build-system)
      (arguments
       (list #:install-source? #f
             #:rust rust-1.92
             #:phases
             #~(modify-phases %standard-phases
                 (add-after 'unpack 'set-env
                   (lambda _
                     ;; Generate completions
                     (setenv
                      "YAZI_GEN_COMPLETIONS"
                      "1")
                     ;; This flag is needed when not using the bundled jemalloc.
                     ;; https://github.com/tikv/jemallocator/issues/19
                     (setenv
                      "CARGO_FEATURE_UNPREFIXED_MALLOC_ON_SUPPORTED_PLATFORMS"
                      "1")
                     ;; Override jemalloc
                     (setenv
                      "JEMALLOC_OVERRIDE"
                      (string-append #$(this-package-input "jemalloc")
                                     "/lib/libjemalloc.so"))))
                 (replace 'install
                   (lambda _
                     (let ((bin
                            (string-append #$output "/bin"))
                           (applications
                            (string-append #$output "/share/applications")))
                       (install-file "target/release/yazi" bin)
                       (install-file "target/release/ya" bin)
                       (install-file "assets/yazi.desktop" applications)))))))
      (native-inputs
       (list nasm
             pkg-config))
      (inputs
       (cons* jemalloc
              oniguruma
              (muyu-cargo-inputs 'yazi)))
      (home-page "https://yazi-rs.github.io")
      (synopsis "Blazing fast terminal file manager")
      (description
       "Yazi (duck in Chinese) is a terminal file manager written in Rust,
based on non-blocking async I/O. It aims to provide an efficient,
user-friendly, and customizable file management experience.")
      (license license:expat))))

(define* (wrap-yazi inputs #:key (name "yazi"))
  (package/inherit yazi-minimal
    (name name)
    (arguments
     (substitute-keyword-arguments (package-arguments yazi-minimal)
       ((#:phases phases)
        #~(modify-phases #$phases
            ;; XXX: Remove /libexec and this phase when imagemagick >= 7.1.1
            ;; https://codeberg.org/guix/guix/src/commit/8499852a40b7ead6bb232921a2d8a03da9d42fbf/gnu/packages/imagemagick.scm#L65
            (add-after 'install 'symlink-magick->convert
              (lambda _
                ((@ (srfi srfi-2) and-let*)
                     ((imagemagick #$(this-package-input "imagemagick"))
                      (libexec     (string-append #$output "/libexec/yazi"))
                      (link-source (string-append imagemagick "/bin/convert"))
                      (link-target (string-append libexec "/magick")))
                  (mkdir-p libexec)
                  (symlink link-source link-target))))
            (add-after 'install 'wrap-with-optional-inputs
              (lambda _
                (wrap-program (string-append #$output "/bin/yazi")
                  `("PATH" ":" prefix
                    ,(append (if #$(this-package-input "imagemagick")
                                 (list (string-append #$output "/libexec/yazi"))
                                 '())
                             '#$(filter-map
                                 (lambda (name)
                                   (let ((input (this-package-input name)))
                                     (if input
                                         (file-append input "/bin")
                                         #f)))
                                 %yazi-available-optional-input-names))))))))))
    (inputs
     (append (package-inputs yazi-minimal)
             (map
              (lambda (input)
                (list (package-name input) input))
              (cons bash-minimal ; for wrap-program
                    inputs))))))

(define %yazi-available-optional-input-names
  '("7zip"
    "chafa"
    "fd"
    "ffmpeg"
    "file"
    "fzf"
    "imagemagick"
    "jq"
    "poppler"
    "resvg"
    "ripgrep"
    "ueberzugpp"
    "wl-clipboard"
    "xclip"
    "xsel"
    "zoxide"))

(define %yazi-default-optional-inputs
  (list 7zip
        chafa
        fd
        ffmpeg
        file
        fzf
        imagemagick
        jq
        poppler
        resvg
        ripgrep
        zoxide))

(define yazi
  (wrap-yazi %yazi-default-optional-inputs))

(define ycwd
  (let ((commit   "5676dafe3700ac76e071424a47407186a08d1c77")
        (revision "0"))
    (package
      (name "ycwd")
      (version (git-version "0.1.0" revision commit))
      (source
       (origin
         (method git-fetch)
         (uri
          (git-reference
           (url "https://github.com/blinry/ycwd")
           (commit commit)))
         (file-name (git-file-name name version))
         (sha256
          (base32 "049kncf7lmhz6xmqjmzw1rp2d6xydcwzvhd59005laj7qgwm4m0w"))))
      (build-system cargo-build-system)
      (inputs (muyu-cargo-inputs 'ycwd))
      (home-page "https://github.com/blinry/ycwd")
      (synopsis "Helps replace xcwd on Wayland compositors")
      (description
       "This package provides Helps replace xcwd on Wayland compositors.")
      (license license:gpl3+))))
