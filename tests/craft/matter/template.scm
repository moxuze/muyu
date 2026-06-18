;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (tests craft matter template)
  #:export (run-tests
            run-craft-matter-template-tests)

  ;; Common
  #:use-module ((srfi srfi-64)
                #:select (test-begin
                          test-end
                          test-equal
                          test-error))
  ;; Frameworks
  #:use-module ((craft matters template)
                #:select (%default-template-pattern)))

(define (template-gexp-module)
  (resolve-interface '(craft matters template gexp))
  (resolve-module '(craft matters template gexp) #:ensure #f))

(define (instantiate-template* . args)
  (apply (module-ref (template-gexp-module) 'instantiate-template) args))

(define (gexp-template-available?)
  (catch #t
         (lambda ()
           (template-gexp-module)
           #t)
         (lambda _ #f)))

(define (run-tests)
  (test-begin "craft matter template")

  (test-equal "default template pattern is autoconf-like"
    (cons "@([A-Za-z_][A-Za-z0-9_]*)@" 1)
    %default-template-pattern)

  (if (not (gexp-template-available?))
      (format #t "Skipping template instantiation tests: module (guix gexp) is not available.\n")
      (begin
        (test-equal "default pattern replaces autoconf-style @VAR@"
          "color = \"#689d6a\"\n"
          (instantiate-template*
           "color = \"@COLOR_AQUA@\"\n"
           '(("COLOR_AQUA" . "#689d6a"))))

        (test-equal "default pattern leaves literal at signs alone"
          "format = \"[@](bg:color_yellow fg:color_gray)\"\ncolor = \"#689d6a\"\n"
          (instantiate-template*
           "format = \"[@](bg:color_yellow fg:color_gray)\"\ncolor = \"@COLOR_AQUA@\"\n"
           '(("COLOR_AQUA" . "#689d6a"))))

        (test-equal "string pattern defaults to capture group 1"
          "color = \"#689d6a\"\n"
          (instantiate-template*
           "color = \"%%COLOR_AQUA%%\"\n"
           '(("COLOR_AQUA" . "#689d6a"))
           #:pattern "%%([A-Za-z_][A-Za-z0-9_]*)%%"))

        (test-equal "pattern pair selects the key capture group"
          "color = \"#689d6a\"\n"
          (instantiate-template*
           "color = \"${COLOR_AQUA}\"\n"
           '(("COLOR_AQUA" . "#689d6a"))
           #:pattern (cons "(\\$\\{([A-Za-z_][A-Za-z0-9_]*)\\})" 2)))

        (test-error "instantiate-template errors on missing binding" #t
                    (instantiate-template* "@MISSING@" '()))

        (test-error "instantiate-template rejects invalid pattern" #t
                    (instantiate-template* "@COLOR_AQUA@"
                                           '(("COLOR_AQUA" . "#689d6a"))
                                           #:pattern '(bad . 1)))))

  (test-end "craft matter template"))

(define run-craft-matter-template-tests run-tests)
