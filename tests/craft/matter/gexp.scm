;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (tests craft matter gexp)
  #:export (run-tests
            run-craft-matter-gexp-tests)

  ;; Common
  #:use-module ((srfi srfi-64)
                #:select (test-assert
                          test-begin
                          test-end
                          test-error))
  ;; Frameworks
  #:use-module ((craft matter)
                #:select (matter
                          matter-aspect))
  #:use-module ((craft matters template)
                #:select (template-matter))
  #:use-module ((craft matters text)
                #:select (text-matter))
  #:autoload (guix gexp) (computed-file)
  #:autoload (craft matter gexp) (matter->gexp
                                         matter-gexp-module-roots)
  #:autoload (craft matters text gexp) (text-matter-file))

(define (guix-available?)
  (catch #t
         (lambda ()
           computed-file
           #t)
         (lambda _ #f)))

(define (run-tests)
  (if (not (guix-available?))
      (format #t "Skipping craft matter gexp tests: module (guix gexp) is not available.\n")
      (begin
        (test-begin "craft matter gexp")

        (test-assert "matter->gexp returns a gexp for text-matter"
          (matter->gexp (text-matter "hello")))

        (test-assert "matter->gexp returns a gexp for template-matter"
          (matter->gexp
           (template-matter "color=@COLOR_AQUA@\n"
                            '(("COLOR_AQUA" . "#689d6a")))))

        (test-assert "template-matter gexp roots include template module"
          (member '(craft matters template gexp)
                  (matter-gexp-module-roots
                   (template-matter "color=@COLOR_AQUA@\n"
                                    '(("COLOR_AQUA" . "#689d6a"))))))

        (test-assert "matter-aspect binding in template-matter is accepted by gexp"
          (matter->gexp
           (template-matter "color=@COLOR_AQUA@\n"
                            `(("COLOR_AQUA" . ,(matter-aspect
                                                (matter '(("palette" . (("aqua" . "#689d6a")))))
                                                '("palette" "aqua")))))))

        (test-assert "text-matter-file returns a Guix file-like object"
          (text-matter-file "x.txt" (text-matter "hello")))

        (test-error "matter->gexp rejects non-matter values" #t
                    (matter->gexp 'not-matter))

        (test-end "craft matter gexp"))))

(define run-craft-matter-gexp-tests run-tests)
