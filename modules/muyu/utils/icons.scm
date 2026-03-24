;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (muyu utils icons)
  #:export (%icons-native-inputs
            icons-install-phase)

  ;; Frameworks
  #:use-module ((guix gexp)
                #:select (gexp))
  ;; Packages
  #:use-module ((gnu packages imagemagick)
                #:select (imagemagick)))

(define %icons-native-inputs
  (list imagemagick))

(define-syntax icons-install-phase
  (syntax-rules ()
    ((_ %source %target %sizes)
     (icons-install-phase %source %target %sizes "out"))
    ((_ %source %target %sizes %output)
     #~(lambda* (#:key outputs #:allow-other-keys)
         (let ((source %source)
               (target %target)
               (sizes  %sizes)
               (output %output))
           (for-each
            (lambda (size)
              (let* ((square (format #f "~ax~a" size size))
                     (target (format #f
                              "~a/share/icons/hicolor/~a/apps/~a"
                              (assoc-ref outputs output) square target)))
                (mkdir-p (dirname target))
                (invoke "convert"
                        source
                        "-resize" square
                        "-gravity" "center"
                        "-background" "transparent"
                        "-extent" square
                        target)))
            sizes))))))
