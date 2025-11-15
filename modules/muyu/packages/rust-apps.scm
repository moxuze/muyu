(define-module (muyu packages rust-apps)
  #:use-module (muyu packages rust-crates)
  #:use-module ((guix licenses) #:prefix license:)
  #:use-module (guix build-system cargo)
  #:use-module (guix git-download)
  #:use-module (guix packages))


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
