;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (bimuyu packages compression)
  #:export (rar)

  ;; Frameworks
  #:use-module ((guix build-system copy)
                #:select (copy-build-system))
  #:use-module ((guix download)
                #:select (url-fetch))
  #:use-module ((guix gexp)
                #:select (gexp))
  #:use-module ((guix packages)
                #:select (base32
                          origin
                          package
                          this-package-input))
  ;; Packages
  #:use-module ((gnu packages base)
                #:select (glibc))
  #:use-module ((gnu packages bootstrap)
                #:select (glibc-dynamic-linker))
  #:use-module ((gnu packages elf)
                #:select (patchelf-0.16))
  #:use-module ((gnu packages gcc)
                #:select (gcc))
  #:use-module ((gnu packages perl)
                #:select (perl)))

(define license
  (@@ (guix licenses) license))

(define rar
  (package
    (name "rar")
    (version "7.20")
    (source
     (origin
       (method url-fetch)
       (uri
        (format #f "https://www.rarlab.com/rar/rarlinux-x64-~a.tar.gz" "720"))
       (sha256
        (base32 "0ina95p89gn2i96rvzx5nndpg9n1x2hk5qsy4p8b31934yizpryk"))))
    (build-system copy-build-system)
    (arguments
     (list
      #:install-plan
      #~'(("rar" "bin/rar")
          ("unrar" "bin/unrar")
          ("rarfiles.lst" "etc/rarfiles.lst")
          ("default.sfx" "lib/default.sfx")
          ("rar.1" "share/man/man1/rar.1"))
      #:strip-binaries? #f
      #:phases
      #~(modify-phases %standard-phases
          (add-before 'install 'build-manpage
            (lambda _
              ;; https://github.com/NixOS/nixpkgs/blob/c06b4ae3d6599a672a6210b7021d699c351eebda/pkgs/by-name/ra/rar/package.nix#L48
              (invoke "perl" "-0777" "-i" "-pe"
                      "s/ ([\\w .-]+\\n) ~+\\n/=head1 \\U$1/g"
                      "rar.txt")
              (invoke "perl" "-0777" "-i" "-pe"
                      "s/ (Copyrights)/=head1 \\U$1/g;"
                      "rar.txt")
              (rename-file "rar.txt" "rar.1.pod")
              (invoke "pod2man"
                      "-c" "RAR User's Manual"
                      "-n" "RAR"
                      "-r" (string-append "rar " #$version)
                      "-s" "1"
                      "rar.1.pod" "rar.1")))
          (add-after 'install 'patch-elf
            (lambda* (#:key inputs #:allow-other-keys)
              (let* ((ld.so
                      (search-input-file inputs #$(glibc-dynamic-linker)))
                     (rpath
                      (string-join
                       (list (search-input-directory
                              (filter (lambda (entry)
                                        (equal? "gcc" (car entry)))
                                      inputs)
                              "lib")
                             (in-vicinity (assoc-ref inputs "glibc") "lib"))
                       ":"))
                     (patch-elf
                      (lambda (file)
                        (format #t "Patching ~a ..." file)
                        (unless (string-contains file ".so")
                          (invoke "patchelf" "--set-interpreter" ld.so file))
                        (invoke "patchelf" "--set-rpath" rpath file)
                        (format #t " done~%"))))
                (for-each (lambda (file)
                            (patch-elf (format #f "~a/~a" #$output file)))
                          '("bin/rar"
                            "bin/unrar"
                            "lib/default.sfx"))))))))
    (supported-systems '("x86_64-linux"))
    (native-inputs
     (list patchelf-0.16))
    (inputs
     (list glibc
           perl
           (list gcc "lib")))
    (home-page "https://www.rarlab.com")
    (synopsis "Utility for RAR archives")
    (description "A command-line port of the RAR compression utility.")
    (license
     (license
      "Nonfree"
      "https://www.rarlab.com/license.htm"
      "This is a nonfree license. Check the URI for details."))))
