;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (muyu packages golang-apps)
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
  #:use-module (gnu packages golang-build)
  #:use-module (gnu packages golang-web)
  #:use-module (gnu packages golang-xyz)
  #:use-module (muyu packages golang-xyz))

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
                           (string-append #$output "/bin/baidupcs")))))))
    (propagated-inputs
     (list go-github-com-bitly-go-simplejson
           go-github-com-dgrijalva-jwt-go
           go-github-com-fatih-color
           go-github-com-geertjohan-go-incremental
           go-github-com-golang-protobuf
           go-github-com-json-iterator-go
           go-github-com-kardianos-osext
           go-github-com-mattn-go-runewidth
           go-github-com-oleiade-lane
           go-github-com-olekukonko-tablewriter-v0
           go-github-com-peterh-liner
           go-github-com-qjfoidnh-baidu-login
           go-github-com-qjfoidnh-baidu-tools
           go-github-com-rs-dnscache
           go-github-com-tidwall-gjson
           go-github-com-urfave-cli
           go-golang-org-x-crypto
           go-golang-org-x-net
           go-golang-org-x-sys))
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
      #:install-source? #f
      #:import-path "github.com/go-musicfox/go-musicfox/cmd"
      #:unpack-path "github.com/go-musicfox/go-musicfox"
      #:phases
      #~(modify-phases %standard-phases
          (replace 'install
            (lambda _
              (rename-file (string-append #$output "/bin/cmd")
                           (string-append #$output "/bin/musicfox"))))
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
           go-github-com-adrg-xdg
           go-github-com-anhoder-foxful-cli
           go-github-com-anhoder-gcli-v2
           go-github-com-atotto-clipboard
           go-github-com-bogem-id3v2-v2
           go-github-com-buger-jsonparser
           go-github-com-charmbracelet-bubbles
           go-github-com-charmbracelet-lipgloss
           go-github-com-ebitengine-purego
           go-github-com-fhs-gompd-v2
           go-github-com-gen2brain-beeep
           go-github-com-go-flac-flacpicture
           go-github-com-go-musicfox-beep
           go-github-com-go-musicfox-bubbletea
           go-github-com-go-musicfox-go-mp3
           go-github-com-go-musicfox-goflac
           go-github-com-go-musicfox-gohook
           go-github-com-go-musicfox-lastfm-go
           go-github-com-go-musicfox-netease-music
           go-github-com-go-musicfox-notificator
           go-github-com-go-musicfox-tag
           go-github-com-go-musicfox-unblockneteasemusic
           go-github-com-go-ole-go-ole
           go-github-com-go-viper-mapstructure-v2
           go-github-com-godbus-dbus-v5
           go-github-com-gookit-ini-v2
           go-github-com-juju-persistent-cookiejar
           go-github-com-knadh-koanf-parsers-toml
           go-github-com-knadh-koanf-providers-file
           go-github-com-knadh-koanf-providers-rawbytes
           go-github-com-knadh-koanf-v2
           go-github-com-mattn-go-runewidth
           go-github-com-mdp-qrterminal-v3
           go-github-com-muesli-termenv
           go-github-com-pkg-errors
           go-github-com-skip2-go-qrcode
           go-github-com-skratchdot-open-golang
           go-github-com-tosone-minimp3
           go-go-etcd-io-bbolt
           go-golang-org-x-sync
           go-golang-org-x-sys))
    (home-page "https://github.com/go-musicfox/go-musicfox")
    (synopsis "Command-line Netease Cloud Music written in Go")
    (description
     "go-musicfox 是用 Go 写的又一款网易云音乐命令行客户端, 支持各种音质级别,
UnblockNeteaseMusic, Last.fm, MPRIS 和 macOS 交互响应 (睡眠暂停,
蓝牙耳机连接断开响应和菜单栏控制等) 等功能特性.")
    (license license:expat)))
