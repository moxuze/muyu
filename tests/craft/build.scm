;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (tests craft build)
  #:export (run-tests
            run-craft-build-tests)

  ;; Common
  #:use-module ((srfi srfi-64)
                #:select (test-assert
                          test-begin
                          test-end
                          test-equal
                          test-error))
  ;; Frameworks
  #:use-module ((craft build)
                #:select (atom-datum?
                          datum?
                          datum-aspect
                          datum-fuse
                          datum-normalize
                          sequence-datum?
                          table-datum?))
  #:use-module ((craft matter)
                #:select (matter)))

(define (run-tests)
  (test-begin "craft build datum")

  (test-assert "atom datum"
    (and (datum? "x")
         (datum? 1)
         (datum? 'symbol)
         (datum? #vu8(1 2 3))
         (datum? #t)
         (datum? #f)
         (atom-datum? "x")))

  (test-assert "table datum"
    (table-datum? '(("a" . 1)
                    ("b" . (("c" . #t))))))

  (test-assert "empty list is an empty table datum"
    (table-datum? '()))

  (test-assert "vector is a sequence datum"
    (sequence-datum? #(1 "x" #f)))

  (test-assert "non-table proper list is a sequence datum"
    (sequence-datum? '(1 "x" #f)))

  (test-equal "datum-normalize converts list sequence to vector"
    '#(1 2 3)
    (datum-normalize '(1 2 3)))

  (test-equal "datum-normalize converts nested list sequence to vector"
    '(("items" . #(1 2 3)))
    (datum-normalize '(("items" . (1 2 3)))))

  (test-equal "datum-normalize normalizes symbol table keys"
    '(("palette" . (("aqua" . "#689d6a"))))
    (datum-normalize '((palette . ((aqua . "#689d6a"))))))

  (test-equal "datum-normalize duplicate table keys by fusing"
    '(("palette" . (("aqua" . "#689d6a")
                    ("red" . "#cc241d"))))
    (datum-normalize
     '(("palette" . (("aqua" . "#689d6a")))
       ("palette" . (("red" . "#cc241d"))))))

  (test-equal "datum-fuse tables recursively"
    '(("palette" . (("aqua" . "#689d6a")
                    ("red" . "#cc241d"))))
    (datum-fuse
     '(("palette" . (("aqua" . "#689d6a"))))
     '(("palette" . (("red" . "#cc241d"))))))

  (test-equal "datum-fuse non-tables by replacement"
    '(("font" . "new"))
    (datum-fuse
     '(("font" . "old"))
     '(("font" . "new"))))

  (test-equal "datum-aspect descends into table"
    "#689d6a"
    (datum-aspect
     '(("palette" . (("aqua" . "#689d6a"))))
     '("palette" "aqua")))

  (test-equal "datum-aspect supports symbol selectors"
    "#689d6a"
    (datum-aspect
     '(("palette" . (("aqua" . "#689d6a"))))
     '(palette aqua)))

  (test-equal "datum-aspect descends into sequence"
    "b"
    (datum-aspect #("a" "b") 1))

  (test-equal "datum-aspect descends into nested sequence path"
    "b"
    (datum-aspect '(("items" . ("a" "b"))) '("items" 1)))

  (test-error "datum-normalize rejects matter expressions" #t
              (datum-normalize (matter '(("a" . 1)))))

  (test-error "datum-normalize rejects invalid datum" #t
              (datum-normalize (lambda () #t)))

  (test-error "datum-aspect rejects missing key" #t
              (datum-aspect '(("a" . 1)) '("b")))

  (test-end "craft build datum"))

(define run-craft-build-tests run-tests)
