;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (muyu utils icon)
  #:export (%icon-native-inputs
            icon-install-phase)

  ;; Frameworks
  #:use-module ((guix gexp)
                #:select (gexp))
  ;; Packages
  #:use-module ((muyu packages image)
                #:select (imagemagick-next)))

(define %icon-native-inputs
  (list imagemagick-next))

(define-syntax icon-install-phase
  (syntax-rules ()
    ((_ %source %target %sizes)
     (icon-install-phase %source %target %sizes "out"))
    ((_ %source %target %sizes %output)
     #~(lambda* (#:key outputs #:allow-other-keys)
         (let ((source %source)
               (target %target)
               (sizes  %sizes)
               (output %output))
           (for-each (lambda (size)
                       (let* ((square
                               (format #f "~ax~a" size size))
                              (target
                               (format #f "~a/share/icons/hicolor/~a/apps/~a"
                                       (assoc-ref outputs output)
                                       square
                                       target)))
                         (mkdir-p (dirname target))
                         (invoke "magick"
                                 source
                                 "-resize" square
                                 "-gravity" "center"
                                 "-background" "transparent"
                                 "-extent" square
                                 target)))
                     sizes))))))
