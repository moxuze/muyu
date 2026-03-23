;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (muyu packages go-apps)
  #:export (baidupcs-go
            go-musicfox)

  ;; frameworks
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
  ;; packages
  #:use-module ((gnu packages linux)
                #:select (alsa-lib))
  #:use-module ((gnu packages pkg-config)
                #:select (pkg-config))
  #:use-module ((gnu packages xiph)
                #:select (flac)))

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
     (list pkg-config
           (origin
             (method (go-mod-vendor))
             (uri (package-source this-package))
             (file-name "vendored-go-dependencies")
             (sha256
              (base32
               "1bpm00gagrkl3xvxgg3wnkkr0ncp8z65d8gvy7nirvkckdc1sirh")))))
    (inputs
     (cons* alsa-lib
            flac
            %icons-native-inputs)) ; for install-icons phase
    (home-page "https://github.com/go-musicfox/go-musicfox")
    (synopsis "Command-line Netease Cloud Music written in Go")
    (description
     "go-musicfox 是用 Go 写的又一款网易云音乐命令行客户端, 支持各种音质级别,
UnblockNeteaseMusic, Last.fm, MPRIS 和 macOS 交互响应 (睡眠暂停,
蓝牙耳机连接断开响应和菜单栏控制等) 等功能特性.")
    (license license:expat)))
