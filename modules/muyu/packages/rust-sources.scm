;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (muyu packages rust-sources)
  #:export (rust-pubgrub-for-pixi
            rust-reqwest-middleware-for-pixi
            rust-steel-for-any
            rust-uv-for-pixi)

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
                          hidden-package
                          origin
                          package
                          package-description
                          package-home-page
                          package-license
                          package-synopsis))
  ;; Packages
  #:use-module ((gnu packages rust-apps)
                #:select (uv))
  #:use-module ((muyu utils rust)
                #:select (%rust-modules
                          muyu-cargo-inputs)))

(define rust-steel-for-any
  (let ((commit   "0d51199cd85b08878da70ce126b46fb371d305fd")
        (revision "3"))
    (hidden-package
     (package
       (name "rust-steel")
       (version (git-version "0.8.2" revision commit))
       (source
        (origin
          (method git-fetch)
          (uri
           (git-reference
             (url "https://github.com/mattwparas/steel")
             (commit commit)))
          (file-name (git-file-name name version))
          (sha256
           (base32 "1shzz7kvw7iqbmgj8aii7kajp9jxn5fs549171m87alkfrzfx1bm"))
          (modules '((guix build utils)))
          (snippet
           '(substitute* "crates/steel-core/Cargo.toml"
              ((",?\\s*\"vendored-openssl\"") "")))))
       (build-system cargo-build-system)
       (arguments
        (list
         #:skip-build? #t
         #:cargo-package-crates
         ''("cargo-steel-lib"
            "steel-derive"
            "steel-gen"
            "steel-parser"
            "steel-rc"
            "steel-quickscope"
            "steel-core"
            "steel-doc")))
       (inputs (muyu-cargo-inputs 'rust-steel-for-any))
       (home-page "https://github.com/mattwparas/steel")
       (synopsis "An embeddable and extensible scheme dialect built in Rust")
       (description
        "Steel is an embeddable scheme interpreter, with a standalone
interpreter/REPL included as well.  The language is implemented as a bytecode
virtual machine.")
       (license (list license:asl2.0 license:expat))))))

(define rust-pubgrub-for-pixi
  (let ((commit   "d8efd77673c9a90792da9da31b6c0da7ea8a324b")
        (revision "0"))
    (hidden-package
     (package
       (name "rust-pubgrub")
       (version (git-version "0.3.0" revision commit))
       (source
        (origin
          (method git-fetch)
          (uri
           (git-reference
             (url "https://github.com/astral-sh/pubgrub")
             (commit commit)))
          (file-name (git-file-name name version))
          (sha256
           (base32 "0n6fw10n6z7fsgy1a1zxpzg8f9vhmgqwhd1z1g82jf8qw9cdf3g8"))))
       (build-system cargo-build-system)
       (arguments
        (list
         #:skip-build? #t
         #:cargo-package-crates
         ''("version-ranges"
            "pubgrub")))
       (inputs (muyu-cargo-inputs 'rust-pubgrub-for-pixi))
       (home-page "https://github.com/astral-sh/pubgrub")
       (synopsis "PubGrub version solving algorithm")
       (description "PubGrub is a version solving algorithm.")
       (license (list license:mpl2.0))))))

(define rust-reqwest-middleware-for-pixi
  (let ((commit   "7650ed76215a962a96d94a79be71c27bffde7ab2")
        (revision "0"))
    (hidden-package
     (package
       (name "rust-reqwest-middleware")
       (version (git-version "0.4.2" revision commit))
       (source
        (origin
          (method git-fetch)
          (uri
           (git-reference
             (url "https://github.com/astral-sh/reqwest-middleware")
             (commit commit)))
          (file-name (git-file-name name version))
          (sha256
           (base32 "049827n52y16dkn6v4s6kjqp1mc0iyyspvp4haxnpbdmzb22p6hr"))))
       (build-system cargo-build-system)
       (arguments
        (list
         #:skip-build? #t
         #:cargo-package-crates
         ''("reqwest-middleware"
            "reqwest-tracing"
            "reqwest-retry")))
       (inputs (muyu-cargo-inputs 'rust-reqwest-middleware-for-pixi))
       (home-page "https://github.com/astral-sh/reqwest-middleware")
       (synopsis "Wrapper around reqwest to allow for client middleware chains")
       (description "A crate implementing a wrapper around reqwest to allow for
client middleware chains.")
       (license (list license:asl2.0 license:expat))))))

(define rust-uv-for-pixi
  (let ((commit   "d5f39331a73d5042e70ab770463dff632e20c127")
        (revision "0"))
    (hidden-package
     (package
       (name "rust-uv")
       (version (git-version "0.9.5" revision commit))
       (source
        (origin
          (method git-fetch)
          (uri
           (git-reference
             (url "https://github.com/astral-sh/uv")
             (commit commit)))
          (file-name (git-file-name name version))
          (sha256
           (base32 "1rd76q1amn7rkmhj3s1x6bdvl8wpws18n8rc10bziqxqlg6vdki6"))
          (modules
           '((guix build utils)
             (ice-9 regex)
             (ice-9 textual-ports)))
          (snippet
           #~(begin
               (substitute* "Cargo.toml"
                 (("(uv-.* = \\{ )(path =)" all prefix rest)
                  (string-append prefix "version = \"*\", " rest))
                 (("(.* = \\{) git = \"[^,]+\", rev = \"[^ ]+\"" all prefix)
                  (string-append prefix " version = \"*\"")))
               (substitute* "Cargo.toml"
                 (("(reqwest-middleware.* version = )\"\\*\"" all prefix)
                  (string-append prefix "\"=0.4.2\""))
                 (("(reqwest-retry.* version = )\"\\*\"" all prefix)
                  (string-append prefix "\"=0.7.0\"")))
               (with-atomic-file-replacement "Cargo.toml"
                 (lambda (in out)
                   (regexp-substitute/global
                    out
                    "\\[patch\\.crates-io\\][^\\[]*"
                    (get-string-all in)
                    'pre 'post)))
               (for-each
                delete-file
                (cons "scripts/packages/fake-uv/scripts/uv.exe"
                      (find-files
                       "crates/uv-trampoline/trampolines"
                       "\\.exe$")))
               ;; Our version of maturin doesn't parse this correctly
               (substitute* "pyproject.toml"
                 (("license-files.*") ""))))))
       (build-system cargo-build-system)
       (arguments
        (list
         #:skip-build? #t
         #:modules
         (cons '(ice-9 ftw)
               %rust-modules)
         #:phases
         #~(modify-phases %standard-phases
             (replace 'package
               (lambda* (#:key (install-source? #t)
                         (cargo-package-crates '())
                         (cargo-package-flags '("--no-metadata" "--no-verify"))
                         (vendor-dir "guix-vendor")
                         #:allow-other-keys)
                 (when install-source?
                   (when (file-exists? "Cargo.toml.orig")
                     (delete-file "Cargo.toml.orig"))
                   (for-each
                    (lambda (pkg)
                      (apply invoke
                             "cargo" "package"
                             "--offline"
                             "--package" pkg
                             cargo-package-flags)
                      (for-each
                       (lambda (crate)
                         (invoke "tar" "xzf" crate "-C" vendor-dir))
                       (find-files "target/package" "\\.crate$"))
                      ((@@ (guix build cargo-build-system)
                           patch-cargo-checksums)
                       #:vendor-dir vendor-dir))
                    cargo-package-crates)
                   (when (directory-exists? "target/package/tmp-crate")
                     (delete-file-recursively "target/package/tmp-crate"))
                   (with-directory-excursion "target/package"
                     (for-each
                      (lambda (crate)
                        (invoke "tar" "xf" crate)
                        (delete-file crate)
                        (let ((dir
                               (car (scandir "."
                                             (lambda (file)
                                               (and (not (member file
                                                                 '("." "..")))
                                                    (not (string-suffix?
                                                          ".crate"
                                                          file))))))))
                          (for-each
                           (lambda (file)
                             (let ((stat (lstat file)))
                               (unless (eq? (stat:type stat) 'symlink)
                                 (utime file 0 0 0 0))))
                           (find-files dir #:directories? #t))
                          (apply invoke "tar"
                                 "czf" (string-append dir ".crate")
                                 "--sort=name" "--mtime=@0"
                                 "--owner=root:0" "--group=root:0"
                                 (find-files dir #:directories? #t))
                          (delete-file-recursively dir)))
                      (find-files "." "\\.crate$")))))))
         #:cargo-package-crates
         ''("uv-cache-info"
            "uv-console"
            "uv-flags"
            "uv-fs"
            "uv-globfilter"
            "uv-keyring"
            "uv-macros"
            "uv-once-map"
            "uv-options-metadata"
            "uv-redacted"
            "uv-small-str"
            "uv-version"
            "uv-warnings"
            "uv-cache-key"
            "uv-git-types"
            "uv-normalize"
            "uv-platform-tags"
            "uv-preview"
            "uv-static"
            "uv-trampoline-builder"
            "uv-dirs"
            "uv-pep440"
            "uv-shell"
            "uv-distribution-filename"
            "uv-pep508"
            "uv-platform"
            "uv-state"
            "uv-auth"
            "uv-pypi-types"
            "uv-build-backend"
            "uv-git"
            "uv-install-wheel"
            "uv-metadata"
            "uv-distribution-types"
            "uv-cache"
            "uv-torch"
            "uv-configuration"
            "uv-client"
            "uv-extract"
            "uv-workspace"
            "uv-python"
            "uv-requirements-txt"
            "uv-types"
            "uv-virtualenv"
            "uv-distribution"
            "uv-build-frontend"
            "uv-installer"
            "uv-resolver"
            "uv-dispatch"
            "uv-settings"
            "uv-scripts"
            "uv-requirements")))
       (inputs (muyu-cargo-inputs 'rust-uv-for-pixi))
       (home-page (package-home-page uv))
       (synopsis (package-synopsis uv))
       (description (package-description uv))
       (license (package-license uv))))))
