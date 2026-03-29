;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;; SPDX-FileCopyrightText: 2025 Murilo <murilo@disroot.org>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (muyu packages disk)
  #:export (baidupcs-go
            %yazi-available-optional-input-names
            %yazi-optional-inputs
            wrap-yazi
            yazi
            yazi-wrapped)

  ;; Frameworks
  #:use-module ((guix build-system cargo)
                #:select (cargo-build-system))
  #:use-module ((guix build-system gnu)
                #:select (gnu-build-system))
  #:use-module ((guix build-system go)
                #:select (go-build-system))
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
                          origin
                          package
                          package-description
                          package-home-page
                          package-license
                          package-source
                          package-synopsis
                          package-version
                          this-package
                          this-package-native-input))
  #:use-module ((muyu packages image)
                #:select (resvg))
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
                          rust-install-phase/copy))
  ;; Packages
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
  #:use-module ((gnu packages pkg-config)
                #:select (pkg-config))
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
                #:select (jq)))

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
        #:imported-modules %rust-imported-modules/copy
        #:modules %rust-modules/copy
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
                        (in-vicinity (assoc-ref inputs "jemalloc")
                                     "lib/libjemalloc.so"))))
            (replace 'install
              #+(rust-install-phase/copy (release)
                  `((,(release "yazi") "bin/yazi")
                    (,(release "ya")   "bin/ya"))))
            (add-after 'install 'install-extras
              #+(rust-install-phase/copy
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
              #+(icons-install-phase
                  "assets/logo.png" "yazi.png"
                  '(16 24 32 48 64 128 256 512 1024))))))
      (native-inputs
       (cons* nasm
              pkg-config
              %icons-native-inputs)) ; for install-icons phase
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
                 (source  (in-vicinity package "bin/convert"))
                 (target  (in-vicinity #$output "libexec/yazi/magick")))
              (mkdir-p (dirname target))
              (symlink source target))
            (wrap-program (in-vicinity #$output "bin/yazi")
              #:sh (in-vicinity (assoc-ref inputs "bash-minimal") "bin/bash")
              `("PATH" ":" prefix
                ,`(,@(if (assoc-ref inputs "imagemagick")
                         (list (in-vicinity #$output "libexec/yazi"))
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

(define yazi-wrapped
  (wrap-yazi))

(define baidupcs-go
  (package
    (name "baidupcs-go")
    (version "4.0.0")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/qjfoidnh/BaiduPCS-Go")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "01mmhfbv7xnjmkkkap682n5p99psxm51n4rav658i60rsqkdyadk"))))
    (build-system go-build-system)
    (arguments
     (list
      #:imported-modules %go-imported-modules/copy+gnu
      #:modules %go-modules/copy+gnu
      #:import-path "."
      #:tests? #f
      #:install-source? #f
      #:phases
      #~(modify-phases %standard-phases
          (replace 'unpack
            #+(go-unpack-phase/gnu
                (this-package-native-input "vendored-go-dependencies")))
          (replace 'install
            (lambda _
              (rename-file (in-vicinity #$output "bin/BaiduPCS-Go")
                           (in-vicinity #$output "bin/baidupcs"))))
          (add-after 'install 'install-extras
            #+(go-install-phase/copy
                '(("README.md" "share/doc/baidupcs-go/README.md"))))
          (replace 'install-license-files
            #+(go-install-license-files-phase/gnu)))))
    (native-inputs
     (list (origin
             (method (go-mod-vendor))
             (uri (package-source this-package))
             (file-name "vendored-go-dependencies")
             (sha256
              (base32
               "00dml1v89mkcd47bxhcacnn485hzph7w9yxfyhian0g94425xrm0")))))
    (home-page "https://github.com/qjfoidnh/BaiduPCS-Go")
    (synopsis "BaiduPCS-Go 百度网盘客户端 (加强版)")
    (description "仿 Linux shell 文件处理命令的百度网盘命令行客户端.")
    (license license:asl2.0)))
