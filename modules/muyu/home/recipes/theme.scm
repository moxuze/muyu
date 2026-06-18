;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (muyu home recipes theme)
  #:export (home-theme-recipe

            theme-ref
            theme-ref/ansi
            theme-ref/semantic)

  ;; Frameworks
  #:use-module ((craft recipe)
                #:select (recipe
                          options
                          combining
                          products))
  #:use-module ((craft matter)
                #:select (matter
                          matter?
                          matter-aspect
                          matter-fuse)))

(define (maybe-symbol? value)
  (or (not value) (symbol? value)))

(define home-theme-recipe
  (recipe 'home-theme
    (options
      (enable boolean? #f)
      (name maybe-symbol? 'default)
      (palette matter? (matter '()) (combining matter-fuse)))

    (products)))

(define (theme-ref palette section name)
  (matter-aspect palette (list section name)))

(define (theme-ref/ansi palette name)
  (theme-ref palette "ansi" (symbol->string name)))

(define (theme-ref/semantic palette name)
  (theme-ref palette "semantic" (symbol->string name)))
