;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (muyu home recipes starship)
  #:export (home-starship-recipe)

  ;; Frameworks
  #:use-module ((gnu services)
                #:select (simple-service))
  #:use-module ((guix gexp)
                #:select (mixed-text-file))
  #:use-module ((guix packages)
                #:select (package?))
  #:use-module ((craft recipe)
                #:select (settings
                          recipe
                          options
                          combining
                          order
                          products))
  #:use-module ((craft matter)
                #:select (matter
                          matter?
                          matter-fuse))
  #:use-module ((craft matters template)
                #:select (template-matter))
  #:use-module ((craft matters text)
                #:select (text-matter))
  #:use-module ((craft matters toml gexp)
                #:select (toml-matter-file))
  ;; Recipes
  #:use-module ((muyu home recipes theme)
                #:select (home-theme-recipe
                          theme-ref
                          theme-ref/ansi
                          theme-ref/semantic))
  #:use-module ((muyu home recipes zsh)
                #:select (home-zsh-recipe))
  ;; Packages
  #:use-module ((gnu packages shellutils)
                #:select (starship))
  ;; Services
  #:use-module ((gnu home services)
                #:select (home-profile-service-type
                          home-xdg-configuration-files-service-type)))

(define (starship-symbol icon color)
  (template-matter
   "[@ICON@](bold fg:@COLOR@)"
   `(("ICON" . ,icon)
     ("COLOR" . ,color))))

(define (starship-default-settings)
  (matter '(("add_newline" . #t))))

(define (starship-theme-settings palette)
  (matter
   `(("palette" . "muyu")
     ("character"
      ("success_symbol" . ,(starship-symbol "❯"
                                            (theme-ref/ansi palette 'yellow)))
      ("error_symbol"   . ,(starship-symbol "❯"
                                            (theme-ref/ansi palette 'red))))
     ("palettes"
      ("muyu"
       ("color_fg0"    . ,(theme-ref/semantic palette 'foreground))
       ("color_bg0"    . ,(theme-ref/semantic palette 'background))
       ("color_bg1"    . ,(theme-ref/semantic palette 'surface))
       ("color_gray"   . ,(theme-ref palette "base16" "base0F"))
       ("color_red"    . ,(theme-ref/ansi palette 'red))
       ("color_green"  . ,(theme-ref/ansi palette 'green))
       ("color_yellow" . ,(theme-ref/ansi palette 'yellow))
       ("color_blue"   . ,(theme-ref/ansi palette 'blue))
       ("color_purple" . ,(theme-ref/ansi palette 'magenta))
       ("color_aqua"   . ,(theme-ref/ansi palette 'cyan)))))))

(define (starship-zsh-init package)
  (text-matter
   (mixed-text-file "init-starship.zsh" "
if [[ $TERM != \"dumb\" ]]; then
  eval \"$(" package "/bin/starship init zsh)\"
fi
")))

(define (starship-effective-settings theme-enabled? palette settings)
  (if theme-enabled?
      (matter-fuse
       (starship-default-settings)
       (starship-theme-settings palette)
       settings)
      (matter-fuse
       (starship-default-settings)
       settings)))

(define home-starship-recipe
  (recipe 'home-starship
    (options
      (enable boolean? #f)
      (package package? starship)
      (settings matter? (matter '()) (combining matter-fuse))
      (enable-zsh-integration? boolean? #t)
      (zsh-after symbol? 'home-zsh/prompt)
      (zsh-before symbol? 'home-zsh/extra))

    (settings (&)
      (when (& enable)
        ;; Register the theme provider even when the user did not configure it.
        (setting (home-theme-recipe))
        (when (& enable-zsh-integration?)
          (setting
           (home-zsh-recipe
            (zshrc
             (order (starship-zsh-init (& package))
                    #:name 'home-starship/zsh-init
                    #:after (& zsh-after)
                    #:before (& zsh-before))))))))

    (products (&)
      (when (& enable)
        (product
         (simple-service
          'home-starship-profile
          home-profile-service-type
          (list (& package))))
        (let* ((settings
                   (starship-effective-settings
                    (& home-theme-recipe enable)
                    (& home-theme-recipe palette)
                    (& settings)))
               (file
                (toml-matter-file "starship.toml" settings)))
          (product
           (simple-service
            'home-starship-config
            home-xdg-configuration-files-service-type
            `(("starship.toml" ,file)))))))))
