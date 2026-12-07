;;; kurt-mode.el --- Minimal major mode for Kurt -*- lexical-binding: t -*-
(require 'json)
(require 'subr-x) ;; for when-let

(defconst kurt-mode-directory
  (file-name-directory (or load-file-name buffer-file-name default-directory))
  "The directory of kurt-mode.el, where replacements.json is.")

(defgroup kurt nil
  "Editing Kurt proof files."
  :group 'languages)

(defcustom kurt-enable-eglot t
  "When non-nil, start Eglot automatically when the `kurt` executable is available."
  :type 'boolean
  :group 'kurt)

(defcustom kurt-lsp-command '("kurt" "--lsp")
  "Command used by Eglot to start the Kurt language server."
  :type '(repeat string)
  :group 'kurt)

(defcustom kurt-line-numbers t
  "When non-nil, show line numbers in Kurt buffers (the reasons refer to lines by number)."
  :type 'boolean
  :group 'kurt)

(define-derived-mode kurt-mode prog-mode "Kurt"
  "A minimal major mode for the Kurt language."
  ;; Comment syntax
  (setq-local comment-start ";")
  (setq-local comment-end "")
  (when kurt-line-numbers
    (display-line-numbers-mode 1))

  ;; Define keyword groups
  (defconst kurt-keywords-first
    '("var" "const" "notation" "infix" "postfix" "prefix"
      "brackets" "arity" "binder" "nested" "chain" "flat" "sym" "prop" "calc" "alias" "sort" "default" "everything" "builtin"))

  (defconst kurt-keywords-second
    '("load" "save" "use" "assume" "case" "let" "pick" "with" "show" "def" "inline" "tex" "lean" "local" "proof"
      "qed" "todo" "sandbox" "expect" "break" "breakpoint"))

  (defconst kurt-keywords-third
    '("help" "hint" "parse" "tokenize" "format" "summary" "syntax" "theory" "cert" "info" "true" "false"))

  ;; Font-lock (syntax highlighting), could use font-lock-{keyword,builtin,constant}-face
  (setq-local font-lock-defaults
              `((

                 ;; First group — keyword face
                 (,(regexp-opt kurt-keywords-first 'words) . font-lock-keyword-face)

                 ;; Second group — builtin face
                 (,(regexp-opt kurt-keywords-second 'words) . font-lock-keyword-face)

                 ;; Third group — constant face
                 (,(regexp-opt kurt-keywords-third 'words) . font-lock-constant-face)

                 ;; Strings
                 ("\"[^\"]*\"" . font-lock-string-face)

                 ;; Comments
                 (";.*$" . font-lock-comment-face)
                 ))))

(defvar kurt-replacements (make-hash-table :test #'equal)
  "Table of replacement strings like \\R → ℝ.")

(defun kurt-load-replacements ()
  "Load replacements from replacements.json."
  (let ((file (expand-file-name "replacements.json"
                                kurt-mode-directory)))
    (when (file-exists-p file)
      (let* ((json-object-type 'hash-table)
             (json (json-read-file file)))
        (setq kurt-replacements json)
        (message "✅ Loaded replacements from %s" file)))))

(defun kurt-check-and-replace ()
  "Check for \\command before point and replace it if in replacements.
Works when the user types a space or newline right after the command."
  (when (and (eq major-mode 'kurt-mode)
             (member last-command-event '(?\s ?\n)))
    (let* ((pos (point))
           (start-search (max (point-min) (- pos 50)))
           (text-before (buffer-substring-no-properties start-search pos)))
      (when (string-match "\\(\\\\[a-zA-Z]+\\)[ \n]*$" text-before)
        (let* ((match (match-string 1 text-before))
               (replacement (gethash match kurt-replacements)))
          (when replacement
            (let* ((full-match (match-string 0 text-before))
                   (start (- pos (length full-match)))
                   (end pos)
                   (trailing last-command-event))
              (delete-region start end)
              (goto-char start)
              (insert replacement)
              (when (eq trailing ?\n)
                (insert "\n"))
              (goto-char (+ start (length replacement)
                            (if (eq trailing ?\n) 1 0))))))))))

(add-hook 'kurt-mode-hook #'kurt-load-replacements)
(add-hook 'post-self-insert-hook #'kurt-check-and-replace)

(defun kurt-lsp-contact (&optional _interactive)
  "The command of the Kurt language server: `kurt-lsp-command' when Eglot starts it."
  kurt-lsp-command)

(with-eval-after-load 'eglot
  (add-to-list 'eglot-server-programs '(kurt-mode . kurt-lsp-contact)))

(defun kurt-eglot-ensure ()
  "Start the Kurt language server when automatic Eglot support is enabled."
  (when (and kurt-enable-eglot
             (executable-find (car kurt-lsp-command))
             (require 'eglot nil t))
    (eglot-ensure)))

(add-hook 'kurt-mode-hook #'kurt-eglot-ensure)

;; Automatically use kurt-mode for .kurt files
(add-to-list 'auto-mode-alist '("\\.kurt\\'" . kurt-mode))

(provide 'kurt-mode)

;;; kurt-mode.el ends here
