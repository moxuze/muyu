;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (muyu packages shellutils)
  #:export (television)

  ;; Frameworks
  #:use-module ((guix build-system cargo)
                #:select (cargo-build-system))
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
  #:use-module ((muyu utils rust)
                #:select (%rust-imported-modules/copy
                          %rust-modules/copy
                          muyu-cargo-inputs
                          rust-install-phase/copy)))

(define television
  (package
    (name "television")
    (version "0.15.4")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/alexpasmantier/television")
          (commit version)))
       (file-name (git-file-name name version))
       (sha256
        (base32 "1hz4kbrvsc860kbggsj8db6cdh8m0i4dfpqbajmix50p93lp3mnj"))))
    (build-system cargo-build-system)
    (arguments
     (list
      #:imported-modules %rust-imported-modules/copy
      #:modules %rust-modules/copy
      ;; https://github.com/NixOS/nixpkgs/blob/2fc6539b481e1d2569f25f8799236694180c0993/pkgs/by-name/te/television/package.nix#L40
      #:tests? #f
      #:install-source? #f
      #:phases
      #~(modify-phases %standard-phases
          (replace 'install
            #+(rust-install-phase/copy (release)
                `((,(release "tv") "bin/tv"))))
          (add-after 'install 'install-extras
            #+(rust-install-phase/copy (target)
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
    (license license:expat)))
