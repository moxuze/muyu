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
            %yazi-optional-inputs
            wrap-yazi
            yazi
            yazi/wrapped
            ycwd)

  ;; frameworks
  #:use-module ((guix build-system cargo)
                #:select (%cargo-build-system-modules
                          cargo-build-system))
  #:use-module ((guix build-system copy)
                #:select (%copy-build-system-modules))
  #:use-module ((guix build-system gnu)
                #:select (gnu-build-system))
  #:use-module ((guix gexp)
                #:select (gexp))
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
                          package-description
                          package-home-page
                          package-inputs
                          package-license
                          package-source
                          package-synopsis
                          package-version
                          package/inherit
                          prepend))
  #:use-module ((guix search-paths)
                #:select (search-path-specification))
  #:use-module ((muyu utils install)
                #:select (%native-inputs-for-icons
                          install-icons-phase))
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
  #:use-module ((gnu packages pkg-config)
                #:select (pkg-config))
  #:use-module ((gnu packages rust-apps)
                #:select (fd
                          ripgrep
                          zoxide))
  #:use-module ((gnu packages ssh)
                #:select (libssh2))
  #:use-module ((gnu packages terminals)
                #:select (fzf))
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

(define %cargo-imported-modules/install
  (append %cargo-build-system-modules
          %copy-build-system-modules))

(define %cargo-modules/install
  '((guix build cargo-build-system)
    ((guix build copy-build-system) #:prefix copy:)
    (guix build utils)))

(define-syntax install
  (syntax-rules ()
    ((_ %args %install-plan)
     (install %args () %install-plan))
    ((_ %args %available-helpers %install-plan)
     `(let ((target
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

(define-syntax install-phase
  (syntax-rules ()
    ((_ %install-plan)
     (install-phase () %install-plan))
    ((_ %available-helpers %install-plan)
     `(lambda args
        ,(install args %available-helpers %install-plan)))))

(define helix/steel
  (let ((commit   "54d5e18640de547a5a36a41a4ebe096ab3637047")
        (revision "3"))
    (package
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
          (base32 "1n8x6nj2svymihi7bqasgq5cmv5qhzp616pshy3lw7ys47aa3vmg"))
         (modules '((guix build utils)))
         (snippet
          '(begin
             (substitute* '("Cargo.toml"
                            "helix-term/Cargo.toml")
               (("(steel-.* = \\{) git = \"[^,]+\"," all steel-module)
                (string-append steel-module " version = \"*\",")))
             (substitute* '("contrib/completion/hx.bash"
                            "contrib/completion/hx.fish")
               (("^#![^\n]*\n") ""))))))
      (build-system cargo-build-system)
      (arguments
       (list
        #:imported-modules %cargo-imported-modules/install
        #:modules %cargo-modules/install
        #:install-source? #f
        #:phases
        #~(modify-phases %standard-phases
            (add-after 'configure 'set-env
              (lambda _
                ;; Version
                ;; https://github.com/mattwparas/helix/blob/54d5e18640de547a5a36a41a4ebe096ab3637047/helix-loader/build.rs#L16
                (setenv "HELIX_NIX_BUILD_REV" (substring #$commit 0 8))
                ;; For cross-compilation
                (setenv "CFLAGS"
                        (string-trim (string-append (or (getenv "CFLAGS") "")
                                                    " -fPIC")))
                ;; Disable grammar build
                (setenv "HELIX_DISABLE_AUTO_GRAMMAR_BUILD" "1")))
            (replace 'install
              #$(install-phase (release)
                  `((,(release "hx") "bin/hx")
                    ("runtime"       "share/runtime"))))
            (add-after 'install 'wrap-with-runtime
              (lambda _
                (wrap-program (string-append #$output "/bin/hx")
                  `("HELIX_RUNTIME" prefix
                    (,(string-append #$output "/share/runtime"))))))
            (add-after 'install 'install-extras
              #$(install-phase
                  '(("contrib/completion/hx.bash"
                     "share/bash-completion/completions/hx")
                    ("contrib/completion/hx.elv"
                     "share/elvish/lib/hx")
                    ("contrib/completion/hx.fish"
                     "share/fish/vendor_completions.d/hx.fish")
                    ("contrib/completion/hx.nu"
                     "share/nushell/vendor/autoload/hx")
                    ("contrib/completion/hx.zsh"
                     "share/zsh/site-functions/_hx")
                    ("README.md"
                     "share/doc/helix/README.md")
                    ("STEEL.md"
                     "share/doc/helix/STEEL.md")
                    ("steel-docs.md"
                     "share/doc/helix/steel-docs.md")
                    ("contrib/helix.png"
                     "share/icons/hicolor/256x256/apps/helix.png")
                    ("logo.svg"
                     "share/icons/hicolor/scalable/apps/helix.svg")
                    ("contrib/Helix.desktop"
                     "share/applications/helix.desktop"))))
            (add-after 'install-extras 'convert-source-icon
              (lambda _
                (invoke "resvg"
                        "logo.svg"
                        "--height" "1024"
                        "logo.png")))
            (add-after 'convert-source-icon 'install-icons
              #$(install-icons-phase
                  "logo.png" "helix.png"
                  '(16 24 32 48 64 128 256 512 1024))))))
      (native-inputs
       (cons* resvg ; for convert-source-icon phase
              %native-inputs-for-icons))
      (inputs
       (cons bash-minimal ; for wrap-program
             (muyu-cargo-inputs 'helix/steel)))
      (home-page "https://helix-editor.com")
      (synopsis "Post-modern modal text editor")
      (description "A Kakoune / Neovim inspired editor, written in Rust.")
      (license (list license:mpl2.0)))))

(define resvg
  (package
    (name "resvg")
    (version "0.47.0")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/linebender/resvg")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "0b5la42vr991zzviggksvyfp3855qp67w9l7xrkfd945wma269h4"))))
    (build-system cargo-build-system)
    (outputs '("out" "lib" "doc"))
    (arguments
     (list
      #:cargo-build-flags
      ''("--release"
         "--package=resvg"
         "--package=resvg-capi"
         "--package=usvg")
      #:imported-modules %cargo-imported-modules/install
      #:modules %cargo-modules/install
      #:install-source? #f
      #:phases
      #~(modify-phases %standard-phases
          (add-after 'unpack 'fix-README.md-permission
            (lambda _
              (chmod "README.md" #o644)))
          (add-after 'build 'build-doc
            (lambda* (#:key target cargo-target #:allow-other-keys)
              (invoke "env"
                      (string-append "RUSTDOCFLAGS="
                                     (or (getenv "RUSTFLAGS") ""))
                      "cargo" "doc"
                      "--release"
                      "--no-deps"
                      "--offline"
                      "--package=resvg-capi")))
          (replace 'install
            #$(install-phase (release)
                `((,(release "resvg") "bin/resvg")
                  (,(release "usvg") "bin/usvg"))))
          (add-after 'install 'install-lib
            #$(install-phase (release)
                `((,(release "libresvg.so") "lib/libresvg.so" #:output "lib")
                  ("crates/c-api/resvg.h" "include/resvg.h" #:output "lib"))))
          (add-after 'install 'install-doc
            #$(install-phase (target)
                `((,(target "doc") "share/doc/resvg" #:output "doc")
                  ("README.md" "share/doc/resvg/README.md" #:output "doc")))))))
    (inputs (muyu-cargo-inputs 'resvg))
    (home-page "https://github.com/linebender/resvg")
    (synopsis "An SVG rendering library")
    (description
     "Resvg is an SVG rendering library.  It can be used as a Rust library, as
a C library, and as a CLI application to render static SVG files.")
    (license (list license:asl2.0 license:expat))))

(define rmpc
  (let ((commit   "ea0699c633c15bd9dc3e7e5a834341384f2b7f4c")
        (revision "1"))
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
          (base32 "0xlasxm3wrxh7agvn0rwgvrlbycdbjr6n8y59qgzkfz88023k5jc"))))
      (build-system cargo-build-system)
      (arguments
       (list
        #:imported-modules %cargo-imported-modules/install
        #:modules %cargo-modules/install
        #:install-source? #f
        #:phases
        #~(modify-phases %standard-phases
            (add-after 'configure 'set-env
              (lambda _
                ;; Version
                (setenv "VERGEN_GIT_DESCRIBE"
                        (format #f "GNU Guix (~a)" (substring #$commit 0 8)))))
            (replace 'install
              #$(install-phase (release)
                  `((,(release "rmpc") "bin/rmpc"))))
            (add-after 'install 'install-extras
              #$(install-phase
                  '(("target/completions/rmpc.bash"
                     "share/bash-completion/completions/rmpc")
                    ("target/completions/rmpc.fish"
                     "share/fish/vendor_completions.d/rmpc.fish")
                    ("target/completions/_rmpc"
                     "share/zsh/site-functions/_rmpc")
                    ("target/man/rmpc.1"
                     "share/man/man1/rmpc.1")
                    ("README.md"
                     "share/doc/rmpc/README.md")))))))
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
     (list
      #:cargo-build-flags
      ''("--release"
         "--package=cargo-steel-lib"
         "--package=steel-forge"
         "--package=steel-interpreter"
         "--package=steel-language-server")
      #:imported-modules %cargo-imported-modules/install
      #:modules %cargo-modules/install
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
              (let ((home (string-append #$output "/lib/steel")))
                (setenv "STEEL_HOME" home))))
          ;; Tests may use files in the $STEEL_HOME
          (add-after 'build 'install-home
            (lambda _
              (let ((home  (string-append #$output "/lib/steel"))
                    (steel (canonicalize-path "target/release/steel")))
                (mkdir-p home)
                (with-directory-excursion "cogs"
                  (invoke steel "install.scm")))))
          (replace 'install
            #$(install-phase (release)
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
              (let ((home  (string-append #$output "/lib/steel"))
                    (steel (string-append #$output "/bin/steel")))
                (substitute* (string-append home "/bin/repl-connect")
                  (("^#!/usr/bin/env steel")
                   (string-append "#!" steel))))))
          (add-after 'patch-home 'symlink-home/bin/*->bin/*
            (lambda _
              (let ((home (string-append #$output "/lib/steel")))
                (for-each
                 (lambda (path)
                   (symlink path
                            (format #f "~a/bin/~a" #$output (basename path))))
                 (find-files (string-append home "/bin"))))))
          (add-after 'install 'install-extras
            (lambda args
              #$(install args
                  '(("README.md" "share/doc/steel/README.md")))
              (let ((steel (string-append #$output "/bin/steel")))
                (for-each
                 (lambda (item)
                   (let ((source (car item))
                         (target (format #f "~a/~a" #$output (cadr item))))
                     (mkdir-p (dirname target))
                     (with-output-to-file target
                       (lambda ()
                         (invoke steel "completions" source)))))
                 '(("bash"   "share/bash-completion/completions/steel")
                   ("elvish" "share/elvish/lib/steel")
                   ("fish"   "share/fish/vendor_completions.d/steel.fish")
                   ("zsh"    "share/zsh/site-functions/_steel")))))))))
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
        #:imported-modules %cargo-imported-modules/install
        #:modules %cargo-modules/install
        ;; https://github.com/NixOS/nixpkgs/blob/2fc6539b481e1d2569f25f8799236694180c0993/pkgs/by-name/te/television/package.nix#L40
        #:tests? #f
        #:install-source? #f
        #:phases
        #~(modify-phases %standard-phases
            (replace 'install
              #$(install-phase (release)
                  `((,(release "tv") "bin/tv"))))
            (add-after 'install 'install-extras
              #$(install-phase (target)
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
      (license license:expat))))

;; https://codeberg.org/guix/guix/pulls/2220/commits/06ffb1c95c57a61a5c9ea62058274b599ca4db4e
(define yazi
  (let ((commit   "741f84e22b2c360366c685724d45cbec6d90b480")
        (revision "2"))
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
          (base32 "0j70lk527g5f25fv5yk5h8rdjs0v4pvzml5l2n89gp1fc99kfhak"))))
      (build-system cargo-build-system)
      (arguments
       (list
        #:imported-modules %cargo-imported-modules/install
        #:modules %cargo-modules/install
        #:install-source? #f
        #:phases
        #~(modify-phases %standard-phases
            (add-after 'configure 'set-env
              (lambda* (#:key inputs #:allow-other-keys)
                ;; Version
                ;; https://github.com/sxyazi/yazi/blob/741f84e22b2c360366c685724d45cbec6d90b480/nix/yazi-unwrapped.nix#L38
                (setenv "VERGEN_GIT_SHA" (substring #$commit 0 8))
                (setenv "VERGEN_BUILD_DATE" "2026-03-08")
                ;; For cross-compilation
                (setenv "CFLAGS"
                        (string-trim (string-append (or (getenv "CFLAGS") "")
                                                    " -fPIC")))
                ;; Generate completions
                (setenv "YAZI_GEN_COMPLETIONS" "1")
                ;; This flag is needed when not using the bundled jemalloc
                ;; https://github.com/tikv/jemallocator/issues/19
                (setenv "CARGO_FEATURE_UNPREFIXED_MALLOC_ON_SUPPORTED_PLATFORMS"
                        "1")
                ;; Override jemalloc
                (setenv "JEMALLOC_OVERRIDE"
                        (string-append (assoc-ref inputs "jemalloc")
                                       "/lib/libjemalloc.so"))))
            (replace 'install
              #$(install-phase (release)
                  `((,(release "yazi") "bin/yazi")
                    (,(release "ya")   "bin/ya"))))
            (add-after 'install 'install-extras
              #$(install-phase
                  '(("yazi-boot/completions/yazi.bash"
                     "share/bash-completion/completions/yazi")
                    ("yazi-boot/completions/yazi.elv"
                     "share/elvish/lib/yazi")
                    ("yazi-boot/completions/yazi.fish"
                     "share/fish/vendor_completions.d/yazi.fish")
                    ("yazi-boot/completions/yazi.nu"
                     "share/nushell/vendor/autoload/yazi")
                    ("yazi-boot/completions/_yazi"
                     "share/zsh/site-functions/_yazi")
                    ("README.md"
                     "share/doc/yazi/README.md")
                    ("assets/yazi.desktop"
                     "share/applications/yazi.desktop"))))
            (add-after 'install 'install-icons
              #$(install-icons-phase
                  "assets/logo.png" "yazi.png"
                  '(16 24 32 48 64 128 256 512 1024))))))
      (native-inputs
       (cons* nasm
              pkg-config
              %native-inputs-for-icons))
      (inputs
       (cons* jemalloc
              oniguruma
              (muyu-cargo-inputs 'yazi)))
      (home-page "https://yazi-rs.github.io")
      (synopsis "Blazing fast terminal file manager")
      (description
       "Yazi (duck in Chinese) is a terminal file manager written in Rust,
based on non-blocking async I/O.  It aims to provide an efficient,
user-friendly, and customizable file management experience.")
      (license license:expat))))

(define* (wrap-yazi #:key
                    (name
                     "yazi-wrapped")
                    (optional-inputs
                     %yazi-optional-inputs)
                    (available-optional-input-names
                     %yazi-available-optional-input-names)
                    (paths
                     '()))
  (package
    (name name)
    (version (package-version yazi))
    (source #f)
    (build-system gnu-build-system)
    (arguments
     (list
      #:phases
      #~(list
         (cons
          'install
          ;; XXX: Remove /libexec and this phase when imagemagick >= 7.1.1
          ;; https://codeberg.org/guix/guix/src/commit/8499852a40b7ead6bb232921a2d8a03da9d42fbf/gnu/packages/imagemagick.scm#L65
          (lambda* (#:key inputs #:allow-other-keys)
            (mkdir-p #$output)
            (copy-recursively (assoc-ref inputs "yazi") #$output)
            ((@ (srfi srfi-2) and-let*)
                ((package (assoc-ref inputs "imagemagick"))
                 (source  (string-append package "/bin/convert"))
                 (target  (string-append #$output "/libexec/yazi/magick")))
              (mkdir-p (dirname target))
              (symlink source target))
            (wrap-program (string-append #$output "/bin/yazi")
              #:sh (string-append (assoc-ref inputs "bash-minimal") "/bin/bash")
              `("PATH" ":" prefix
                ,`(,@(if (assoc-ref inputs "imagemagick")
                         (list (string-append #$output "/libexec/yazi"))
                         '())
                   ,@((@ (srfi srfi-1) concatenate)
                      ((@ (srfi srfi-1) filter-map)
                       (lambda (name)
                         ((@ (srfi srfi-2) and-let*)
                            ((input (assoc-ref inputs name))
                             (paths (or (assoc-ref '#$paths name) "bin"))
                             (paths (if (string? paths) (list paths) paths))
                             (paths (map
                                     (lambda (path)
                                       (format #f "~a/~a" input path))
                                     paths))
                             (paths (filter directory-exists? paths)))
                           paths))
                       '#$available-optional-input-names))))))))))
    (inputs
     (cons* bash-minimal ; for wrap-program
            yazi
            optional-inputs))
    (home-page (package-home-page yazi))
    (synopsis (package-synopsis yazi))
    (description (package-description yazi))
    (license (package-license yazi))))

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

(define %yazi-optional-inputs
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
  (wrap-yazi))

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
      (arguments
       (list
        #:imported-modules %cargo-imported-modules/install
        #:modules %cargo-modules/install
        #:install-source? #f
        #:phases
        #~(modify-phases %standard-phases
            (add-after 'install 'install-extras
              #$(install-phase
                  '(("README.md" "share/doc/ycwd/README.md")))))))
      (inputs (muyu-cargo-inputs 'ycwd))
      (home-page "https://github.com/blinry/ycwd")
      (synopsis "Helps replace xcwd on Wayland compositors")
      (description
       "This package provides Helps replace xcwd on Wayland compositors.")
      (license license:gpl3+))))
