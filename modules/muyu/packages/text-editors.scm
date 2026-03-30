;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (muyu packages text-editors)
  #:export (helix-steel)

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
  #:use-module ((muyu utils icons)
                #:select (%icons-native-inputs
                          icons-install-phase))
  #:use-module ((muyu utils rust)
                #:select (%rust-imported-modules/copy
                          %rust-modules/copy
                          muyu-cargo-inputs
                          rust-install-phase/copy))
  ;; Packages
  #:use-module ((gnu packages bash)
                #:select (bash-minimal))
  #:use-module ((muyu packages image)
                #:select (resvg)))

(define helix-steel
  (let ((commit   "54d5e18640de547a5a36a41a4ebe096ab3637047")
        (revision "3"))
    (package
      (name "helix-steel")
      (version (git-version "25.07.1" revision commit))
      (source
       (origin
         (method git-fetch)
         (uri
          (git-reference
            (url "https://github.com/mattwparas/helix")
            (commit commit)))
         (file-name (git-file-name name version))
         (sha256
          (base32 "1n8x6nj2svymihi7bqasgq5cmv5qhzp616pshy3lw7ys47aa3vmg"))
         (modules '((guix build utils)))
         (snippet
          '(begin
             (substitute* '("Cargo.toml"
                            "helix-term/Cargo.toml")
               (("(steel-.* = \\{) git = \"[^,]+\"," all steel-module)
                (string-append steel-module " version = \"*\",")))
             (substitute* '("contrib/completion/hx.bash"
                            "contrib/completion/hx.fish")
               (("^#![^\n]*\n") ""))))))
      (build-system cargo-build-system)
      (arguments
       (list
        #:imported-modules %rust-imported-modules/copy
        #:modules %rust-modules/copy
        #:install-source? #f
        #:features ''("steel")
        #:phases
        #~(modify-phases %standard-phases
            (add-after 'configure 'set-env
              (lambda _
                ;; Version
                ;; https://github.com/mattwparas/helix/blob/54d5e18640de547a5a36a41a4ebe096ab3637047/helix-loader/build.rs#L16
                (setenv "HELIX_NIX_BUILD_REV" (substring #$commit 0 8))
                ;; For cross-compilation
                (setenv "CFLAGS"
                        (string-trim (string-append (or (getenv "CFLAGS") "")
                                                    " -fPIC")))
                ;; Disable grammar build
                (setenv "HELIX_DISABLE_AUTO_GRAMMAR_BUILD" "1")))
            (replace 'install
              #+(rust-install-phase/copy (release)
                  `((,(release "hx") "bin/hx")
                    ("runtime"       "share/runtime"))))
            (add-after 'install 'wrap-with-runtime
              (lambda _
                (wrap-program (in-vicinity #$output "bin/hx")
                  `("HELIX_RUNTIME" prefix
                    (,(in-vicinity #$output "share/runtime"))))))
            (add-after 'install 'install-extras
              #+(rust-install-phase/copy
                  '(("contrib/completion/hx.bash"
                     "share/bash-completion/completions/hx")
                    ("contrib/completion/hx.elv"
                     "share/elvish/lib/hx")
                    ("contrib/completion/hx.fish"
                     "share/fish/vendor_completions.d/hx.fish")
                    ("contrib/completion/hx.nu"
                     "share/nushell/vendor/autoload/hx")
                    ("contrib/completion/hx.zsh"
                     "share/zsh/site-functions/_hx")
                    ("README.md"
                     "share/doc/helix/README.md")
                    ("STEEL.md"
                     "share/doc/helix/STEEL.md")
                    ("steel-docs.md"
                     "share/doc/helix/steel-docs.md")
                    ("contrib/helix.png"
                     "share/icons/hicolor/256x256/apps/helix.png")
                    ("logo.svg"
                     "share/icons/hicolor/scalable/apps/helix.svg")
                    ("contrib/Helix.desktop"
                     "share/applications/helix.desktop"))))
            (add-after 'install-extras 'convert-source-icon
              (lambda _
                (invoke "resvg"
                        "logo.svg"
                        "--height" "1024"
                        "logo.png")))
            (add-after 'convert-source-icon 'install-icons
              #+(icons-install-phase
                  "logo.png" "helix.png"
                  '(16 24 32 48 64 128 256 512 1024))))))
      (native-inputs
       (cons* resvg ; for convert-source-icon phase
              %icons-native-inputs)) ; for install-icons phase
      (inputs
       (cons bash-minimal ; for wrap-program
             (muyu-cargo-inputs 'helix-steel)))
      (home-page "https://helix-editor.com")
      (synopsis "Post-modern modal text editor")
      (description "A Kakoune / Neovim inspired editor, written in Rust.")
      (license (list license:mpl2.0)))))
