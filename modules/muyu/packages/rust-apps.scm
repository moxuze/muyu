(define-module (muyu packages rust-apps)
  #:use-module (muyu packages rust-crates)
  #:use-module ((guix licenses) #:prefix license:)
  #:use-module (guix build-system cargo)
  #:use-module (guix gexp)
  #:use-module (guix git-download)
  #:use-module (guix packages))


(define-public rmpc
  (let ((commit "21e420a50140a64a0a23137a133e5b04a6e15474")
        (revision "0"))
    (package
      (name "rmpc")
      (version (git-version "0.10.0" revision commit))
      (source
        (origin
          (method git-fetch)
          (uri (git-reference
                 (url "https://github.com/mierak/rmpc")
                 (commit commit)))
          (file-name (git-file-name name version))
          (sha256
            (base32 "0mccgasyjf4zygl9qfijzizb6fkr0f7dqggsmzksl9f2slnr4sf7"))))
      (build-system cargo-build-system)
      (inputs (muyu-cargo-inputs 'rmpc))
      (arguments
        (list
          #:phases
          #~(modify-phases %standard-phases
              (add-after 'install 'install-extras
                (lambda _
                  (let ((bash-dir (string-append #$output "/share/bash-completion/completions"))
                        (zsh-dir (string-append #$output "/share/zsh/site-functions"))
                        (fish-dir (string-append #$output "/share/fish/vendor_completions.d"))
                        (man-dir (string-append #$output "/share/man/man1")))
                    (begin
                      (mkdir-p bash-dir)
                      (copy-file "target/completions/rmpc.bash"
                                 (string-append bash-dir "/rmpc")))
                    (install-file "target/completions/rmpc.fish" fish-dir)
                    (install-file "target/completions/_rmpc" zsh-dir)
                    (install-file "target/man/rmpc.1" man-dir)))))))
      (home-page "https://mierak.github.io/rmpc")
      (synopsis "beautiful and configurable TUI client for MPD")
      (description
        "This package provides a beautiful and configurable TUI client for MPD.")
      (license license:bsd-3))))

(define-public ycwd
  (let ((commit "5676dafe3700ac76e071424a47407186a08d1c77")
        (revision "0"))
    (package
      (name "ycwd")
      (version (git-version "0.1.0" revision commit))
      (source
        (origin
          (method git-fetch)
          (uri (git-reference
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
