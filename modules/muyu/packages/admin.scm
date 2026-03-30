;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (muyu packages admin)
  #:export (bandwhich)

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
  #:use-module ((muyu utils icons)
                #:select (%icons-native-inputs
                          icons-install-phase))
  #:use-module ((muyu utils rust)
                #:select (%rust-imported-modules/copy
                          %rust-modules/copy
                          muyu-cargo-inputs
                          rust-install-phase/copy))
  ;; Packages
  #:use-module ((muyu packages image)
                #:select (resvg)))

(define bandwhich
  (package
    (name "bandwhich")
    (version "0.23.1")
    (source
     (origin
       (method git-fetch)
       (uri
        (git-reference
          (url "https://github.com/imsnif/bandwhich")
          (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "02z169hrrgh35dk4z56y4qsihnx4i0d7dk63nbjcfpnmvbjxfww1"))
       (modules '((guix build utils)))
       (snippet
        #~(substitute* "Cargo.toml"
            (("(packet-builder = \\{) [^}]*\\}"
              all packet-builder-module)
             (string-append packet-builder-module " version = \"*\" }"))))))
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
              ;; Assets directory
              (mkdir-p "assets")
              (setenv "BANDWHICH_GEN_DIR" "assets")))
          (replace 'install
            #+(rust-install-phase/copy (release)
                `((,(release "bandwhich") "bin/bandwhich"))))
          (add-after 'install 'install-extras
            #+(rust-install-phase/copy
                `(("assets/bandwhich.bash"
                   "share/bash-completion/completions/bandwhich")
                  ("assets/bandwhich.elv"
                   "share/elvish/lib/bandwhich")
                  ("assets/bandwhich.fish"
                   "share/fish/vendor_completions.d/bandwhich.fish")
                  ("assets/_bandwhich"
                   "share/zsh/site-functions/_bandwhich")
                  ("assets/bandwhich.1"
                   "share/man/man1/bandwhich.1")
                  ("README.md"
                   "share/doc/bandwhich/README.md")
                  ("res/bandwhich.svg"
                   "share/icons/hicolor/scalable/apps/bandwhich.svg"))))
            (add-after 'install-extras 'convert-source-icon
              (lambda _
                (invoke "resvg"
                        "res/bandwhich.svg"
                        "--height" "1024"
                        "logo.png")))
            (add-after 'convert-source-icon 'install-icons
              #+(icons-install-phase
                  "logo.png" "bandwhich.png"
                  '(16 24 32 48 64 128 256 512 1024))))))
    (native-inputs
     (cons* resvg ; for convert-source-icon phase
            %icons-native-inputs)) ; for install-icons phase
    (inputs (muyu-cargo-inputs 'bandwhich))
    (home-page "https://github.com/imsnif/bandwhich")
    (synopsis "Terminal bandwidth utilization tool")
    (description
     "Bandwhich is a CLI utility for displaying current network utilization by
process, connection and remote IP/hostname.")
    (license license:expat)))
