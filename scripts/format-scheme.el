;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

;;; Format Scheme files using Emacs' Scheme indentation engine.
;;;
;;; The project-specific behavior lives in .dir-locals.el.  This script only
;;; opens files, enables Scheme mode, applies directory-local variables, and
;;; calls `indent-region'.  In particular, skipped files, leading import
;;; blocks, and protected Muyu DSL forms are all declared in .dir-locals.el.

(setq enable-local-variables :all)
(setq enable-local-eval t)

(require 'scheme)

(defun muyu-format-current-buffer ()
  "Indent the current Scheme buffer according to .dir-locals.el."
  (scheme-mode)
  (hack-local-variables)
  (unless (and (fboundp 'muyu-format-skip-buffer-p)
               (muyu-format-skip-buffer-p))
    (indent-region (point-min) (point-max))
    (delete-trailing-whitespace)))

(defun muyu-format-scheme-file (file)
  "Indent FILE using Emacs' Scheme indentation engine."
  (with-current-buffer (find-file-noselect file)
    (muyu-format-current-buffer)
    (save-buffer)
    (kill-buffer)))

(unless (bound-and-true-p muyu-format-scheme-skip-main)
  (dolist (file command-line-args-left)
    (muyu-format-scheme-file file)))
