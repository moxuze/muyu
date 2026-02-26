;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (muyu packages rust-apps)
  #:export (rmpc
            ycwd)

  ;; frameworks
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
  ;; packages
  #:use-module ((gnu packages rust)
                #:select (rust-1.88))
  #:use-module ((muyu packages rust-crates)
                #:select (muyu-cargo-inputs)))

(define rmpc
  (let ((commit   "5ed98dcec3cc18373c4e46973a3f4daffbcde339")
        (revision "0"))
    (package
      (name "rmpc")
      (version (git-version "0.11.0" revision commit))
      (source
       (origin
         (method git-fetch)
         (uri (git-reference
                (url "https://github.com/mierak/rmpc")
                (commit commit)))
         (file-name (git-file-name name version))
         (sha256
          (base32 "1kby3m6rhlhv3y3jl1758rj75zrhnvriwr1zajvagllnc3vqhhmm"))))
      (build-system cargo-build-system)
      (inputs (muyu-cargo-inputs 'rmpc))
      (arguments
       (list
        #:rust rust-1.88
        #:phases
        #~(modify-phases %standard-phases
            (add-after 'install 'install-extras
              (lambda _
                (let ((bash-dir (string-append
                                 #$output
                                 "/share/bash-completion/completions")))
                  (mkdir-p bash-dir)
                  (copy-file "target/completions/rmpc.bash"
                             (string-append bash-dir "/rmpc")))
                (install-file "target/completions/rmpc.fish"
                              (string-append
                               #$output
                               "/share/fish/vendor_completions.d"))
                (install-file "target/completions/_rmpc"
                              (string-append
                               #$output
                               "/share/zsh/site-functions"))
                (install-file "target/man/rmpc.1"
                              (string-append
                               #$output
                               "/share/man/man1"))
                (install-file "README.md"
                              (string-append
                               #$output
                               "/share/doc/rmpc")))))))
      (home-page "https://mierak.github.io/rmpc")
      (synopsis "A beautiful and configurable TUI client for MPD")
      (description
       "This package provides a beautiful and configurable TUI client for MPD.")
      (license license:bsd-3))))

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
      (inputs (muyu-cargo-inputs 'ycwd))
      (home-page "https://github.com/blinry/ycwd")
      (synopsis "Helps replace xcwd on Wayland compositors")
      (description
       "This package provides Helps replace xcwd on Wayland compositors.")
      (license license:gpl3+))))
