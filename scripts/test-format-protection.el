;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

;;; Regression tests for .dir-locals.el driven formatting protection.

(setq muyu-format-scheme-skip-main t)
(load-file "scripts/format-scheme.el")

(defun muyu-test-buffer-file (name)
  "Return a fake project-local file name for test NAME."
  (expand-file-name (concat "tests/format-protection-" name ".scm")
                    default-directory))

(defun muyu-test-format (name input &optional file)
  "Format INPUT as FILE and return the resulting buffer string."
  (with-temp-buffer
    (setq buffer-file-name (or file (muyu-test-buffer-file name)))
    (insert input)
    (goto-char (point-min))
    (muyu-format-current-buffer)
    (buffer-string)))

(defun muyu-test-format-preserves (name input protected)
  "Fail unless formatting INPUT preserves PROTECTED exactly."
  (let ((output (muyu-test-format name input)))
    (unless (string-match-p (regexp-quote protected) output)
      (princ (format "FAIL: %s\n" name))
      (princ "Expected protected block:\n")
      (princ protected)
      (princ "\n\nActual output:\n")
      (princ output)
      (kill-emacs 1))))

(defun muyu-test-format-equal (name input file)
  "Fail unless formatting INPUT as FILE returns INPUT unchanged."
  (let ((output (muyu-test-format name input file)))
    (unless (string= input output)
      (princ (format "FAIL: %s\n" name))
      (princ "Expected exact output:\n")
      (princ input)
      (princ "\n\nActual output:\n")
      (princ output)
      (kill-emacs 1))))

(defun muyu-test-file-contains (name file pattern)
  "Fail unless FILE contains PATTERN."
  (with-temp-buffer
    (insert-file-contents file)
    (unless (search-forward pattern nil t)
      (princ (format "FAIL: %s\n" name))
      (princ (format "Pattern not found in %s: %s\n" file pattern))
      (kill-emacs 1))))

(defun muyu-test-file-not-contains (name file pattern)
  "Fail unless FILE does not contain PATTERN."
  (with-temp-buffer
    (insert-file-contents file)
    (when (search-forward pattern nil t)
      (princ (format "FAIL: %s\n" name))
      (princ (format "Unexpected pattern in %s: %s\n" file pattern))
      (kill-emacs 1))))

(let* ((rust-helper
        "#+(rust-install-phase/copy (release)
    `((,(release \"yazi\") \"bin/yazi\")
      (,(release \"ya\")   \"bin/ya\")))")
       (rust-no-helper
        "#+(rust-install-phase/copy
    '((\"yazi-boot/completions/yazi.bash\"
       \"share/bash-completion/completions/yazi\")
      (\"assets/yazi.desktop\"
       \"share/applications/yazi.desktop\")))")
       (icon
        "#+(icon-install-phase
    \"assets/logo.png\" \"yazi.png\"
    '(16 24 32 48 64 128 256 512 1024))")
       (go-phase
        "#+(go-install-phase/copy
    `((,(bin \"foo\") \"bin/foo\")))")
       (rust-copy
        "#+(rust-install/copy args (release)
    `((,(release \"foo\") \"bin/foo\")))")
       (go-copy
        "#+(go-install/copy args ()
    `((\"foo\" \"bin/foo\")))")
       (go-unpack
        "#+(go-unpack-phase/gnu \"vendor\")")
       (license
        "#+(go-install-license-files-phase/gnu)"))
  (muyu-test-format-preserves
   "rust-install-phase/copy with helper"
   (concat "(modify-phases %standard-phases\n"
           "  (replace 'install\n"
           "    " rust-helper "))\n")
   rust-helper)
  (muyu-test-format-preserves
   "rust-install-phase/copy without helper"
   (concat "(modify-phases %standard-phases\n"
           "  (add-after 'install 'install-extras\n"
           "    " rust-no-helper "))\n")
   rust-no-helper)
  (muyu-test-format-preserves
   "icon-install-phase"
   (concat "(modify-phases %standard-phases\n"
           "  (add-after 'install 'install-icons\n"
           "    " icon "))\n")
   icon)
  (muyu-test-format-preserves
   "go-install-phase/copy"
   (concat "(modify-phases %standard-phases\n"
           "  (replace 'install\n"
           "    " go-phase "))\n")
   go-phase)
  (muyu-test-format-preserves
   "rust-install/copy"
   (concat "#~(lambda args\n"
           "    " rust-copy ")\n")
   rust-copy)
  (muyu-test-format-preserves
   "go-install/copy"
   (concat "#~(lambda args\n"
           "    " go-copy ")\n")
   go-copy)
  (muyu-test-format-preserves
   "go-unpack-phase/gnu"
   (concat "(modify-phases %standard-phases\n"
           "  (replace 'unpack\n"
           "    " go-unpack "))\n")
   go-unpack)
  (muyu-test-format-preserves
   "go-install-license-files-phase/gnu"
   (concat "(modify-phases %standard-phases\n"
           "  (add-after 'install 'install-license\n"
           "    " license "))\n")
   license))

(muyu-test-format-equal
 "rust-crates.scm skip"
 "(define bad\n(one two\nthree))\n"
 (expand-file-name "modules/muyu/packages/rust-crates.scm"
                   default-directory))

(muyu-test-file-contains
 "protected forms declared in .dir-locals.el"
 ".dir-locals.el"
 "muyu-format-protected-form-operators")

(muyu-test-file-contains
 "with-atomic-file-replacement indentation declared"
 ".dir-locals.el"
 "with-atomic-file-replacement")

(dolist (operator '("rust-install-phase/copy"
                    "go-install-phase/copy"
                    "rust-install/copy"
                    "go-install/copy"
                    "icon-install-phase"
                    "go-unpack-phase/gnu"
                    "go-install-license-files-phase/gnu"))
  (muyu-test-file-not-contains
   (concat "format-scheme.el does not hard-code " operator)
   "scripts/format-scheme.el"
   operator))

(princ "format protection tests passed\n")
