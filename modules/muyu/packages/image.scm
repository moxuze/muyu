;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (muyu packages image)
  #:export (imagemagick-next
            resvg)

  ;; Frameworks
  #:use-module ((guix build-system cargo)
                #:select (cargo-build-system))
  #:use-module ((guix download)
                #:select (url-fetch))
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
                          modify-inputs
                          origin
                          package
                          package-arguments
                          package-inputs
                          package/inherit))
  #:use-module ((guix utils)
                #:select (substitute-keyword-arguments))
  #:use-module ((muyu utils rust)
                #:select (%rust-imported-modules/copy
                          %rust-modules/copy
                          muyu-cargo-inputs
                          rust-install-phase/copy))
  ;; Packages
  #:use-module ((gnu packages algebra)
                #:select (fftw))
  #:use-module ((gnu packages autotools)
                #:select (libltdl))
  #:use-module ((gnu packages compression)
                #:select (libzip
                          zstd))
  #:use-module ((gnu packages djvu)
                #:select (djvulibre))
  #:use-module ((gnu packages fontutils)
                #:select (libraqm))
  #:use-module ((gnu packages graphics)
                #:select (openexr))
  #:use-module ((gnu packages gnome)
                #:select (librsvg))
  #:use-module ((gnu packages image)
                #:select (libheif
                          libjxl
                          openjpeg))
  #:use-module ((gnu packages imagemagick)
                #:select (imagemagick))
  #:use-module ((gnu packages photo)
                #:select (libraw)))

(define imagemagick-next
  (package/inherit imagemagick
    (version "7.1.2-18")
    (source
     (origin
       (method url-fetch)
       (uri
        (string-append "mirror://imagemagick/ImageMagick-" version ".tar.xz"))
       (sha256
        (base32 "10ir1b4pbvpzal6zigx8g3a5b2kps9x9qqiis0bxzz861zs5vf5b"))))
    ;; Without: dmr jbig lqr perl uhdr wmf
    (arguments
     (substitute-keyword-arguments (package-arguments imagemagick)
       ((#:configure-flags flags #~'())
        #~(cons* "--with-fftw"
                 "--with-modules"
                 "--with-rsvg"
                 #$flags))))
    (inputs
     (modify-inputs (package-inputs imagemagick)
       (append djvulibre
               fftw
               libheif
               libjxl
               libltdl
               libraqm
               libraw
               librsvg
               libzip
               openexr
               openjpeg
               (list zstd "lib"))))))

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
      #:imported-modules %rust-imported-modules/copy
      #:modules %rust-modules/copy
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
            #+(rust-install-phase/copy (release)
                `((,(release "resvg") "bin/resvg")
                  (,(release "usvg") "bin/usvg"))))
          (add-after 'install 'install-lib
            #+(rust-install-phase/copy (release)
                `((,(release "libresvg.so") "lib/libresvg.so" #:output "lib")
                  ("crates/c-api/resvg.h" "include/resvg.h" #:output "lib"))))
          (add-after 'install 'install-doc
            #+(rust-install-phase/copy (target)
                `((,(target "doc") "share/doc/resvg" #:output "doc")
                  ("README.md" "share/doc/resvg/README.md" #:output "doc")))))))
    (inputs (muyu-cargo-inputs 'resvg))
    (home-page "https://github.com/linebender/resvg")
    (synopsis "An SVG rendering library")
    (description
     "Resvg is an SVG rendering library.  It can be used as a Rust library, as
a C library, and as a CLI application to render static SVG files.")
    (license (list license:asl2.0 license:expat))))
