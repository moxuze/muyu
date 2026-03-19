;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (muyu packages go-libs)
  #:export (lookup-go-inputs)

  ;; frameworks
  #:use-module ((guix build-system go)
                #:select (go-build-system
                          go-version->git-ref))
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
                          package/inherit))
  #:use-module ((guix search-paths)
                #:select (search-path-specification))
  ;; packages
  #:use-module ((gnu packages aidc)
                #:select (qrencode))
  #:use-module ((gnu packages linux)
                #:select (alsa-lib))
  #:use-module ((gnu packages pkg-config)
                #:select (pkg-config))
  #:use-module ((gnu packages xdisorg)
                #:select (libxkbcommon))
  #:use-module ((gnu packages xiph)
                #:select (flac))
  #:use-module ((gnu packages xorg)
                #:select (libx11
                          libxtst))
  ;; packages/golang
  #:use-module ((gnu packages databases)
                #:prefix guix:databases:)
  #:use-module ((gnu packages golang-build)
                #:prefix guix:golang-build:)
  #:use-module ((gnu packages golang-check)
                #:prefix guix:golang-check:)
  #:use-module ((gnu packages golang-web)
                #:prefix guix:golang-web:)
  #:use-module ((gnu packages golang-xyz)
                #:prefix guix:golang-xyz:)
  #:use-module ((gnu packages prometheus)
                #:prefix guix:prometheus:))

;;;
;;; Go libraries
;;;

(define (skip-tests . tests)
  `(list "-skip" ,(string-join tests "|")))

(define go-git-sr-ht--jackmordaunt-go-toast
  (package
    (name "go-git-sr-ht--jackmordaunt-go-toast")
    (version "1.1.2")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://git.sr.ht/~jackmordaunt/go-toast")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "12ag1b2zp6ka3md7zmhni5mkca8h8jsynkr42bi3ayrnmnbnxnf4"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "git.sr.ht/~jackmordaunt/go-toast"
      #:skip-build? #t
      #:tests? #f))
    (propagated-inputs
     (list go-github-com-go-ole-go-ole
           guix:golang-build:go-golang-org-x-sys))
    (home-page "https://git.sr.ht/~jackmordaunt/go-toast")
    (synopsis "go-toast")
    (description
     "Package toast wraps the lower-level wintoast api and provides an easy way
to send and respond to toast notifications on Windows.")
    (license (list license:expat license:unlicense))))

(define go-github-com-akavel-rsrc
  (package
    (name "go-github-com-akavel-rsrc")
    (version "0.10.2")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/akavel/rsrc")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "1frdxqdnk923p4245lk0wwqrxsdy8aj2qxl3m0zfgnh02vfz3hs2"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/akavel/rsrc"
      #:skip-build? #t
      #:tests? #f))
    (home-page "https://github.com/akavel/rsrc")
    (synopsis "rsrc")
    (description "Tool for embedding binary resources in Go programs.")
    (license license:expat)))

(define go-github-com-anhoder-foxful-cli
  (package
    (name "go-github-com-anhoder-foxful-cli")
    (version "0.5.0")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/anhoder/foxful-cli")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "18hk4pw29cp4w9x4iw84ax7cx7vzj2hsycbx3ayi098r8ms2dvss"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/anhoder/foxful-cli"
      #:skip-build? #t
      #:tests? #f))
    (propagated-inputs
     (list go-github-com-fogleman-ease
           go-github-com-go-musicfox-bubbletea
           go-github-com-go-musicfox-gohook
           guix:golang-xyz:go-github-com-charmbracelet-bubbles
           guix:golang-xyz:go-github-com-charmbracelet-lipgloss
           guix:golang-xyz:go-github-com-lucasb-eyer-go-colorful
           guix:golang-xyz:go-github-com-mattn-go-runewidth
           guix:golang-xyz:go-github-com-muesli-termenv
           guix:golang-xyz:go-github-com-sahilm-fuzzy))
    (home-page "https://github.com/anhoder/foxful-cli")
    (synopsis "foxful-cli")
    (description "The foxful-cli is a TUI component library.")
    (license #f)))

(define go-github-com-anhoder-gcli-v2
  (package
    (name "go-github-com-anhoder-gcli-v2")
    (version "2.3.5")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/anhoder/gcli")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "18rf3pkfgalq085yhrqa07mlk25p74rp75dsqi4q3p35lbphvgr3"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/gookit/gcli/v2"
      #:skip-build? #t
      #:tests? #f))
    (propagated-inputs
     (list go-github-com-gookit-goutil
           guix:golang-build:go-golang-org-x-crypto
           guix:golang-check:go-github-com-stretchr-testify
           guix:golang-xyz:go-github-com-fsnotify-fsnotify
           guix:golang-xyz:go-github-com-gookit-color))
    (home-page "https://github.com/anhoder/gcli")
    (synopsis "gcli")
    (description
     "Package gcli is a simple to use command line application and tool
library.")
    (license license:expat)))

(define go-github-com-astaxie-beego
  (package
    (name "go-github-com-astaxie-beego")
    (version "1.12.3")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/astaxie/beego")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "00n08piz0a3bzxhsjwsigczf2sy9ab1fr4dyn7xfk9lazj79hd4c"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/astaxie/beego"
      #:skip-build? #t
      #:tests? #f))
    (propagated-inputs
     (list go-github-com-beego-goyaml2
           go-github-com-beego-x2j
           go-github-com-casbin-casbin
           go-github-com-cloudflare-golz4
           go-github-com-couchbase-go-couchbase
           go-github-com-elastic-go-elasticsearch-v6
           go-github-com-golang-crypto
           go-github-com-ledisdb-ledisdb
           go-github-com-shiena-ansicolor
           go-github-com-ssdb-gossdb
           guix:golang-build:go-github-com-pkg-errors
           guix:golang-check:go-github-com-stretchr-testify
           guix:golang-web:go-github-com-elazarl-go-bindata-assetfs
           guix:golang-web:go-github-com-gogo-protobuf
           guix:golang-xyz:go-github-com-bradfitz-gomemcache
           guix:golang-xyz:go-github-com-go-redis-redis
           guix:golang-xyz:go-github-com-go-sql-driver-mysql
           guix:golang-xyz:go-github-com-go-yaml-yaml
           guix:golang-xyz:go-github-com-gomodule-redigo
           guix:golang-xyz:go-github-com-hashicorp-golang-lru
           guix:golang-xyz:go-github-com-lib-pq
           guix:golang-xyz:go-github-com-mattn-go-sqlite3
           guix:prometheus:go-github-com-prometheus-client-golang))
    (home-page "https://github.com/astaxie/beego")
    (synopsis "beego")
    (description
     "Package beego provide a MVC framework beego: an open-source,
high-performance, modular, full-stack web framework.")
    (license license:asl2.0)))

(define go-github-com-beego-goyaml2
  (package
    (name "go-github-com-beego-goyaml2")
    (version "0.0.0-20130207012346-5545475820dd")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/beego/goyaml2")
          (commit (go-version->git-ref version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "1z2gsw7c4a0c6hf262lkd371579lrmw1k22jjvsjjlfx1ygvg2ga"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/beego/goyaml2"
      #:skip-build? #t
      #:tests? #f))
    (propagated-inputs
     (list go-github-com-wendal-errors))
    (home-page "https://github.com/beego/goyaml2")
    (synopsis "goyaml2")
    (description "YAML for Golang.")
    (license #f)))

(define go-github-com-beego-x2j
  (package
    (name "go-github-com-beego-x2j")
    (version "0.0.0-20131220205130-a0352aadc542")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/beego/x2j")
          (commit (go-version->git-ref version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "16fbxc5mwqvm3lzlrgykgxacnmialaqs6k5fgk2blc4dslh8ah8z"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/beego/x2j"
      #:skip-build? #t
      #:tests? #f))
    (home-page "https://github.com/beego/x2j")
    (synopsis "x2j")
    (description
     "Copyright 2012-2013 Charles Banning.  All rights reserved.  Use of this
source code is governed by a BSD-style license that can be found in the LICENSE
file.")
    (license license:bsd-3)))

(define go-github-com-bitly-go-simplejson
  (package
    (name "go-github-com-bitly-go-simplejson")
    (version "0.5.1")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/bitly/go-simplejson")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "1780cir8s32dyriijsp6bz1cmd31hq3r8msw4asmzhrh415pi5ya"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/bitly/go-simplejson"
      #:skip-build? #t
      #:tests? #f))
    (home-page "https://github.com/bitly/go-simplejson")
    (synopsis "go-simplejson")
    (description "a Go package to interact with arbitrary JSON.")
    (license license:expat)))

(define go-github-com-bogem-id3v2-v2
  (package
    (name "go-github-com-bogem-id3v2-v2")
    (version "2.1.4")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/n10v/id3v2")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "1jwhw8yvyxyykf17712qric8bkfgs1kb4qpifdwiq096pm2x1gh2"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/bogem/id3v2/v2"
      #:unpack-path "github.com/bogem/id3v2"
      #:skip-build? #t
      #:tests? #f))
    (propagated-inputs
     (list guix:golang-build:go-golang-org-x-text))
    (home-page "https://github.com/bogem/id3v2")
    (synopsis "id3v2")
    (description
     "Package id3v2 is the ID3 parsing and writing library for Go.")
    (license license:expat)))

(define go-github-com-casbin-casbin
  (package
    (name "go-github-com-casbin-casbin")
    (version "1.9.1")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/apache/casbin")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "0k7ydg39idl0pxwn5dcdr2amvnjinjc6p3z3f651bqcp0vxs1pg2"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/casbin/casbin"
      #:skip-build? #t
      #:tests? #f
      #:test-flags
      (skip-tests "TestABACModel"
                  "TestFilteredPolicyEmptyFilter"
                  "TestNoError")))
    (propagated-inputs
     (list go-github-com-knetic-govaluate))
    (home-page "https://github.com/casbin/casbin")
    (synopsis "casbin")
    (description
     "@strong{News}: still worry about how to write the correct Casbin policy?
@code{Casbin online editor} is coming to help! Try it at:
@url{http://casbin.org/editor/,http://casbin.org/editor/}.")
    (license license:asl2.0)))

(define go-github-com-cloudflare-golz4
  (package
    (name "go-github-com-cloudflare-golz4")
    (version "0.0.0-20240916140612-caecf3c00c06")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/cloudflare/golz4")
          (commit (go-version->git-ref version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "15nppvbav7kj3hh9qv9qbn15pd0c9lpljs5syl004cz6mif43as3"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/cloudflare/golz4"
      #:skip-build? #t
      #:tests? #f
      #:test-flags
      (skip-tests "TestCompressionHCLevels"
                  "TestCompressionHCRatio")))
    (home-page "https://github.com/cloudflare/golz4")
    (synopsis "golz4")
    (description "Package lz4 implements compression using lz4.c and lz4hc.c.")
    (license license:bsd-3)))

(define go-github-com-cocoonlife-goflac
  (package
    (name "go-github-com-cocoonlife-goflac")
    (version "0.0.0-20170210142907-50ea06ed5a9d")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/cocoonlife/goflac")
          (commit (go-version->git-ref version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "1hwkzx5zlzz40cc0bg9xcs50i3ql9k0nch0zwywlkgz253jf54lx"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/cocoonlife/goflac"
      #:skip-build? #t
      #:tests? #f))
    (native-inputs
     (list pkg-config))
    (inputs
     (list flac))
    (propagated-inputs
     (list go-github-com-cocoonlife-testify))
    (home-page "https://github.com/cocoonlife/goflac")
    (synopsis "goflac")
    (description
     "Package libflac provides Go bindings to the @code{libFLAC} codec
library.")
    (license license:bsd-3)))

(define go-github-com-cocoonlife-testify
  (package
    (name "go-github-com-cocoonlife-testify")
    (version "0.0.0-20160218172820-792cc1faeb64")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/cocoonlife/testify")
          (commit (go-version->git-ref version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "15yfcrs69swjpda39kazcga4f8qsai2pqg6l32nqr5ajz31yr3fl"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/cocoonlife/testify"
      #:skip-build? #t
      #:tests? #f
      #:test-flags
      (skip-tests "TestEqual"
                  "TestRunSuite"
                  "TestSuiteLogging")))
    (propagated-inputs
     (list guix:golang-xyz:go-github-com-stretchr-objx))
    (home-page "https://github.com/cocoonlife/testify")
    (synopsis "testify")
    (description
     "This package provides a set of packages that provide many tools for
testifying that your code will behave as you intend.")
    (license license:expat)))

(define go-github-com-couchbase-go-couchbase
  (package
    (name "go-github-com-couchbase-go-couchbase")
    (version "0.1.1")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/couchbase/go-couchbase")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "0dpy8148a1fz47yibn8mzl29savqg4jkfvyp8vvgsi0zp7jmwj89"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/couchbase/go-couchbase"
      #:skip-build? #t
      #:tests? #f))
    (home-page "https://github.com/couchbase/go-couchbase")
    (synopsis "couchbase")
    (description "Package couchbase provides a smart client for go.")
    (license license:expat)))

(define go-github-com-daaku-go-zipexe
  (package
    (name "go-github-com-daaku-go-zipexe")
    (version "1.0.2")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/daaku/go.zipexe")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "1bwa7qg1l9ff6kjihphqimj0jkqxhqc4k4fl1d1cv7d0h87s5l54"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/daaku/go.zipexe"
      #:skip-build? #t
      #:tests? #f))
    (home-page "https://github.com/daaku/go.zipexe")
    (synopsis "go.zipexe")
    (description
     "Package zipexe attempts to open an executable binary file as a zip
file.")
    (license license:expat)))

(define go-github-com-dgrijalva-jwt-go
  (package
    (name "go-github-com-dgrijalva-jwt-go")
    (version "3.2.0+incompatible")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/dgrijalva/jwt-go")
          (commit (go-version->git-ref version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "08m27vlms74pfy5z79w67f9lk9zkx6a9jd68k3c4msxy75ry36mp"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/dgrijalva/jwt-go"
      #:skip-build? #t
      #:tests? #f))
    (home-page "https://github.com/dgrijalva/jwt-go")
    (synopsis "jwt-go")
    (description
     "Package jwt is a Go implementation of JSON Web Tokens:
@url{http://self-issued.info/docs/draft-jones-json-web-token.html,
http://self-issued.info/docs/draft-jones-json-web-token.html}.")
    (license license:expat)))

(define go-github-com-ebitengine-oto-v3
  (package
    (name "go-github-com-ebitengine-oto-v3")
    (version "3.4.0")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/ebitengine/oto")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "0mj9hdcmbbydpc5x4rfcimb0b7q10kpi2ab3anb459dnxy53i5gh"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/ebitengine/oto/v3"
      #:skip-build? #t
      #:tests? #f
      #:test-flags
      (skip-tests "TestSetBufferSize")))
    (native-inputs
     (list pkg-config))
    (inputs
     (list alsa-lib))
    (propagated-inputs
     (list guix:golang-build:go-github-com-ebitengine-purego
           guix:golang-build:go-golang-org-x-sys))
    (home-page "https://github.com/ebitengine/oto")
    (synopsis "oto")
    (description "This package provides a low-level library to play sound.")
    (license license:asl2.0)))

(define go-github-com-elastic-go-elasticsearch-v6
  (package
    (name "go-github-com-elastic-go-elasticsearch-v6")
    (version "6.8.10")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/elastic/go-elasticsearch")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "0h1r62cy1sr2wqhfqz4w41sq2c06jw7ln33926sgihmfq57akxlr"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/elastic/go-elasticsearch/v6"
      #:skip-build? #t
      #:tests? #f))
    (propagated-inputs
     (list guix:golang-build:go-golang-org-x-crypto
           guix:golang-build:go-golang-org-x-tools
           guix:golang-xyz:go-github-com-alecthomas-chroma
           guix:golang-xyz:go-github-com-dlclark-regexp2
           guix:golang-xyz:go-github-com-spf13-cobra
           guix:golang-xyz:go-github-com-spf13-pflag
           guix:golang-xyz:go-gopkg-in-yaml-v2))
    (home-page "https://github.com/elastic/go-elasticsearch")
    (synopsis "go-elasticsearch")
    (description
     "Package elasticsearch provides a Go client for Elasticsearch.")
    (license license:asl2.0)))

(define go-github-com-esiqveland-notify
  (package
    (name "go-github-com-esiqveland-notify")
    (version "0.13.3")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/esiqveland/notify")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "03d27a8rl55j6dqclg3233dj3j7v0i0p9cda06f9c4a21djamrfb"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/esiqveland/notify"
      #:skip-build? #t
      #:tests? #f))
    (propagated-inputs
     (list guix:golang-check:go-github-com-stretchr-testify
           guix:golang-xyz:go-github-com-godbus-dbus-v5))
    (home-page "https://github.com/esiqveland/notify")
    (synopsis "notify")
    (description
     "Package notify is a wrapper around godbus for dbus notification
interface.  See: @url{https://developer.gnome.org/notification-spec/,
https://developer.gnome.org/notification-spec/} and
@url{https://github.com/godbus/dbus,https://github.com/godbus/dbus}.")
    (license license:bsd-3)))

(define go-github-com-fhs-gompd-v2
  (package
    (name "go-github-com-fhs-gompd-v2")
    (version "2.3.0")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/fhs/gompd")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "0kq7mkqw32z7b55agbvazkfl16wq947gwbdk05a0kmzfy83gn5i4"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/fhs/gompd/v2/mpd"
      #:unpack-path "github.com/fhs/gompd/v2"
      #:skip-build? #t
      #:tests? #f))
    (home-page "https://github.com/fhs/gompd")
    (synopsis "gompd")
    (description
     "This is a Go package for accessing @url{https://www.musicpd.org/,
Music Player Daemon (MPD)}.")
    (license license:expat)))

(define go-github-com-fogleman-ease
  (package
    (name "go-github-com-fogleman-ease")
    (version "0.0.0-20170301025033-8da417bf1776")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/fogleman/ease")
          (commit (go-version->git-ref version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "1jdqfvj7y168kx51439b8732x3wiivbzy72lbj53j8i57px6bp65"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/fogleman/ease"
      #:skip-build? #t
      #:tests? #f))
    (home-page "https://github.com/fogleman/ease")
    (synopsis "ease")
    (description
     "All easing functions take a @code{float64} and return a @code{float64}.
The input should be between 0 and 1, inclusive.")
    (license license:expat)))

(define go-github-com-forgoer-openssl
  (package
    (name "go-github-com-forgoer-openssl")
    (version "1.20.0")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/go-think/openssl")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "0f6p6df9nvvl9j24h4zvphsb1rd3cdlz83kkp8kyb7ghr2mfjk85"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/forgoer/openssl"
      #:skip-build? #t
      #:tests? #f))
    (propagated-inputs
     (list guix:golang-check:go-github-com-stretchr-testify))
    (home-page "https://github.com/forgoer/openssl")
    (synopsis "openssl")
    (description
     "This package provides a functions wrapping of @code{OpenSSL} library for
symmetric and asymmetric encryption and decryption.")
    (license license:asl2.0)))

(define go-github-com-geertjohan-go-incremental
  (package
    (name "go-github-com-geertjohan-go-incremental")
    (version "1.0.0")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/GeertJohan/go.incremental")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "1ll6n84dk2yhkikxr5zch56qvm8q6jsz68xpdd3bph5fxkikgvfl"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/GeertJohan/go.incremental"
      #:skip-build? #t
      #:tests? #f))
    (home-page "https://github.com/GeertJohan/go.incremental")
    (synopsis "go.incremental")
    (description
     "package incremental provides concurency-safe incremental numbers.")
    (license license:bsd-2)))

(define go-github-com-geertjohan-go-rice
  (package
    (name "go-github-com-geertjohan-go-rice")
    (version "1.0.3")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/GeertJohan/go.rice")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "0jlvg8rihdijq6ay5m0yk6yn4ynv080nf4nxyw0pyrlkm2vpd6ww"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/GeertJohan/go.rice"
      #:skip-build? #t
      #:tests? #f))
    (propagated-inputs
     (list go-github-com-akavel-rsrc
           go-github-com-daaku-go-zipexe
           go-github-com-geertjohan-go-incremental
           go-github-com-nkovacs-streamquote
           guix:golang-check:go-github-com-davecgh-go-spew
           guix:golang-xyz:go-github-com-jessevdk-go-flags
           guix:golang-xyz:go-github-com-valyala-fasttemplate))
    (home-page "https://github.com/GeertJohan/go.rice")
    (synopsis "go.rice")
    (description
     "go.rice is a @url{http://golang.org,Go} package that makes working with
resources such as html,js,css,images and templates easy.  During development
@code{go.rice} will load required files directly from disk.  Upon deployment
it's easy to add all resource files to a executable using the @code{rice} tool,
without changing the source code for your package.  go.rice provides methods to
add resources to a binary in different scenarios.")
    (license license:bsd-2)))

(define go-github-com-gen2brain-beeep
  (package
    (name "go-github-com-gen2brain-beeep")
    (version "0.11.2")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/gen2brain/beeep")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "0jvfspz941r93djf83gsjqw8w9v34fa9dys1465iwbq769ayizmw"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/gen2brain/beeep"
      #:skip-build? #t
      #:tests? #f
      #:test-flags
      (skip-tests "TestAlert"
                  "TestNotify")))
    (propagated-inputs
     (list go-git-sr-ht--jackmordaunt-go-toast
           go-github-com-esiqveland-notify
           go-github-com-jackmordaunt-icns-v3
           go-github-com-sergeymakinen-go-ico
           go-github-com-tadvi-systray
           guix:golang-build:go-golang-org-x-sys
           guix:golang-xyz:go-github-com-godbus-dbus-v5))
    (home-page "https://github.com/gen2brain/beeep")
    (synopsis "beeep")
    (description
     "Package beeep provides a cross-platform library for sending desktop
notifications and beeps.")
    (license license:bsd-2)))

(define go-github-com-glendc-gopher-json
  (package
    (name "go-github-com-glendc-gopher-json")
    (version "0.0.0-20170414221815-dc4743023d0c")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/GlenDC/gopher-json")
          (commit (go-version->git-ref version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "1hvam978ls0768smwfywwfg2dy816bfifch4hdwwbsx2d59zpphs"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/glendc/gopher-json"
      #:skip-build? #t
      #:tests? #f
      #:test-flags
      (skip-tests "TestSimple")))
    (propagated-inputs
     (list go-github-com-yuin-gopher-lua))
    (home-page "https://github.com/glendc/gopher-json")
    (synopsis "gopher-json")
    (description
     "Package json is a simple JSON encoder/decoder for gopher-lua.")
    (license license:unlicense)))

(define go-github-com-go-flac-flacpicture
  (package
    (name "go-github-com-go-flac-flacpicture")
    (version "0.3.0")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/go-flac/flacpicture")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "040w5xya1fya96lp2yblkika2h2r0akx2i1m2n2d24c6dxm1vfbv"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/go-flac/flacpicture"
      #:skip-build? #t
      #:tests? #f
      #:test-flags
      (skip-tests "TestPNGPictureDecode"
                  "TestJPEGPictureDecode"
                  "TestPictureModify"
                  "TestJPEGFromExistingFLAC")))
    (propagated-inputs
     (list go-github-com-go-flac-go-flac))
    (home-page "https://github.com/go-flac/flacpicture")
    (synopsis "flacpicture")
    (description "FLAC picture metablock manipulation for
@url{https://www.github.com/go-flac/go-flac,go-flac}.")
    (license license:asl2.0)))

(define go-github-com-go-flac-go-flac
  (package
    (name "go-github-com-go-flac-go-flac")
    (version "1.0.0")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/go-flac/go-flac")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "0p9f3lzcw9s3ybvx88zlvbirpzzikpdgva2n55zrz9l0g928cr9g"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/go-flac/go-flac"
      #:skip-build? #t
      #:tests? #f
      #:test-flags
      (skip-tests "TestFLACDecode")))
    (home-page "https://github.com/go-flac/go-flac")
    (synopsis "go-flac")
    (description
     "Package flac encapsulated the operations that extract and split FLAC
metadata blocks from a FLAC stream file and assembles them back after
modifications provided by other packages.")
    (license license:asl2.0)))

(define go-github-com-go-musicfox-beep
  (package
    (name "go-github-com-go-musicfox-beep")
    (version "1.4.1")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/go-musicfox/beep")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "1pa65nnzgsnpx2z2l0r1xibpmxb3xlgxgc6rac6yxb3syicdwq2d"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/go-musicfox/beep"
      #:skip-build? #t
      #:tests? #f))
    (propagated-inputs
     (list go-github-com-ebitengine-oto-v3
           go-github-com-hajimehoshi-go-mp3
           go-github-com-jfreymuth-oggvorbis
           go-github-com-mewkiz-flac
           go-github-com-orcaman-writerseeker
           go-github-com-go-musicfox-goflac
           go-github-com-tosone-minimp3
           guix:golang-build:go-github-com-pkg-errors
           guix:golang-check:go-github-com-stretchr-testify
           guix:golang-xyz:go-github-com-gdamore-tcell-v2))
    (home-page "https://github.com/go-musicfox/beep")
    (synopsis "beep")
    (description
     "This package provides a little package that brings sound to any Go
application.  Suitable for playback and audio-processing.")
    (license license:expat)))

(define go-github-com-go-musicfox-bubbletea
  (package
    (name "go-github-com-go-musicfox-bubbletea")
    (version "0.25.0-foxful")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/go-musicfox/bubbletea")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "1zb9yp8v4y69a87jf9cv7fwr5f4hj588am0r0rl6j2a3h0ljpn4q"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/go-musicfox/bubbletea"
      #:skip-build? #t
      #:tests? #f))
    (propagated-inputs
     (list go-github-com-mattn-go-localereader
           guix:golang-build:go-golang-org-x-sync
           guix:golang-build:go-golang-org-x-sys
           guix:golang-build:go-golang-org-x-term
           guix:golang-xyz:go-github-com-erikgeiser-coninput
           guix:golang-xyz:go-github-com-mattn-go-runewidth
           guix:golang-xyz:go-github-com-muesli-ansi
           guix:golang-xyz:go-github-com-muesli-cancelreader
           guix:golang-xyz:go-github-com-muesli-reflow
           guix:golang-xyz:go-github-com-muesli-termenv))
    (home-page "https://github.com/go-musicfox/bubbletea")
    (synopsis "bubbletea")
    (description
     "Package tea provides a framework for building rich terminal user
interfaces based on the paradigms of The Elm Architecture.  It's well-suited
for simple and complex terminal applications, either inline, full-window, or
a mix of both.  It's been battle-tested in several large projects and is
production-ready.")
    (license license:expat)))

(define go-github-com-go-musicfox-gohook
  (package
    (name "go-github-com-go-musicfox-gohook")
    (version "0.41.1")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/go-musicfox/gohook")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "0yiaqcv1pdzfhi2drfni4ra1mza74xa6byhjjqjpfv870h4gwg0m"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/robotn/gohook"
      #:skip-build? #t
      #:tests? #f))
    (inputs
     (list libx11
           libxkbcommon
           libxtst))
    (propagated-inputs
     (list go-github-com-vcaesar-keycode
           go-github-com-vcaesar-tt))
    (home-page "https://github.com/go-musicfox/gohook")
    (synopsis "gohook")
    (description "gohook.")
    (license license:expat)))

(define go-github-com-go-musicfox-lastfm-go
  (package
    (name "go-github-com-go-musicfox-lastfm-go")
    (version "0.0.2")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/go-musicfox/lastfm-go")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "0cmfgnmwd8fjb870gxnssyi6qlk5cn9r19lins4imgdwp7pygzhz"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/go-musicfox/lastfm-go"
      #:skip-build? #t
      #:tests? #f))
    (home-page "https://github.com/go-musicfox/lastfm-go")
    (synopsis "lastfm-go")
    (description "Golang wrapper for the Last.fm API 2.0.")
    (license license:expat)))

(define go-github-com-go-musicfox-netease-music
  (package
    (name "go-github-com-go-musicfox-netease-music")
    (version "1.5.0")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/go-musicfox/netease-music")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "0l5a166sfzxcjd96q174ixyhv53zpnm7w71k7bqrh5jb9hc6by1f"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/go-musicfox/netease-music"
      #:skip-build? #t
      #:tests? #f))
    (propagated-inputs
     (list go-github-com-forgoer-openssl
           go-github-com-go-musicfox-requests
           go-github-com-go-musicfox-unblockneteasemusic
           guix:golang-web:go-github-com-buger-jsonparser
           guix:golang-xyz:go-github-com-skip2-go-qrcode))
    (home-page "https://github.com/go-musicfox/netease-music")
    (synopsis "netease-music")
    (description "在原项目的基础上去除 API 功能, 只保留 service, util
作为一个独立的包, 方便在其他 go 项目中调用.")
    (license license:expat)))

(define go-github-com-go-musicfox-notificator
  (package
    (name "go-github-com-go-musicfox-notificator")
    (version "0.1.2")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/go-musicfox/notificator")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "0p37r8dcjvwzkj6nijz5c9zsizk74if4xn18kazbz5dl4kan7ksw"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/go-musicfox/notificator"
      #:skip-build? #t
      #:tests? #f))
    (home-page "https://github.com/go-musicfox/notificator")
    (synopsis "notificator")
    (description "Desktop notification with Golang for: Windows with
@{growlnotify}; Mac OS X with @{terminal-notifier} (if installed) or
@{osascript} (native, 10.9 Mavericks or Up.); Linux with @{notify-send} for
Gnome and kdialog for Kde.")
    (license license:bsd-3)))

(define go-github-com-go-musicfox-requests
  (package
    (name "go-github-com-go-musicfox-requests")
    (version "0.2.3")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/go-musicfox/requests")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "12jc44q58n5q422y8cw9r8azhdpfgzk9dfd2i7gma0c8cffvp9bq"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/go-musicfox/requests"
      #:skip-build? #t
      #:tests? #f))
    (propagated-inputs
     (list guix:golang-check:go-github-com-davecgh-go-spew))
    (home-page "https://github.com/go-musicfox/requests")
    (synopsis "requests")
    (description
     "Requests is an HTTP library, it is easy to use.  Similar to Python
requests.")
    (license license:asl2.0)))

(define go-github-com-go-musicfox-tag
  (package
    (name "go-github-com-go-musicfox-tag")
    (version "1.0.2")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/go-musicfox/tag")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "0mh35fsls30ifxdcs1f1hhqgv32cg5vgf8c5gi813ghbhgxsgghl"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/go-musicfox/tag"
      #:skip-build? #t
      #:tests? #f))
    (propagated-inputs
     (list go-github-com-go-flac-flacpicture
           guix:golang-check:go-github-com-stretchr-testify
           guix:golang-xyz:go-github-com-urfave-cli))
    (home-page "https://github.com/go-musicfox/tag")
    (synopsis "tag")
    (description
     "Its pure golang library for parsing and editing tags in mp3, mp4 and flac
formats.")
    (license license:gpl3)))

(define go-github-com-go-musicfox-unblockneteasemusic
  (package
    (name "go-github-com-go-musicfox-unblockneteasemusic")
    (version "0.1.6")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/go-musicfox/UnblockNeteaseMusic")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "0p3cj8l73a1046lrc34z0kw3s8yzlr0na2g7yjhfd3vdxs5zhc1c"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/cnsilvan/UnblockNeteaseMusic"
      #:skip-build? #t
      #:tests? #f))
    (propagated-inputs
     (list guix:golang-build:go-golang-org-x-text
           guix:golang-web:go-github-com-buger-jsonparser
           guix:golang-xyz:go-github-com-mitchellh-mapstructure
           guix:golang-xyz:go-github-com-tidwall-gjson))
    (home-page "https://github.com/go-musicfox/unblockneteasemusic")
    (synopsis "unblockneteasemusic")
    (description "解锁网易云音乐客户端变灰歌曲 (Golang).")
    (license license:gpl3)))

(define go-github-com-go-ole-go-ole
  (package
    (name "go-github-com-go-ole-go-ole")
    (version "1.3.0")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/go-ole/go-ole")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "1vr62wwjp206sxah2l79l007s7n187fjzkrnwb85ivqmazfjspxl"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/go-ole/go-ole"
      #:skip-build? #t
      #:tests? #f))
    (propagated-inputs
     (list guix:golang-build:go-golang-org-x-sys))
    (home-page "https://github.com/go-ole/go-ole")
    (synopsis "go-ole")
    (description
     "Go bindings for Windows COM using shared libraries instead of cgo.")
    (license license:expat)))

(define go-github-com-golang-crypto
  (package
    (name "go-github-com-golang-crypto")
    (version "0.49.0")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/golang/crypto")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "16ckj8bqc76cqazxsbck76094ra0ndkkv5c3x6zvxc8fnhq9g5pl"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/golang/crypto"
      #:skip-build? #t
      #:tests? #f))
    (propagated-inputs
     (list guix:golang-build:go-golang-org-x-net
           guix:golang-build:go-golang-org-x-sys
           guix:golang-build:go-golang-org-x-term))
    (home-page "https://github.com/golang/crypto")
    (synopsis "crypto")
    (description
     "This repository holds supplementary Go cryptography libraries.")
    (license license:bsd-3)))

(define go-github-com-gookit-goutil
  (package
    (name "go-github-com-gookit-goutil")
    (version "0.6.18")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/gookit/goutil")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "12ji9nsc371jgf92ga7j0x3xxzl6226f0ca8g5i51if9qcjg4qzq"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/gookit/goutil"
      #:skip-build? #t
      #:tests? #f
      #:test-flags
      (skip-tests "TestCurrentShell"
                  "TestInternalIP"
                  "TestIsConsole"
                  "TestUserDir"
                  "TestWriteReadFile")))
    (propagated-inputs
     (list guix:golang-build:go-golang-org-x-sync
           guix:golang-build:go-golang-org-x-sys
           guix:golang-build:go-golang-org-x-term
           guix:golang-build:go-golang-org-x-text
           guix:golang-xyz:go-github-com-gookit-color))
    (home-page "https://github.com/gookit/goutil")
    (synopsis "goutil")
    (description
     "Package goutil 💪 Useful utils for Go: byte, int, string, array/slice,
map, struct, reflect, error, time, format, CLI, ENV, filesystem, system,
testing, debug and more.")
    (license license:expat)))

(define go-github-com-gookit-ini-v2
  (package
    (name "go-github-com-gookit-ini-v2")
    (version "2.2.2")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/gookit/ini")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "1kaq14b1p0rxaqxc0rpr4nxz2xqzqgfsfg2d5h9mq0xny455r6sh"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/gookit/ini/v2"
      #:skip-build? #t
      #:tests? #f))
    (propagated-inputs
     (list go-github-com-gookit-goutil
           guix:golang-xyz:go-github-com-gookit-color
           guix:golang-xyz:go-github-com-mitchellh-mapstructure))
    (home-page "https://github.com/gookit/ini")
    (synopsis "ini")
    (description "Package ini is a ini config file/data manage implement.")
    (license license:expat)))

(define go-github-com-hajimehoshi-go-mp3
  (package
    (name "go-github-com-hajimehoshi-go-mp3")
    (version "0.3.4")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/hajimehoshi/go-mp3")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "0w1yk8lxyz6y7b9a6bx79rs3q22fsfhi430zfirivlhjw8z79ac7"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/hajimehoshi/go-mp3"
      #:skip-build? #t
      #:tests? #f))
    (propagated-inputs
     (list go-github-com-hajimehoshi-oto-v2))
    (home-page "https://github.com/hajimehoshi/go-mp3")
    (synopsis "go-mp3")
    (description "An MP3 decoder in pure Go based on
@url{https://github.com/technosaurus/PDMP3,PDMP3}.")
    (license license:asl2.0)))

(define go-github-com-hajimehoshi-oto-v2
  (package
    (name "go-github-com-hajimehoshi-oto-v2")
    (version "2.4.3")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/ebitengine/oto")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "10s8x64w7qhadm99jvyv2747h3c4kpxg3gn9pggw8lfnrkqigb18"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/hajimehoshi/oto/v2"
      #:skip-build? #t
      #:tests? #f))
    (native-inputs
     (list pkg-config))
    (inputs
     (list alsa-lib))
    (propagated-inputs
     (list guix:golang-build:go-github-com-ebitengine-purego
           guix:golang-build:go-golang-org-x-sys))
    (home-page "https://github.com/hajimehoshi/oto")
    (synopsis "oto")
    (description "This package provides a low-level library to play sound.")
    (license license:asl2.0)))

(define go-github-com-icza-bitio
  (package
    (name "go-github-com-icza-bitio")
    (version "1.1.0")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/icza/bitio")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "1lwsn98149v36zw6fk17lc4rknq5xg82n9wixccsgqsbpmv7zm8a"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/icza/bitio"
      #:skip-build? #t
      #:tests? #f))
    (propagated-inputs
     (list go-github-com-icza-mighty))
    (home-page "https://github.com/icza/bitio")
    (synopsis "bitio")
    (description
     "Package bitio provides an optimized bit-level Reader and Writer.")
    (license license:asl2.0)))

(define go-github-com-icza-mighty
  (package
    (name "go-github-com-icza-mighty")
    (version "0.0.0-20230330133200-c4b03a294ed8")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/icza/mighty")
          (commit (go-version->git-ref version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "1ihpviyq4ifv854finbsn58ggykrd3f521r8pqy80c94l8i8zdjq"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/icza/mighty"
      #:skip-build? #t
      #:tests? #f))
    (home-page "https://github.com/icza/mighty")
    (synopsis "mighty")
    (description
     "Package mighty is a lightweight extension to Go's testing package.")
    (license license:asl2.0)))

(define go-github-com-jackmordaunt-icns-v3
  (package
    (name "go-github-com-jackmordaunt-icns-v3")
    (version "3.0.1")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/JackMordaunt/icns")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "04wnxv79b1xbca16kgz98zc929q60lwcgcc6q784lkz2a1clh2z2"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/jackmordaunt/icns/v3"
      #:skip-build? #t
      #:tests? #f))
    (propagated-inputs
     (list guix:golang-xyz:go-github-com-nfnt-resize))
    (home-page "https://github.com/jackmordaunt/icns")
    (synopsis "icns")
    (description
     "Package icns implements an encoder for Apple's `.icns` file format.
Reference: @url{https://en.wikipedia.org/wiki/Apple_Icon_Image_format,
https://en.wikipedia.org/wiki/Apple_Icon_Image_format}.")
    (license license:expat)))

(define go-github-com-jfreymuth-oggvorbis
  (package
    (name "go-github-com-jfreymuth-oggvorbis")
    (version "1.0.5")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/jfreymuth/oggvorbis")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "0p8rbrgz6l1sqb13hwds7k3ngmaknfg6ay47yi9qdpzblc4m764f"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/jfreymuth/oggvorbis"
      #:skip-build? #t
      #:tests? #f))
    (propagated-inputs
     (list go-github-com-jfreymuth-vorbis))
    (home-page "https://github.com/jfreymuth/oggvorbis")
    (synopsis "oggvorbis")
    (description "Package oggvorbis decodes audio from ogg/vorbis files.")
    (license license:expat)))

(define go-github-com-jfreymuth-vorbis
  (package
    (name "go-github-com-jfreymuth-vorbis")
    (version "1.0.2")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/jfreymuth/vorbis")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "1kkskfbfrrzmxbfiajmxv9j7kg3j1f93bl4lqbn3k93ryvybwm41"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/jfreymuth/vorbis"
      #:skip-build? #t
      #:tests? #f))
    (home-page "https://github.com/jfreymuth/vorbis")
    (synopsis "vorbis")
    (description "Package vorbis implements a vorbis decoder.")
    (license license:expat)))

(define go-github-com-jszwec-csvutil
  (package
    (name "go-github-com-jszwec-csvutil")
    (version "1.10.0")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/jszwec/csvutil")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "1yshz4szaiq1n4pph8151hk3c0hybhamw8652hwqkbfx7m8w7gkn"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/jszwec/csvutil"
      #:skip-build? #t
      #:tests? #f))
    (home-page "https://github.com/jszwec/csvutil")
    (synopsis "csvutil")
    (description
     "Package csvutil provides fast and idiomatic mapping between CSV and Go
values.")
    (license license:expat)))

(define go-github-com-juju-go4
  (package
    (name "go-github-com-juju-go4")
    (version "0.0.0-20160222163258-40d72ab9641a")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/juju/go4")
          (commit "40d72ab9641a2a8c36a9c46a51e28367115c8e59")))
       (file-name (git-file-name name version))
       (sha256
        (base32 "0sjxa2lnk244si525034fxks593fngnmdjq707g6g7x0c00q1ybg"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/juju/go4"
      #:skip-build? #t
      #:tests? #f))
    (home-page "https://github.com/juju/go4")
    (synopsis "go4")
    (description "go4.")
    (license license:asl2.0)))

(define go-github-com-juju-persistent-cookiejar
  (package
    (name "go-github-com-juju-persistent-cookiejar")
    (version "1.0.0")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/juju/persistent-cookiejar")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "059k97xilmlwqhr98f3mhw0zqswsfs1y6x9lv72lba62g66hcxpa"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/juju/persistent-cookiejar"
      #:skip-build? #t
      #:tests? #f
      #:embed-files
      #~(list "children"
              "nodes"
              "text")))
    (propagated-inputs
     (list go-github-com-juju-go4
           go-gopkg-in-errgo-v1
           go-gopkg-in-retry-v1
           guix:golang-build:go-golang-org-x-net))
    (home-page "https://github.com/juju/persistent-cookiejar")
    (synopsis "cookiejar")
    (description
     "Package cookiejar implements an in-memory
@url{https://rfc-editor.org/rfc/rfc6265.html,RFC 6265}-compliant
http.@code{CookieJar}.")
    (license license:bsd-3)))

(define go-github-com-knadh-koanf-maps
  (package
    (name "go-github-com-knadh-koanf-maps")
    (version "0.1.2")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/knadh/koanf")
          (commit (go-version->git-ref version
                                       #:subdir "maps"))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "128gahbkxggchr914m9s270zqwcsi4qxkwjpdlppl70lx1igcwbm"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/knadh/koanf/maps"
      #:unpack-path "github.com/knadh/koanf"
      #:skip-build? #t
      #:tests? #f))
    (propagated-inputs
     (list guix:golang-xyz:go-github-com-mitchellh-copystructure))
    (home-page "https://github.com/knadh/koanf")
    (synopsis "koanf-maps")
    (description
     "Package maps provides reusable functions for manipulating nested
map[string]interface{} maps are common unmarshal products from various
serializers such as json, yaml etc.")
    (license license:expat)))

(define go-github-com-knadh-koanf-parsers-toml
  (package
    (name "go-github-com-knadh-koanf-parsers-toml")
    (version "0.1.0")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/knadh/koanf")
          (commit (go-version->git-ref version
                                       #:subdir "parsers/toml"))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "1fnn55c639m56mrsqdlybkpc3kw0z760nc1rlk7ac82zs70q1pkr"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/knadh/koanf/parsers/toml"
      #:unpack-path "github.com/knadh/koanf"
      #:skip-build? #t
      #:tests? #f
      #:test-flags
      (skip-tests "TestTOML_Marshal")))
    (propagated-inputs
     (list guix:golang-check:go-github-com-stretchr-testify
           guix:golang-xyz:go-github-com-pelletier-go-toml))
    (home-page "https://github.com/knadh/koanf")
    (synopsis "koanf-parsers-toml")
    (description
     "Package toml implements a koanf.Parser that parses TOML bytes as conf
maps.")
    (license license:expat)))

(define go-github-com-knadh-koanf-providers-file
  (package
    (name "go-github-com-knadh-koanf-providers-file")
    (version "1.2.1")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/knadh/koanf")
          (commit (go-version->git-ref version
                                       #:subdir "providers/file"))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "0qqgn2n2f16aqsbxprc5n9m3hvdw1ahyn7pvndnygav08wrf5ch3"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/knadh/koanf/providers/file"
      #:unpack-path "github.com/knadh/koanf"
      #:skip-build? #t
      #:tests? #f))
    (propagated-inputs
     (list guix:golang-xyz:go-github-com-fsnotify-fsnotify))
    (home-page "https://github.com/knadh/koanf")
    (synopsis "koanf-providers-file")
    (description
     "Package file implements a koanf.Provider that reads raw bytes from files
on disk to be used with a koanf.Parser to parse into conf maps.")
    (license license:expat)))

(define go-github-com-knadh-koanf-providers-rawbytes
  (package
    (name "go-github-com-knadh-koanf-providers-rawbytes")
    (version "1.0.0")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/knadh/koanf")
          (commit (go-version->git-ref version
                                       #:subdir "providers/rawbytes"))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "0a5cd3rpby1ymzpfc2shd1c1jhkkm92pdizqqsn4gfabc61kyyb5"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/knadh/koanf/providers/rawbytes"
      #:unpack-path "github.com/knadh/koanf"
      #:skip-build? #t
      #:tests? #f))
    (home-page "https://github.com/knadh/koanf")
    (synopsis "koanf-providers-rawbytes")
    (description
     "Package rawbytes implements a koanf.Provider that takes a []byte slice
and provides it to koanf to be parsed by a koanf.Parser.")
    (license license:expat)))

(define go-github-com-knadh-koanf-v2
  (package
    (name "go-github-com-knadh-koanf-v2")
    (version "2.3.3")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/knadh/koanf")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "07xndyi1191j3f34sbys10nqhai91knjssp78qis5qp4c0v9yawg"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/knadh/koanf/v2"
      #:skip-build? #t
      #:tests? #f))
    (propagated-inputs
     (list go-github-com-knadh-koanf-maps
           guix:golang-xyz:go-github-com-go-viper-mapstructure-v2
           guix:golang-xyz:go-github-com-mitchellh-copystructure))
    (home-page "https://github.com/knadh/koanf")
    (synopsis "koanf")
    (description
     "@strong{koanf} is a library for reading configuration from different
sources in different formats in Go applications.  It is a cleaner, lighter
alternative to spf13/viper with better abstractions and extensibility and far
fewer dependencies.")
    (license license:expat)))

(define go-github-com-knetic-govaluate
  (package
    (name "go-github-com-knetic-govaluate")
    (version "3.0.0+incompatible")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/Knetic/govaluate")
          (commit (go-version->git-ref version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "1b0sy89hy5d1720i43ikqfcxr4v6p9g9c7rnbif8s6256a7c2rsq"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/Knetic/govaluate"
      #:skip-build? #t
      #:tests? #f))
    (home-page "https://github.com/Knetic/govaluate")
    (synopsis "govaluate")
    (description
     "This package provides support for evaluating arbitrary C-like
artithmetic/string expressions.")
    (license license:expat)))

(define go-github-com-ledisdb-ledisdb
  (package
    (name "go-github-com-ledisdb-ledisdb")
    (version "0.0.0-20200510135210-d35789ec47e6")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/ledisdb/ledisdb")
          (commit (go-version->git-ref version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "1vjsjscnbg2l9id5psn3ja0hs0jf3bal01b87cx34swjxmnawh1p"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/ledisdb/ledisdb"
      #:skip-build? #t
      #:tests? #f))
    (propagated-inputs
     (list go-github-com-glendc-gopher-json
           go-github-com-siddontang-go
           go-github-com-siddontang-goredis
           go-github-com-siddontang-rdb
           go-github-com-yuin-gopher-lua
           guix:golang-build:go-golang-org-x-net
           guix:golang-web:go-github-com-ugorji-go-codec
           guix:golang-xyz:go-github-com-edsrzf-mmap-go
           guix:golang-xyz:go-github-com-pelletier-go-toml
           guix:golang-xyz:go-github-com-peterh-liner
           guix:golang-xyz:go-github-com-syndtr-goleveldb))
    (home-page "https://github.com/ledisdb/ledisdb")
    (synopsis "ledisdb")
    (description
     "Ledisdb is a high-performance @code{NoSQL} database library and server
written in @url{http://golang.org,Go}.  It's similar to Redis but store data in
disk.  It supports many data structures including kv, list, hash, zset, set.")
    (license license:expat)))

(define go-github-com-mattn-go-localereader
  (package
    (name "go-github-com-mattn-go-localereader")
    (version "0.0.1")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/mattn/go-localereader")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "0wcgqnpjk0drm7swc0q27j4r5ab63mhz29dgbjdnyn4sw68rqm96"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/mattn/go-localereader"
      #:skip-build? #t
      #:tests? #f))
    (home-page "https://github.com/mattn/go-localereader")
    (synopsis "go-localereader")
    (description "CodePage decoder for Windows.")
    (license license:expat)))

(define go-github-com-mdp-qrterminal-v3
  (package
    (name "go-github-com-mdp-qrterminal-v3")
    (version "3.2.1")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/mdp/qrterminal")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "078669ngq4gzkdngb80s8fck7fnin02jxbz8q0cz698jfwxng91s"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/mdp/qrterminal/v3"
      #:skip-build? #t
      #:tests? #f))
    (propagated-inputs
     (list go-rsc-io-qr
           guix:golang-build:go-golang-org-x-term
           guix:golang-xyz:go-github-com-mattn-go-colorable))
    (home-page "https://github.com/mdp/qrterminal")
    (synopsis "qrterminal")
    (description
     "This package provides a golang library for generating QR codes in the
terminal.")
    (license license:expat)))

(define go-github-com-mewkiz-flac
  (package
    (name "go-github-com-mewkiz-flac")
    (version "1.0.13")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/mewkiz/flac")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "15apvpvyckbygdafbrsgiqcj1fk0i4ziiahhh8j2qy1wb5nw7rch"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/mewkiz/flac"
      #:skip-build? #t
      #:tests? #f
      #:test-flags
      (skip-tests "TestDecode"
                  "TestFrameHash")))
    (propagated-inputs
     (list go-github-com-icza-bitio
           go-github-com-mewkiz-pkg))
    (home-page "https://github.com/mewkiz/flac")
    (synopsis "flac")
    (description
     "Package flac provides access to FLAC (Free Lossless Audio Codec)
streams.")
    (license license:unlicense)))

(define go-github-com-mewkiz-pkg
  (package
    (name "go-github-com-mewkiz-pkg")
    (version "0.0.0-20250417130911-3f050ff8c56d")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/mewkiz/pkg")
          (commit (go-version->git-ref version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "1v8r7p65pvmfb8saq2z0cymw2y3zyqxkp7abxb3zs0s1f965i0h4"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/mewkiz/pkg"
      #:skip-build? #t
      #:tests? #f))
    (propagated-inputs
     (list go-github-com-jszwec-csvutil
           go-github-com-mewpkg-term
           guix:golang-build:go-github-com-pkg-errors
           guix:golang-build:go-golang-org-x-image
           guix:golang-build:go-golang-org-x-net
           guix:golang-xyz:go-github-com-d4l3k-messagediff))
    (home-page "https://github.com/mewkiz/pkg")
    (synopsis "pkg")
    (description
     "The pkg project provides packages for various utility functions and
commonly used features.")
    (license license:unlicense)))

(define go-github-com-mewpkg-term
  (package
    (name "go-github-com-mewpkg-term")
    (version "0.0.0-20241026122259-37a80af23985")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/mewpkg/term")
          (commit (go-version->git-ref version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "14jrqhc0cv0mlpfr57m6i168r9k63xzmzbwqllhdcp888cjwn2ss"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/mewpkg/term"
      #:skip-build? #t
      #:tests? #f))
    (home-page "https://github.com/mewpkg/term")
    (synopsis "term")
    (description "Package term implements colored output for terminals.")
    (license license:unlicense)))

(define go-github-com-nkovacs-streamquote
  (package
    (name "go-github-com-nkovacs-streamquote")
    (version "1.1.0")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/nkovacs/streamquote")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "1spi2x822f2plvpmnp0a1b6k8j97s4jm9y95kaqmam0aimqabq3x"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/nkovacs/streamquote"
      #:skip-build? #t
      #:tests? #f))
    (home-page "https://github.com/nkovacs/streamquote")
    (synopsis "streamquote")
    (description
     "Package streamquote implements a streaming version of strconv.Quote.")
    (license license:bsd-3)))

(define go-github-com-oleiade-lane
  (package
    (name "go-github-com-oleiade-lane")
    (version "1.0.1")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/oleiade/lane")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "1dsv8qy24nh1zxhcgs809n7qs9xf4mx6fq02vkm15v1mspa3kygn"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/oleiade/lane"
      #:skip-build? #t
      #:tests? #f))
    (home-page "https://github.com/oleiade/lane")
    (synopsis "lane")
    (description
     "Lane package provides queue, priority queue, stack and deque data
structures implementations.  Its was designed with simplicity, performance, and
concurrent usage in mind.")
    (license license:expat)))

(define go-github-com-olekukonko-tablewriter-v0
  (package
    (name "go-github-com-olekukonko-tablewriter")
    (version "0.0.5")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/olekukonko/tablewriter")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "0zhnrih2px6jm8nxzkz8s7va3lj03bzwxim8wjba9zh7i78bp67z"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/olekukonko/tablewriter"
      #:skip-build? #t
      #:tests? #f))
    (propagated-inputs
     (list guix:golang-xyz:go-github-com-mattn-go-runewidth))
    (home-page "https://github.com/olekukonko/tablewriter")
    (synopsis "tablewriter")
    (description
     "@code{tablewriter} is a Go library for generating @strong{rich text-based
tables} with support for multiple output formats, including ASCII, Unicode,
Markdown, HTML, and colorized terminals.  Perfect for CLI tools, logs, and web
applications.")
    (license license:expat)))

(define go-github-com-orcaman-writerseeker
  (package
    (name "go-github-com-orcaman-writerseeker")
    (version "0.0.0-20200621085525-1d3f536ff85e")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/orcaman/writerseeker")
          (commit (go-version->git-ref version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "1dw0jdwsfi747hadbdnqpyf8g62wp67xgx7ql7k9vcw0i28xbam7"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/orcaman/writerseeker"
      #:skip-build? #t
      #:tests? #f))
    (home-page "https://github.com/orcaman/writerseeker")
    (synopsis "writerseeker")
    (description
     "@code{WriterSeeker} is the in-memory @code{io.WriteSeeker} implementation
missing in the standard lib :-).")
    (license license:expat)))

(define go-github-com-qjfoidnh-baidu-login
  (package
    (name "go-github-com-qjfoidnh-baidu-login")
    (version "1.4.1")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/qjfoidnh/Baidu-Login")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "1kgamc321yzjy4f1gawbqfh56xkrp5kkvw6nqqia4zs9d6llbw6f"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/qjfoidnh/Baidu-Login"
      #:skip-build? #t
      #:tests? #f))
    (propagated-inputs
     (list go-github-com-astaxie-beego
           go-github-com-geertjohan-go-rice
           guix:golang-web:go-github-com-json-iterator-go
           #;go-github-com-qjfoidnh-baidupcs-go))
    (home-page "https://github.com/qjfoidnh/Baidu-Login")
    (synopsis "baidu-login")
    (description "百度BDUSS获取工具 v1.4.0 Go语言")
    (license license:gpl3)))

(define go-github-com-qjfoidnh-baidu-tools
  (package
    (name "go-github-com-qjfoidnh-baidu-tools")
    (version "1.2.0")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/qjfoidnh/baidu-tools")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "0qa24fqaj4mhlddgc4kvr1gy21wq1q8hxp5lga6qyys0hmzd7lxk"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/qjfoidnh/baidu-tools"
      #:skip-build? #t
      #:tests? #f))
    (home-page "https://github.com/qjfoidnh/baidu-tools")
    (synopsis "baidu-tools")
    (description "百度工具箱")
    (license license:gpl3)))

(define go-github-com-rogpeppe-clock
  (package
    (name "go-github-com-rogpeppe-clock")
    (version "0.0.0-20190514195947-2896927a307a")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/rogpeppe/clock")
          (commit (go-version->git-ref version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "14lniymm87b6ar8ikyacv0805vx6kk72fqnq95rpq6pfxys544cg"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/rogpeppe/clock"
      #:skip-build? #t
      #:tests? #f))
    (propagated-inputs
     (list guix:golang-check:go-github-com-frankban-quicktest))
    (home-page "https://github.com/rogpeppe/clock")
    (synopsis "clock")
    (description "An interface definition for a fully defined clock.")
    (license license:lgpl3)))

(define go-github-com-rs-dnscache
  (package
    (name "go-github-com-rs-dnscache")
    (version "0.0.0-20230804202142-fc85eb664529")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/rs/dnscache")
          (commit (go-version->git-ref version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "1fm890inmh1nv5lx7a35lfh36576jp1ama6c8k1knlgp0hb01m1x"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/rs/dnscache"
      #:skip-build? #t
      #:tests? #f
      #:test-flags
      (skip-tests "Example"
                  "TestResolver_LookupHost"
                  "TestResolver_LookupHost_DNSHooksGetTriggerd")))
    (propagated-inputs
     (list guix:golang-build:go-golang-org-x-sync))
    (home-page "https://github.com/rs/dnscache")
    (synopsis "dnscache")
    (description
     "The dnscache package provides a DNS cache layer to Go's
@code{net.Resolver}.")
    (license license:expat)))

(define go-github-com-sergeymakinen-go-bmp
  (package
    (name "go-github-com-sergeymakinen-go-bmp")
    (version "1.0.0")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/sergeymakinen/go-bmp")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "0bglvxqmjvgclcfjpkznxyifj5r0bh837c2iw6x1vylc7lqcq07h"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/sergeymakinen/go-bmp"
      #:skip-build? #t
      #:tests? #f))
    (home-page "https://github.com/sergeymakinen/go-bmp")
    (synopsis "bmp")
    (description "Package bmp implements a BMP image decoder and encoder.")
    (license license:bsd-3)))

(define go-github-com-sergeymakinen-go-ico
  (package
    (name "go-github-com-sergeymakinen-go-ico")
    (version "1.0.0")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/sergeymakinen/go-ico")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "115fgnhn1j91zvkigl1x03jkc2dn6vx7qvfmm6l59d24qkfv6cwn"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/sergeymakinen/go-ico"
      #:skip-build? #t
      #:tests? #f))
    (propagated-inputs
     (list go-github-com-sergeymakinen-go-bmp))
    (home-page "https://github.com/sergeymakinen/go-ico")
    (synopsis "go-ico")
    (description "Package ico implements an ICO file decoder and encoder.")
    (license license:bsd-3)))

(define go-github-com-shiena-ansicolor
  (package
    (name "go-github-com-shiena-ansicolor")
    (version "0.0.0-20230509054315-a9deabde6e02")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/shiena/ansicolor")
          (commit (go-version->git-ref version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "058cfacl9jddi86rb0cgms3c6b93sw12ynikw0lbpvwn2psa3bfq"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/shiena/ansicolor"
      #:skip-build? #t
      #:tests? #f))
    (home-page "https://github.com/shiena/ansicolor")
    (synopsis "ansicolor")
    (description
     "Package ansicolor provides color console in Windows as ANSICON.")
    (license license:expat)))

(define go-github-com-siddontang-go
  (package
    (name "go-github-com-siddontang-go")
    (version "0.0.0-20180604090527-bdc77568d726")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/siddontang/go")
          (commit (go-version->git-ref version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "0qx28xwqby3pl2r62y700x7j7aplmfm4hrq0y49p4ar8927mpxl6"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/siddontang/go"
      #:skip-build? #t
      #:tests? #f))
    (home-page "https://github.com/siddontang/go")
    (synopsis "go")
    (description "my golang lib.")
    (license license:expat)))

(define go-github-com-siddontang-goredis
  (package
    (name "go-github-com-siddontang-goredis")
    (version "0.0.0-20180423163523-0b4019cbd7b7")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/siddontang/goredis")
          (commit (go-version->git-ref version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "1cmkmljgyqvfc5ba5jj6xfiwdc82vksagvh2v7z06265i2snvhw5"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/siddontang/goredis"
      #:skip-build? #t
      #:tests? #f))
    (home-page "https://github.com/siddontang/goredis")
    (synopsis "goredis")
    (description "Package goredis is a client for the redis and ledisdb.")
    (license license:expat)))

(define go-github-com-siddontang-rdb
  (package
    (name "go-github-com-siddontang-rdb")
    (version "0.0.0-20150307021120-fc89ed2e418d")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/siddontang/rdb")
          (commit (go-version->git-ref version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "107wb2kcg67iggfx1bjmm5nhy8cg96zi1iw7nkv9dydivnvalbbd"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/siddontang/rdb"
      #:skip-build? #t
      #:tests? #f))
    (propagated-inputs
     (list guix:databases:go-github-com-cupcake-rdb))
    (home-page "https://github.com/siddontang/rdb")
    (synopsis "rdb")
    (description "Handling Redis RDB format.")
    (license license:expat)))

(define go-github-com-ssdb-gossdb
  (package
    (name "go-github-com-ssdb-gossdb")
    (version "0.0.0-20180723034631-88f6b59b84ec")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/ssdb/gossdb")
          (commit (go-version->git-ref version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "1qqry34rhmgvc7ssr2jhfpmbi11g00ip286r2c7kqwkc9qnmkn30"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/ssdb/gossdb"
      #:skip-build? #t
      #:tests? #f))
    (home-page "https://github.com/ssdb/gossdb")
    (synopsis "gossdb")
    (description "gossdb.")
    (license license:bsd-3)))

(define go-github-com-tadvi-systray
  (package
    (name "go-github-com-tadvi-systray")
    (version "0.0.0-20190226123456-11a2b8fa57af")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/tadvi/systray")
          (commit (go-version->git-ref version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "0br5lds2wnlrpfigm1d2nrsn7jp5dawmnh1j18zr15vwnyg7wim3"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/tadvi/systray"
      #:skip-build? #t
      #:tests? #f))
    (home-page "https://github.com/tadvi/systray")
    (synopsis "systray")
    (description
     "Go package for Windows Systray icon, menu and notifications.")
    (license license:expat)))

(define go-github-com-tosone-minimp3
  (package
    (name "go-github-com-tosone-minimp3")
    (version "1.0.2")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/tosone/minimp3")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "1wbfwx5g7qj9jv4hdxx76ln5fzkyy3g81mvggd7qfqbgsqzasr3n"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/tosone/minimp3"
      #:skip-build? #t
      #:tests? #f))
    (home-page "https://github.com/tosone/minimp3")
    (synopsis "minimp3")
    (description
     "Decode mp3 base on @url{https://github.com/lieff/minimp3,
https://github.com/lieff/minimp3}.")
    (license license:expat)))

(define go-github-com-vcaesar-keycode
  (package
    (name "go-github-com-vcaesar-keycode")
    (version "0.10.1")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/vcaesar/keycode")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "153r8wdd08qrp0y5r4c6r28fc3wx7jf0xrzygaz8plgalnc649l5"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/vcaesar/keycode"
      #:skip-build? #t
      #:tests? #f))
    (home-page "https://github.com/vcaesar/keycode")
    (synopsis "keycode")
    (description "keycode.")
    (license license:asl2.0)))

(define go-github-com-vcaesar-tt
  (package
    (name "go-github-com-vcaesar-tt")
    (version "0.20.1")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/vcaesar/tt")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "07hsjrkjvaww8vl5hj57m3zz21xpsg9d2lj82c8kpjpsl4i15v15"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/vcaesar/tt"
      #:skip-build? #t
      #:tests? #f))
    (home-page "https://github.com/vcaesar/tt")
    (synopsis "tt")
    (description "Simple and colorful test tools.")
    (license license:asl2.0)))

(define go-github-com-wendal-errors
  (package
    (name "go-github-com-wendal-errors")
    (version "0.0.0-20181209125328-7f31f4b264ec")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/wendal/errors")
          (commit (go-version->git-ref version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "01d36bm5hf463hp7k4mkawzzbqb66jqay1vasygj3cz9g94lspcy"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/wendal/errors"
      #:skip-build? #t
      #:tests? #f))
    (home-page "https://github.com/wendal/errors")
    (synopsis "errors")
    (description "Package errors implements functions to manipulate errors.")
    (license license:asl2.0)))

(define go-github-com-yuin-gopher-lua
  (package
    (name "go-github-com-yuin-gopher-lua")
    (version "1.1.1")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/yuin/gopher-lua")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "0bvmd6kywbwzcpdqmmk6gjzrc2x4q24q1p25si4sm0s18kfqnmap"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "github.com/yuin/gopher-lua"
      #:skip-build? #t
      #:tests? #f))
    (propagated-inputs
     (list guix:golang-xyz:go-github-com-chzyer-readline))
    (home-page "https://github.com/yuin/gopher-lua")
    (synopsis "gopher-lua")
    (description "@code{GopherLua}: VM and compiler for Lua in Go.")
    (license license:expat)))

(define go-gopkg-in-errgo-v1
  (package
    (name "go-gopkg-in-errgo-v1")
    (version "1.0.1")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/go-errgo/errgo")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "17g3lmbkg0c2axlak482cp0qqssf6vrfnhcfmrw5hzg1y13cbz9k"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "gopkg.in/errgo.v1"
      #:skip-build? #t
      #:tests? #f))
    (propagated-inputs
     (list guix:golang-check:go-github-com-frankban-quicktest))
    (home-page "https://gopkg.in/errgo.v1")
    (synopsis "errgo")
    (description
     "The errgo package provides a way to create and diagnose errors.  It is
compatible with the usual Go error idioms but adds a way to wrap errors so that
they record source location information while retaining a consistent way for
code to inspect errors to find out particular problems.")
    (license license:bsd-3)))

(define go-gopkg-in-retry-v1
  (package
    (name "go-gopkg-in-retry-v1")
    (version "1.0.3")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/go-retry/retry")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "0wnif9y19zca1ijl4d5ss2zyrchvr7rf0421xkmyqf1wl1qqizch"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "gopkg.in/retry.v1"
      #:skip-build? #t
      #:tests? #f))
    (propagated-inputs
     (list go-github-com-rogpeppe-clock
           guix:golang-check:go-github-com-frankban-quicktest))
    (home-page "https://gopkg.in/retry.v1")
    (synopsis "retry")
    (description
     "Package retry provides a framework for retrying actions.  It does not
itself invoke the action to be retried, but is intended to be used in a retry
loop.")
    (license license:lgpl3)))

(define go-rsc-io-qr
  (package
    (name "go-rsc-io-qr")
    (version "0.2.0")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/rsc/qr")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "04yx493g0fqp8i59zjxnl4k3s0cl0kr5m8xh0ph8m10r1hkw0xr3"))))
    (build-system go-build-system)
    (arguments
     (list
      #:import-path "rsc.io/qr"
      #:skip-build? #t
      #:tests? #f
      #:test-flags
      (skip-tests "TestVersion")))
    (inputs
     (list qrencode))
    (home-page "https://rsc.io/qr")
    (synopsis "qr")
    (description "Package qr encodes QR codes.")
    (license license:bsd-3)))

;; inheritances

(define go-github-com-go-musicfox-go-mp3
  (package/inherit go-github-com-hajimehoshi-go-mp3
    (name "go-github-com-go-musicfox-go-mp3")
    (version "0.3.3")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/go-musicfox/go-mp3")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "09n738b8lgy91fjydxq4jm0vgi5cdzv71s56qmi9kwvnkh3hqrfk"))))
    (arguments
     (list
      #:import-path "github.com/hajimehoshi/go-mp3"
      #:skip-build? #t
      #:tests? #f))
    (native-inputs
     (list pkg-config))
    (inputs
     (list alsa-lib))
    (home-page "https://github.com/go-musicfox/go-mp3")))

(define go-github-com-go-musicfox-goflac
  (package/inherit go-github-com-cocoonlife-goflac
    (name "go-github-com-go-musicfox-goflac")
    (version "0.1.5")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/go-musicfox/goflac")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "09l4mv8mlknya63l71j49y84lbx1lgrzfly0rq5ccf01kim5gz01"))))
    (arguments
     (list
      #:import-path "github.com/go-musicfox/goflac"
      #:skip-build? #t
      #:tests? #f))
    (propagated-inputs
     (list go-github-com-cocoonlife-goflac))
    (home-page "https://github.com/go-musicfox/goflac")))

;;;
;;; Go inputs.
;;;

(define-syntax define-go-inputs
  (syntax-rules (=>)
    ((_ lookup inputs ...)
     (define lookup
       (let ((table (make-hash-table)))
         (letrec-syntax ((record
                          (syntax-rules (=>)
                            ((_) #t)
                            ((_ (name => lst) rest (... ...))
                             (begin
                               (hashq-set! table 'name (filter identity lst))
                               (record rest (... ...)))))))
           (record inputs ...)
           (lambda (name)
             "Return the inputs for NAME."
             (hashq-ref table name))))))))

(define-go-inputs lookup-go-inputs
  (baidupcs-go =>
     (list go-github-com-bitly-go-simplejson
           go-github-com-dgrijalva-jwt-go
           go-github-com-geertjohan-go-incremental
           go-github-com-oleiade-lane
           go-github-com-olekukonko-tablewriter-v0
           go-github-com-qjfoidnh-baidu-login
           go-github-com-qjfoidnh-baidu-tools
           go-github-com-rs-dnscache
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
  (go-musicfox =>
    (list go-github-com-anhoder-foxful-cli
          go-github-com-anhoder-gcli-v2
          go-github-com-bogem-id3v2-v2
          go-github-com-fhs-gompd-v2
          go-github-com-gen2brain-beeep
          go-github-com-go-flac-flacpicture
          go-github-com-go-musicfox-beep
          go-github-com-go-musicfox-bubbletea
          go-github-com-go-musicfox-goflac
          go-github-com-go-musicfox-gohook
          go-github-com-go-musicfox-go-mp3
          go-github-com-go-musicfox-lastfm-go
          go-github-com-go-musicfox-netease-music
          go-github-com-go-musicfox-notificator
          go-github-com-go-musicfox-tag
          go-github-com-go-musicfox-unblockneteasemusic
          go-github-com-go-ole-go-ole
          go-github-com-gookit-ini-v2
          go-github-com-juju-persistent-cookiejar
          go-github-com-knadh-koanf-parsers-toml
          go-github-com-knadh-koanf-providers-file
          go-github-com-knadh-koanf-providers-rawbytes
          go-github-com-knadh-koanf-v2
          go-github-com-mdp-qrterminal-v3
          go-github-com-tosone-minimp3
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
          guix:golang-xyz:go-go-etcd-io-bbolt)))
