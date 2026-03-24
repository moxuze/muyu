;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;; SPDX-FileCopyrightText: 2025 Murilo <murilo@disroot.org>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (muyu packages wm)
  #:export (wayfreeze
            ycwd)

  ;; Frameworks
  #:use-module ((guix build-system cargo)
                #:select (cargo-build-system))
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
                          package))
  #:use-module ((muyu utils rust)
                #:select (%rust-imported-modules/copy
                          %rust-modules/copy
                          muyu-cargo-inputs
                          rust-install-phase/copy))
  ;; Packages
  #:use-module ((gnu packages xdisorg)
                #:select (libxkbcommon)))

(define wayfreeze
  (package
    (name "wayfreeze")
    (version "0.2.0")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/Jappie3/wayfreeze")
          (commit version)))
       (file-name (git-file-name name version))
       (sha256
        (base32 "0q4kv6pm3iqrgrc4i1lsjq8namvgnpbad46h5picalclc36znglg"))))
    (build-system cargo-build-system)
    (arguments
     (list
      #:imported-modules %rust-imported-modules/copy
      #:modules %rust-modules/copy
      #:install-source? #f
      #:phases
      #~(modify-phases %standard-phases
          (replace 'install
            #+(rust-install-phase/copy (release)
                `((,(release "wayfreeze") "bin/wayfreeze"))))
          (add-after 'install 'install-extras
            #+(rust-install-phase/copy
                `(("README.md"
                   "share/doc/wayfreeze/README.md")))))))
    (inputs
     (cons* libxkbcommon
            (muyu-cargo-inputs 'wayfreeze)))
    (home-page "https://github.com/Jappie3/wayfreeze")
    (synopsis "Tool to freeze the screen of a Wayland compositor")
    (description
     "Wayfreeze is a small CLI tool to freeze the screen of a wlroots
compositor, this can be useful to, for example, take a screenshot.  Supports
multiple monitors & fractional scaling.")
    (license license:agpl3)))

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
        #:imported-modules %rust-imported-modules/copy
        #:modules %rust-modules/copy
        #:install-source? #f
        #:phases
        #~(modify-phases %standard-phases
            (add-after 'install 'install-extras
              #+(rust-install-phase/copy
                  '(("README.md" "share/doc/ycwd/README.md")))))))
      (inputs (muyu-cargo-inputs 'ycwd))
      (home-page "https://github.com/blinry/ycwd")
      (synopsis "Helps replace xcwd on Wayland compositors")
      (description
       "This package provides Helps replace xcwd on Wayland compositors.")
      (license license:gpl3+))))
