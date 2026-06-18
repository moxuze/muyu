;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (tests craft matter)
  #:export (run-tests
            run-craft-matter-tests)

  ;; Common
  #:use-module ((srfi srfi-64)
                #:select (test-assert
                          test-begin
                          test-end
                          test-equal
                          test-error))
  ;; Frameworks
  #:use-module ((craft matter)
                #:select (matter
                          matter-fuse
                          matter-aspect
                          matter?))
  #:use-module ((craft matter protocol)
                #:select (make-matter
                          make-matter-type
                          matter-payload
                          matter-type
                          matter-type-name))
  #:use-module ((craft matters binary)
                #:select (binary-matter))
  #:use-module ((craft matters template)
                #:select (template-matter))
  #:use-module ((craft matters text)
                #:select (text-matter)))

(define (matter-kind m)
  (matter-type-name (matter-type m)))

(define (run-tests)
  (test-begin "craft matter")

  (test-assert "matter wraps current Scheme value opaquely"
    (matter? (matter '(("palette" . (("aqua" . "#689d6a")))))))

  (test-assert "matter is idempotent"
    (let ((m (matter '(("a" . 1)))))
      (eq? m (matter m))))

  (test-equal "custom matter type constructs opaque matter"
    'custom
    (let* ((custom-type (make-matter-type 'custom #f))
           (custom-matter (make-matter custom-type '(("custom" . "ok")))))
      (matter-kind custom-matter)))

  (test-equal "text-matter constructs text matter"
    'text
    (matter-kind (text-matter "hello")))

  (test-equal "binary-matter constructs binary matter"
    'binary
    (matter-kind (binary-matter #vu8(1 2 3))))

  (test-equal "template-matter constructs template matter"
    'template
    (matter-kind
     (template-matter
      "[@ICON@](bold fg:@COLOR@)"
      '(("ICON" . "❯")
        ("COLOR" . "#d79921")))))

  (test-equal "matter-fuse constructs fuse matter"
    'fuse
    (matter-kind
     (matter-fuse
      (matter '(("palette" . (("aqua" . "#689d6a")))))
      (matter '(("palette" . (("red" . "#cc241d"))))))))

  (test-equal "matter-fuse normalizes single input only"
    'value
    (matter-kind
     (matter-fuse '(("format" . "old")))))

  (test-equal "matter-aspect constructs aspect matter"
    'aspect
    (matter-kind
     (matter-aspect
      (matter '(("palette" . (("aqua" . "#689d6a")))))
      '("palette" "aqua"))))

  (test-equal "matter-aspect stores opaque selector"
    '("palette" "aqua")
    (assq-ref
     (matter-payload
      (matter-aspect
       (matter '(("palette" . (("aqua" . "#689d6a")))))
       '("palette" "aqua")))
     'selector))


  (test-error "matter-fuse rejects empty input" #t
              (matter-fuse))

  (test-error "matter-aspect rejects invalid path" #t
              (matter-aspect (matter '(("palette" . (("aqua" . "#689d6a")))))
                             #(palette aqua)))

  (test-end "craft matter"))

(define run-craft-matter-tests run-tests)
