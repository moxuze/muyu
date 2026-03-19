;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (muyu packages golang-apps)
  #:export (baidupcs-go
            go-musicfox)

  ;; frameworks
  #:use-module ((guix build-system copy)
                #:select (%copy-build-system-modules))
  #:use-module ((guix build-system go)
                #:select (%go-build-system-modules
                          go-build-system))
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
  #:use-module ((muyu utils install)
                #:select (%native-inputs-for-icons
                          install-icons-phase))
  ;; packages
  #:use-module ((gnu packages linux)
                #:select (alsa-lib))
  #:use-module ((gnu packages pkg-config)
                #:select (pkg-config))
  #:use-module ((gnu packages xiph)
                #:select (flac))
  ;; pakcages/golang
  #:use-module ((gnu packages golang-build)
                #:prefix guix:golang-build:)
  #:use-module ((gnu packages golang-web)
                #:prefix guix:golang-web:)
  #:use-module ((gnu packages golang-xyz)
                #:prefix guix:golang-xyz:)
  #:use-module ((muyu packages golang-xyz)
                #:prefix golang-xyz:))

(define %go-imported-modules/install
  (append %copy-build-system-modules
          %go-build-system-modules))

(define %go-modules/install
  '(((guix build copy-build-system) #:prefix copy:)
    (guix build go-build-system)
    (guix build union)
    (guix build utils)))

(define-syntax install
  (syntax-rules ()
    ((_ %args %install-plan)
     (install %args () %install-plan))
    ((_ %args %available-helpers %install-plan)
     `(let ((this-path
             (and (memq 'this-path (quote %available-helpers))
                  (lambda (item)
                    (let* ((arg
                            (lambda (keyword)
                              (let ((value (memq keyword %args)))
                                (and value (cadr value)))))
                           (import-path (arg #:import-path))
                           (unpack-path (arg #:unpack-path)))
                      (format #f
                       "src/~a/~a"
                       (or (if (string-null? unpack-path)
                               #f
                               unpack-path)
                           import-path)
                       item))))))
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
          (commit "d827497caf359671eb4d21fac07ec3ac09d889e0")))
       (file-name (git-file-name name version))
       (sha256
        (base32 "01mmhfbv7xnjmkkkap682n5p99psxm51n4rav658i60rsqkdyadk"))))
    (build-system go-build-system)
    (arguments
     (list
      #:imported-modules %go-imported-modules/install
      #:modules %go-modules/install
      #:install-source? #f
      #:import-path "github.com/qjfoidnh/BaiduPCS-Go"
      #:tests? #f
      #:embed-files
      #~(list "children"
              "nodes"
              "text")
      #:phases
      #~(modify-phases %standard-phases
          (replace 'install
            (lambda _
              (rename-file (string-append #$output "/bin/BaiduPCS-Go")
                           (string-append #$output "/bin/baidupcs"))))
          (add-after 'install 'install-extras
            #$(install-phase (this-path)
                `((,(this-path "README.md")
                   "share/doc/baidupcs-go/README.md")))))))
    (propagated-inputs
     (list golang-xyz:go-github-com-bitly-go-simplejson
           golang-xyz:go-github-com-dgrijalva-jwt-go
           golang-xyz:go-github-com-geertjohan-go-incremental
           golang-xyz:go-github-com-oleiade-lane
           golang-xyz:go-github-com-olekukonko-tablewriter-v0
           golang-xyz:go-github-com-qjfoidnh-baidu-login
           golang-xyz:go-github-com-qjfoidnh-baidu-tools
           golang-xyz:go-github-com-rs-dnscache
           guix:golang-build:go-github-com-golang-protobuf
           guix:golang-build:go-golang-org-x-crypto
           guix:golang-build:go-golang-org-x-net
           guix:golang-build:go-golang-org-x-sys
           guix:golang-web:go-github-com-json-iterator-go
           guix:golang-xyz:go-github-com-fatih-color
           guix:golang-xyz:go-github-com-kardianos-osext
           guix:golang-xyz:go-github-com-mattn-go-runewidth
           guix:golang-xyz:go-github-com-peterh-liner
           guix:golang-xyz:go-github-com-tidwall-gjson
           guix:golang-xyz:go-github-com-urfave-cli))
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
      #:imported-modules %go-imported-modules/install
      #:modules %go-modules/install
      #:install-source? #f
      #:import-path "github.com/go-musicfox/go-musicfox/cmd"
      #:unpack-path "github.com/go-musicfox/go-musicfox"
      #:phases
      #~(modify-phases %standard-phases
          (replace 'install
            (lambda _
              (rename-file (string-append #$output "/bin/cmd")
                           (string-append #$output "/bin/musicfox"))))
          (add-after 'install 'install-extras
            #$(install-phase (this-path)
                `((,(this-path "README.md")
                   "share/doc/go-musicfox/README.md"))))
          (add-after 'install 'install-icons
            #$(install-icons-phase
                "src/github.com/go-musicfox/go-musicfox/previews/logo.png"
                "musicfox.png"
                '(16 24 32 48 64 128 256 512 1024))))))
    (native-inputs
     (cons* pkg-config
            %native-inputs-for-icons))
    (inputs
     (list alsa-lib
           flac
           golang-xyz:go-github-com-anhoder-foxful-cli
           golang-xyz:go-github-com-anhoder-gcli-v2
           golang-xyz:go-github-com-bogem-id3v2-v2
           golang-xyz:go-github-com-fhs-gompd-v2
           golang-xyz:go-github-com-gen2brain-beeep
           golang-xyz:go-github-com-go-flac-flacpicture
           golang-xyz:go-github-com-go-musicfox-beep
           golang-xyz:go-github-com-go-musicfox-bubbletea
           golang-xyz:go-github-com-go-musicfox-goflac
           golang-xyz:go-github-com-go-musicfox-gohook
           golang-xyz:go-github-com-go-musicfox-go-mp3
           golang-xyz:go-github-com-go-musicfox-lastfm-go
           golang-xyz:go-github-com-go-musicfox-netease-music
           golang-xyz:go-github-com-go-musicfox-notificator
           golang-xyz:go-github-com-go-musicfox-tag
           golang-xyz:go-github-com-go-musicfox-unblockneteasemusic
           golang-xyz:go-github-com-gookit-ini-v2
           golang-xyz:go-github-com-go-ole-go-ole
           golang-xyz:go-github-com-juju-persistent-cookiejar
           golang-xyz:go-github-com-knadh-koanf-parsers-toml
           golang-xyz:go-github-com-knadh-koanf-providers-file
           golang-xyz:go-github-com-knadh-koanf-providers-rawbytes
           golang-xyz:go-github-com-knadh-koanf-v2
           golang-xyz:go-github-com-mdp-qrterminal-v3
           golang-xyz:go-github-com-tosone-minimp3
           guix:golang-build:go-github-com-ebitengine-purego
           guix:golang-build:go-github-com-pkg-errors
           guix:golang-build:go-golang-org-x-sync
           guix:golang-build:go-golang-org-x-sys
           guix:golang-web:go-github-com-buger-jsonparser
           guix:golang-xyz:go-github-com-adrg-xdg
           guix:golang-xyz:go-github-com-atotto-clipboard
           guix:golang-xyz:go-github-com-charmbracelet-bubbles
           guix:golang-xyz:go-github-com-charmbracelet-lipgloss
           guix:golang-xyz:go-github-com-godbus-dbus-v5
           guix:golang-xyz:go-github-com-go-viper-mapstructure-v2
           guix:golang-xyz:go-github-com-mattn-go-runewidth
           guix:golang-xyz:go-github-com-muesli-termenv
           guix:golang-xyz:go-github-com-skip2-go-qrcode
           guix:golang-xyz:go-github-com-skratchdot-open-golang
           guix:golang-xyz:go-go-etcd-io-bbolt))
    (home-page "https://github.com/go-musicfox/go-musicfox")
    (synopsis "Command-line Netease Cloud Music written in Go")
    (description
     "go-musicfox 是用 Go 写的又一款网易云音乐命令行客户端, 支持各种音质级别,
UnblockNeteaseMusic, Last.fm, MPRIS 和 macOS 交互响应 (睡眠暂停,
蓝牙耳机连接断开响应和菜单栏控制等) 等功能特性.")
    (license license:expat)))
