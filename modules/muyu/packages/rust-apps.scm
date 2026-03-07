;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;; SPDX-FileCopyrightText: 2025 Murilo <murilo@disroot.org>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (muyu packages rust-apps)
  #:export (helix/steel
            resvg
            rmpc
            steel
            television
            %yazi-available-optional-input-names
            %yazi-default-optional-inputs
            wrap-yazi
            yazi
            yazi/wrapped
            ycwd)

  ;; common
  #:use-module ((srfi srfi-1)
                #:select (filter-map
                          fold))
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
                          modify-inputs
                          origin
                          package
                          package-arguments
                          package-description
                          package-home-page
                          package-inputs
                          package-license
                          package-source
                          package-synopsis
                          package-version
                          package/inherit
                          prepend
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
  #:use-module ((gnu packages c)
                #:select (mimalloc))
  #:use-module ((gnu packages compression)
                #:select (7zip
                          zlib))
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
  #:use-module ((gnu packages ssh)
                #:select (libssh2))
  #:use-module ((gnu packages terminals)
                #:select (fzf))
  #:use-module ((gnu packages text-editors)
                #:select (helix)
                #:prefix guix:)
  #:use-module ((gnu packages textutils)
                #:select (oniguruma))
  #:use-module ((gnu packages tls)
                #:select (openssl))
  #:use-module ((gnu packages version-control)
                #:select (libgit2))
  #:use-module ((gnu packages video)
                #:select (ffmpeg))
  #:use-module ((gnu packages web)
                #:select (jq))
  #:use-module ((muyu packages rust-sources)
                #:select (rust-steel-for-any))
  #:use-module ((muyu utils cargo)
                #:select (muyu-cargo-inputs)))

(define helix/steel
  (let ((commit   "84ff5db776a9881182fa037fb1ab54e68e4e5f75")
        (revision "1"))
    (package/inherit guix:helix
      (name "helix-steel")
      (version (git-version "25.07.1" revision commit))
      (source
       (origin
         (method git-fetch)
         (uri
          (git-reference
            (url "https://github.com/mattwparas/helix")
            (commit commit)))
         (file-name (git-file-name name version))
         (sha256
          (base32 "0cgbd03cfjhi8rwg8ljlwkqr2x4qks89z5fphhrlyaqw3xrqm8z8"))
         (modules '((guix build utils)))
         (snippet
          '(substitute* '("Cargo.toml" "helix-term/Cargo.toml")
             (("(steel-.* = \\{) git = \"[^,]+\"," all steel-module)
              (string-append steel-module " version = \"*\","))))))
      (arguments
       (cons*
        #:features ''("steel")
        (substitute-keyword-arguments (package-arguments guix:helix)
          ((#:phases phases)
           #~(modify-phases #$phases
               (add-after 'install 'install-extras
                 (lambda _
                   (let ((cwd (canonicalize-path "."))
                         (out #$output))
                     (for-each
                      (lambda (item)
                        (let* ((src (assq-ref item 'src))
                               (src (string-append cwd src))
                               (dst (assq-ref item 'dst))
                               (dst (string-append out dst)))
                          (mkdir-p (dirname dst))
                          (copy-file src dst)
                          (when (assq-ref item 'remove-shebang?)
                                (substitute* dst
                                  (("^#![^\n]*\n") "")))))
                      '(((src . "/contrib/completion/hx.bash")
                         (dst . "/share/bash-completion/completions/hx")
                         (remove-shebang? . #t))
                        ((src . "/contrib/completion/hx.elv")
                         (dst . "/share/elvish/lib/hx"))
                        ((src . "/contrib/completion/hx.fish")
                         (dst . "/share/fish/vendor_completions.d/hx.fish")
                         (remove-shebang? . #t))
                        ((src . "/contrib/completion/hx.nu")
                         (dst . "/share/nushell/vendor/autoload/hx"))
                        ((src . "/contrib/completion/hx.zsh")
                         (dst . "/share/zsh/site-functions/_hx"))
                        ((src . "/contrib/helix.png")
                         (dst . "/share/icons/hicolor/256x256/apps/helix.png"))
                        ((src . "/contrib/Helix.desktop")
                         (dst . "/share/applications/helix.desktop")))))))
               (add-after 'install 'install-icons
                 (lambda _
                   (let* ((cwd (canonicalize-path "."))
                          (out #$output)
                          (src (string-append cwd "/logo.svg"))
                          (tmp (string-append cwd "/logo.png"))
                          (fmt "~a/share/icons/hicolor/~a/apps/~a"))
                     (let ((dst (format #f fmt out "scalable" "helix.svg")))
                       (mkdir-p (dirname dst))
                       (copy-file src dst))
                     (mkdir-p (dirname tmp))
                     (invoke "resvg"
                             src
                             "--height" "1024"
                             tmp)
                     (for-each
                      (lambda (size)
                        (let* ((size (format #f "~ax~a" size size))
                               (dst  (format #f fmt out size "helix.png")))
                          (mkdir-p (dirname dst))
                          ;; XXX: Use magick instead of convert when imagemagick >= 7.1.1
                          (invoke "convert"
                                  tmp
                                  "-resize" size
                                  "-gravity" "center"
                                  "-background" "transparent"
                                  "-extent" size
                                  dst)))
                      '(16 24 32 48 64 128 256 512 1024))))))))))
      (native-inputs
       (list imagemagick ; for install-icons phase
             resvg)) ; for install-icons phase
      (inputs
       (cons bash-minimal ; for wrap-program
             (muyu-cargo-inputs 'helix/steel))))))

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
       (list
        #:install-source? #f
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
                (let ((cwd     (canonicalize-path "."))
                      (outputs `((out     . ,#$output)
                                 (out:lib . ,#$output:lib)
                                 (out:doc . ,#$output:doc))))
                  (for-each
                   (lambda (item)
                     (let* ((out (assq-ref item 'out))
                            (out (assq-ref outputs (or out 'out)))
                            (src (assq-ref item 'src))
                            (src (string-append cwd src))
                            (dst (assq-ref item 'dst))
                            (dst (string-append out dst)))
                       (mkdir-p (dirname dst))
                       (if (assq-ref item 'recursively?)
                           (copy-recursively src dst)
                           (copy-file src dst))))
                   '(((src . "/target/release/resvg")
                      (dst . "/bin/resvg"))
                     ((src . "/target/release/usvg")
                      (dst . "/bin/usvg"))
                     ((src . "/target/release/libresvg.so")
                      (dst . "/lib/libresvg.so")
                      (out . out:lib))
                     ((src . "/crates/c-api/resvg.h")
                      (dst . "/include/resvg.h")
                      (out . out:lib))
                     ((src . "/target/doc")
                      (dst . "/share/doc/resvg")
                      (out . out:doc)
                      (recursively? . #t))))))))))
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
       (list
        #:install-source? #f
        #:rust rust-1.88
        #:phases
        #~(modify-phases %standard-phases
            (add-after 'install 'install-extras
              (lambda _
                (let ((cwd (canonicalize-path "."))
                      (out #$output))
                  (for-each
                   (lambda (item)
                     (let* ((src (assq-ref item 'src))
                            (src (string-append cwd src))
                            (dst (assq-ref item 'dst))
                            (dst (string-append out dst)))
                       (mkdir-p (dirname dst))
                       (copy-file src dst)))
                   '(((src . "/target/completions/rmpc.bash")
                      (dst . "/share/bash-completion/completions/rmpc"))
                     ((src . "/target/completions/rmpc.fish")
                      (dst . "/share/fish/vendor_completions.d/rmpc.fish"))
                     ((src . "/target/completions/_rmpc")
                      (dst . "/share/zsh/site-functions/_rmpc"))
                     ((src . "/target/man/rmpc.1")
                      (dst . "/share/man/man1/rmpc.1"))
                     ((src . "/README.md")
                      (dst . "/share/doc/rmpc"))))))))))
      (inputs (muyu-cargo-inputs 'rmpc))
      (home-page "https://mierak.github.io/rmpc")
      (synopsis "A beautiful and configurable TUI client for MPD")
      (description
       "This package provides a beautiful and configurable TUI client for MPD.")
      (license license:bsd-3))))

(define steel
  (package
    (name "steel")
    (version (package-version rust-steel-for-any))
    (source (package-source rust-steel-for-any))
    (build-system cargo-build-system)
    (arguments
     (list #:install-source? #f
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
               (add-after 'configure 'set-env
                 (lambda _
                   (setenv "LIBGIT2_NO_VENDOR" "1")
                   (setenv "OPENSSL_NO_VENDOR" "1")
                   (setenv "STEEL_HOME" (string-append #$output "/lib/steel"))))
               ;; Tests may use files in the $STEEL_HOME=/path/to/lib/steel
               (add-after 'build 'install-lib
                 (lambda _
                   (let ((lib   (string-append #$output "/lib/steel"))
                         (steel (string-append (canonicalize-path ".")
                                               "/target/release/steel")))
                     (mkdir-p lib)
                     (with-directory-excursion "cogs"
                       (invoke steel "install.scm")))))
               (replace 'install
                 (lambda* (#:key cargo-build-flags #:allow-other-keys)
                   (let ((bin (string-append #$output "/bin")))
                     (for-each
                      (lambda (item)
                        (let* ((flag (assq-ref item 'flag))
                               (dir  (assq-ref item 'dir))
                               (file (assq-ref item 'file))
                               (path (string-append dir "/" file)))
                          (when (member flag cargo-build-flags)
                                (install-file path bin))))
                      '(((flag . "--package=cargo-steel-lib")
                         (dir  . "target/release")
                         (file . "cargo-steel-lib"))
                        ((flag . "--package=steel-forge")
                         (dir  . "target/release")
                         (file . "forge"))
                        ((flag . "--package=steel-interpreter")
                         (dir  . "target/release")
                         (file . "steel"))
                        ((flag . "--package=steel-language-server")
                         (dir  . "target/release")
                         (file . "steel-language-server")))))))
               (add-after 'install 'patch-lib/bin
                 (lambda _
                   (let* ((bin     (string-append #$output "/bin"))
                          (lib     (string-append #$output "/lib/steel"))
                          (lib/bin (string-append lib "/bin"))
                          (steel   (string-append bin "/steel")))
                     (substitute* (string-append lib/bin "/repl-connect")
                       (("^#!/usr/bin/env steel")
                        (string-append "#!" steel))))))
               (add-after 'patch-lib/bin 'symlink-lib/bin->bin
                 (lambda _
                   (let* ((bin     (string-append #$output "/bin"))
                          (lib     (string-append #$output "/lib/steel"))
                          (lib/bin (string-append lib "/bin")))
                     (for-each
                      (lambda (file)
                        (symlink
                         file
                         (string-append bin "/" (basename file))))
                      (find-files lib/bin)))))
               (add-after 'install 'install-extras
                 (lambda _
                   (let ((steel (string-append #$output "/bin/steel"))
                         (share (string-append #$output "/share")))
                     (for-each
                      (lambda (item)
                        (let* ((shell  (assq-ref item 'shell))
                               (dir    (assq-ref item 'dir))
                               (file   (assq-ref item 'file))
                               (parent (string-append share "/" dir))
                               (path   (string-append parent "/" file)))
                          (mkdir-p parent)
                          (with-output-to-file (string-append parent "/" file)
                            (lambda ()
                              (invoke steel "completions" shell)))))
                      '(((shell . "bash")
                         (dir   . "bash-completion/completions")
                         (file  . "steel"))
                        ((shell . "elvish")
                         (dir   . "elvish/lib")
                         (file  . "steel.elv"))
                        ((shell . "fish")
                         (dir   . "fish/vendor_completions.d")
                         (file  . "steel.fish"))
                        ((shell . "zsh")
                         (dir   . "zsh/site-functions")
                         (file  . "_steel"))))))))))
    (native-inputs (list pkg-config))
    ;; https://github.com/NixOS/nixpkgs/blob/dd9b079222d43e1943b6ebd802f04fd959dc8e61/pkgs/by-name/st/steel/package.nix#L41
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

(define television
  (let ((commit   "3681431cd4677f5c93a9c4ad9c0a0164788bc488")
        (revision "0"))
    (package
      (name "television")
      (version (git-version "0.15.3" revision commit))
      (source
       (origin
         (method git-fetch)
         (uri
          (git-reference
           (url "https://github.com/alexpasmantier/television")
           (commit commit)))
         (file-name (git-file-name name version))
         (sha256
          (base32 "1b2dk2zvlffly1ws9j1n9n43ds70r1xsvxcp5dqkiis57ndwjgyr"))
         (modules '((guix build utils)))
         (snippet
          '(substitute* "Cargo.toml"
             ;; https://github.com/alexpasmantier/television/blob/074dc172a599d178d8a6a8fd2e97ce93eff1137b/Cargo.toml#L41
             (("nucleo = \\{[^}]+\\}") "nucleo = \"*\"")))))
      (build-system cargo-build-system)
      (arguments
       (list
        #:install-source? #f
        ;; https://github.com/NixOS/nixpkgs/blob/2fc6539b481e1d2569f25f8799236694180c0993/pkgs/by-name/te/television/package.nix#L40
        #:tests? #f
        #:rust rust-1.90
        #:phases
        #~(modify-phases %standard-phases
            (add-after 'install 'install-extras
              (lambda _
                (let ((cwd (canonicalize-path "."))
                      (out #$output))
                  (for-each
                   (lambda (item)
                     (let* ((src (assq-ref item 'src))
                            (src (string-append cwd src))
                            (dst (assq-ref item 'dst))
                            (dst (string-append out dst)))
                       (mkdir-p (dirname dst))
                       (copy-file src dst)))
                   '(((src . "/man/tv.1")
                      (dst . "/share/man/man1/tv.1"))
                     ((src . "/README.md")
                      (dst . "/share/doc/television/README.md"))))))))))
      (inputs (muyu-cargo-inputs 'television))
      (home-page "https://alexpasmantier.github.io/television")
      (synopsis "A very fast, portable and hackable fuzzy finder")
      (description
       "Television is a fast, portable fuzzy finder for the terminal. It lets
you search in real-time through any kind of data source such as files, text,
git repositories, environment variables, docker containers, and more.")
      (license license:expat))))

;; https://codeberg.org/guix/guix/pulls/2220/commits/06ffb1c95c57a61a5c9ea62058274b599ca4db4e
(define yazi
  (let ((commit   "0a83f0bd270593ed3892888c46dfbd091810caaa")
        (revision "1"))
    (package
      (name "yazi")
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
          (base32 "1saxhv9qj8nbxf7fz0pmayrypk5lj99f5q83v9mhn54rjc0nbfhw"))))
      (build-system cargo-build-system)
      (arguments
       (list
        #:install-source? #f
        #:rust rust-1.92
        #:phases
        #~(modify-phases %standard-phases
            (add-after 'configure 'set-env
              (lambda _
                ;; Generate completions
                (setenv "YAZI_GEN_COMPLETIONS" "1")
                ;; This flag is needed when not using the bundled jemalloc.
                ;; https://github.com/tikv/jemallocator/issues/19
                (setenv "CARGO_FEATURE_UNPREFIXED_MALLOC_ON_SUPPORTED_PLATFORMS"
                        "1")
                ;; Override jemalloc
                (setenv "JEMALLOC_OVERRIDE"
                        (string-append #$(this-package-input "jemalloc")
                                       "/lib/libjemalloc.so"))))
            (replace 'install
              (lambda _
                (let ((cwd (canonicalize-path "."))
                      (out #$output))
                  (for-each
                   (lambda (item)
                     (let* ((src (assq-ref item 'src))
                            (src (string-append cwd src))
                            (dst (assq-ref item 'dst))
                            (dst (string-append out dst)))
                       (mkdir-p (dirname dst))
                       (copy-file src dst)))
                   '(((src . "/target/release/yazi")
                      (dst . "/bin/yazi"))
                     ((src . "/target/release/ya")
                      (dst . "/bin/ya")))))))
            (add-after 'install 'install-extras
              (lambda _
                (let ((cwd (canonicalize-path "."))
                      (out #$output))
                  (for-each
                   (lambda (item)
                     (let* ((src (assq-ref item 'src))
                            (src (string-append cwd src))
                            (dst (assq-ref item 'dst))
                            (dst (string-append out dst)))
                       (mkdir-p (dirname dst))
                       (copy-file src dst)))
                   '(((src . "/yazi-boot/completions/yazi.bash")
                      (dst . "/share/bash-completion/completions/yazi"))
                     ((src . "/yazi-boot/completions/yazi.elv")
                      (dst . "/share/elvish/lib/yazi"))
                     ((src . "/yazi-boot/completions/yazi.fish")
                      (dst . "/share/fish/vendor_completions.d/yazi.fish"))
                     ((src . "/yazi-boot/completions/yazi.nu")
                      (dst . "/share/nushell/vendor/autoload/yazi"))
                     ((src . "/yazi-boot/completions/_yazi")
                      (dst . "/share/zsh/site-functions/_yazi"))
                     ((src . "/assets/yazi.desktop")
                      (dst . "/share/applications/yazi.desktop")))))))
            (add-after 'install 'install-icons
              (lambda _
                (let* ((cwd (canonicalize-path "."))
                       (out #$output)
                       (src (string-append cwd "/assets/logo.png"))
                       (fmt "~a/share/icons/hicolor/~a/apps/~a"))
                  (for-each
                   (lambda (size)
                     (let* ((size (format #f "~ax~a" size size))
                            (dst  (format #f fmt out size "yazi.png")))
                       (mkdir-p (dirname dst))
                       ;; XXX: Use magick instead of convert when imagemagick >= 7.1.1
                       (invoke "convert"
                               src
                               "-resize" size
                               "-gravity" "center"
                               "-background" "transparent"
                               "-extent" size
                               dst)))
                   '(16 24 32 48 64 128 256 512 1024))))))))
      (native-inputs
       (list imagemagick ; for install-icons phase
             nasm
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

(define* (wrap-yazi optional-inputs #:key (name "yazi-wrapped"))
  (package/inherit yazi
    (name name)
    (arguments
     (substitute-keyword-arguments (package-arguments yazi)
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
                                   (let ((optional-input
                                          (this-package-input name)))
                                     (if optional-input
                                         (file-append optional-input "/bin")
                                         #f)))
                                 %yazi-available-optional-input-names))))))))))
    (inputs
     (fold
      (lambda (optional-input yazi-inputs)
        (modify-inputs yazi-inputs
          (prepend optional-input)))
      (package-inputs yazi)
      (cons bash-minimal ; for wrap-program
            optional-inputs)))))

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

(define yazi/wrapped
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
