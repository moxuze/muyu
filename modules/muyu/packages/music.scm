;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (muyu packages music)
  #:export (go-musicfox
            rmpc)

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
                          git-reference
                          git-version))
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
                          rust-install-phase/copy))
  ;; Packages
  #:use-module ((gnu packages linux)
                #:select (alsa-lib))
  #:use-module ((gnu packages pkg-config)
                #:select (pkg-config))
  #:use-module ((gnu packages xiph)
                #:select (flac)))

(define go-musicfox
  (package
    (name "go-musicfox")
    (version "4.8.0")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/go-musicfox/go-musicfox")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "1nxdyhd0c07fcscr9k11fhvaymnd76k2zq4j6f677f06471i7r7l"))))
    (build-system go-build-system)
    (arguments
     (list
      #:imported-modules %go-imported-modules/copy+gnu
      #:modules %go-modules/copy+gnu
      #:import-path "./cmd"
      #:tests? #f
      #:install-source? #f
      #:phases
      #~(modify-phases %standard-phases
          (replace 'unpack
            #+(go-unpack-phase/gnu
                (this-package-native-input "vendored-go-dependencies")))
          (replace 'install
            (lambda _
              (rename-file (in-vicinity #$output "bin/cmd")
                           (in-vicinity #$output "bin/musicfox"))))
          (add-after 'install 'install-extras
            #+(go-install-phase/copy
                '(("README.md" "share/doc/go-musicfox/README.md"))))
          (add-after 'install 'install-icons
            #+(icons-install-phase
                "previews/logo.png"
                "musicfox.png"
                '(16 24 32 48 64 128 256 512 1024)))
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
                "1bpm00gagrkl3xvxgg3wnkkr0ncp8z65d8gvy7nirvkckdc1sirh")))
            %icons-native-inputs)) ; for install-icons phase
    (inputs
     (list alsa-lib
           flac))
    (home-page "https://github.com/go-musicfox/go-musicfox")
    (synopsis "Command-line Netease Cloud Music written in Go")
    (description
     "go-musicfox 是用 Go 写的又一款网易云音乐命令行客户端, 支持各种音质级别,
UnblockNeteaseMusic, Last.fm, MPRIS 和 macOS 交互响应 (睡眠暂停,
蓝牙耳机连接断开响应和菜单栏控制等) 等功能特性.")
    (license license:expat)))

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
        #:imported-modules %rust-imported-modules/copy
        #:modules %rust-modules/copy
        #:install-source? #f
        #:phases
        #~(modify-phases %standard-phases
            (add-after 'configure 'set-env
              (lambda _
                ;; Version
                (setenv "VERGEN_GIT_DESCRIBE"
                        (format #f "GNU Guix (~a)" (substring #$commit 0 8)))))
            (replace 'install
              #+(rust-install-phase/copy (release)
                  `((,(release "rmpc") "bin/rmpc"))))
            (add-after 'install 'install-extras
              #+(rust-install-phase/copy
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
