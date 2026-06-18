;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(use-modules
  ;; Frameworks
  ((guix build-system trivial)
   #:select (trivial-build-system))
  ((guix licenses)
   #:prefix license:)
  ((guix packages)
   #:select (package))
  ;; Packages
  ((gnu packages base)
   #:select (coreutils
             findutils
             gnu-make))
  ((gnu packages emacs)
   #:select (emacs-minimal))
  ((gnu packages guile)
   #:select (guile-3.0
             guile-json-4))
  ((gnu packages guile-xyz)
   #:select (guile-yamlpp))
  ((gnu packages version-control)
   #:select (git))
  ((muyu packages scheme)
   #:select (guile-toml)))

(package
  (name "muyu-dev")
  (version "0.0.0")
  (source #f)
  (build-system trivial-build-system)
  (arguments
   `(#:builder
     (begin
       (mkdir %output)
       #t)))
  (native-inputs
   (list coreutils
         emacs-minimal
         findutils
         git
         gnu-make
         guile-3.0
         guile-json-4
         guile-toml
         guile-yamlpp))
  (synopsis "Development environment for Muyu")
  (description
   "Minimal development environment for Muyu's Makefile targets and Scheme
formatting scripts.  The Guix command itself is intentionally not included;
it is the host tool used to enter this environment.")
  (home-page "https://example.invalid/muyu")
  (license license:gpl3+))
