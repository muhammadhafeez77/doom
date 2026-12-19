;;; $DOOMDIR/config.el -*- lexical-binding: t; -*-

;; Place your private configuration here! Remember, you do not need to run 'doom
;; sync' after modifying this file!


;; Some functionality uses this to identify you, e.g. GPG configuration, email
;; clients, file templates and snippets. It is optional.
;; (setq user-full-name "John Doe"
;;       user-mail-address "john@doe.com")

;; Doom exposes five (optional) variables for controlling fonts in Doom:
;;
;; - `doom-font' -- the primary font to use
;; - `doom-variable-pitch-font' -- a non-monospace font (where applicable)
;; - `doom-big-font' -- used for `doom-big-font-mode'; use this for
;;   presentations or streaming.
;; - `doom-symbol-font' -- for symbols
;; - `doom-serif-font' -- for the `fixed-pitch-serif' face
;;
;; See 'C-h v doom-font' for documentation and more examples of what they
;; accept. For example:
;;
;;(setq doom-font (font-spec :family "Fira Code" :size 12 :weight 'semi-light)
;;      doom-variable-pitch-font (font-spec :family "Fira Sans" :size 13))
(setq doom-font (font-spec :family "monospace" :size 16))

;; If you or Emacs can't find your font, use 'M-x describe-font' to look them
;; up, `M-x eval-region' to execute elisp code, and 'M-x doom/reload-font' to
;; refresh your font settings. If Emacs still can't find your font, it likely
;; wasn't installed correctly. Font issues are rarely Doom issues!

;; There are two ways to load a theme. Both assume the theme is installed and
;; available. You can either set `doom-theme' or manually load a theme with the
;; `load-theme' function. This is the default:
(setq doom-theme 'doom-one)
(custom-set-faces!
  ;; Core Background, Foreground, and Cursor
  '(default :background "#15141b" :foreground "#edecee")
  '(hl-line :background "#1c1b22")
  '(region :background "#3d375e7f" :extend t)
  '(cursor :background "#a277ff")
  '(fringe :background "#15141b" :foreground "#6d6d6d")
  '(vertical-border :foreground "#1c1b22")

  ;; Line Numbers
  '(line-number :background "#15141b" :foreground "#6d6d6d")
  '(line-number-current-line :background "#15141b" :foreground "#a277ff" :bold t)

  ;; Syntax Highlighting (Official Aura Dark Palette)
  '(font-lock-keyword-face :foreground "#a277ff" :bold t)       ; Purple
  '(font-lock-builtin-face :foreground "#a277ff")               ; Purple
  '(font-lock-function-name-face :foreground "#ffca85")         ; Orange
  '(font-lock-string-face :foreground "#61ffca")                ; Green/Teal
  '(font-lock-variable-name-face :foreground "#f694ff")         ; Pink
  '(font-lock-type-face :foreground "#82e2ff")                  ; Blue
  '(font-lock-constant-face :foreground "#61ffca")              ; Green/Teal
  '(font-lock-comment-face :foreground "#6d6d6d" :italic t)     ; Gray
  '(font-lock-doc-face :foreground "#6d6d6d" :italic t)         ; Gray
  '(font-lock-warning-face :foreground "#ffca85" :bold t)       ; Orange
  '(error :foreground "#ff6767" :bold t)                        ; Red

  ;; Modeline and Minibuffer
  '(mode-line :background "#110f18" :foreground "#edecee")
  '(mode-line-inactive :background "#15141b" :foreground "#6d6d6d")
  '(minibuffer-prompt :foreground "#a277ff" :bold t)

  ;; Parentheses and Search
  '(show-paren-match :background "#3d375e" :foreground "#61ffca" :bold t)
  '(isearch :background "#a277ff" :foreground "#15141b" :bold t)
  '(lazy-highlight :background "#3d375e" :foreground "#edecee"))

;; Specify both a dark and light theme, like so and Doom will choose which one
;; to load based on your system light/dark setting:
;;
;;   (setq doom-theme '(doom-one   . doom-one-light))   ; (DARK . LIGHT)
;;
;; If you want more pro-active theme switching based on OS light/dark mode, look
;; up the `auto-dark' package.

;; This determines the style of line numbers in effect. If set to `nil', line
;; numbers are disabled. For relative line numbers, set this to `relative'.
;;(setq display-line-numbers-type 't)
;;(setq display-line-numbers-type 'relative)
;; 1. Enable relative line numbers reliably across all code/text buffers
(setq display-line-numbers-type 'relative)
(add-hook! '(prog-mode-hook text-mode-hook conf-mode-hook)
  (setq-local display-line-numbers 'relative))

;; 2. VS Code-style active line highlight (Background + Border + Bold Text)
(custom-set-faces!
  ;; Active line: dark purple-gray background, Aura purple box border, bold text
  '(hl-line :background "#21202e"
            :box (:line-width (-1 . -1) :color "#a277ff")
            :weight bold
            :extend t)

  ;; Keep line numbers aligned and bold on the active line
  '(line-number :background "#15141b" :foreground "#6d6d6d")
  '(line-number-current-line :background "#21202e" :foreground "#a277ff" :weight bold))

;; If you use `org' and don't want your org files in the default location below,
;; change `org-directory'. It must be set before org loads!
(setq org-directory "~/org/")


;; Whenever you reconfigure a package, make sure to wrap your config in an
;; `with-eval-after-load' block, otherwise Doom's defaults may override your
;; settings. E.g.
;;
;;   (with-eval-after-load 'PACKAGE
;;     (setq x y))
;;
;; The exceptions to this rule:
;;
;;   - Setting file/directory variables (like `org-directory')
;;   - Setting variables which explicitly tell you to set them before their
;;     package is loaded (see 'C-h v VARIABLE' to look them up).
;;   - Setting doom variables (which start with 'doom-' or '+').
;;
;; Here are some additional functions/macros that will help you configure Doom.
;;
;; - `load!' for loading external *.el files relative to this one
;; - `add-load-path!' for adding directories to the `load-path', relative to
;;   this file. Emacs searches the `load-path' when you load packages with
;;   `require' or `use-package'.
;; - `map!' for binding new keys
;;
;; To get information about any of these functions/macros, move the cursor over
;; the highlighted symbol at press 'K' (non-evil users must press 'C-c c k').
;; This will open documentation for it, including demos of how they are used.
;; Alternatively, use `C-h o' to look up a symbol (functions, variables, faces,
;; etc).
;;
;; You can also try 'gd' (or 'C-c c d') to jump to their definition and see how
;; they are implemented.

(after! pdf-tools
  (setq pdf-view-use-scaling nil))


;; Set transparency level (0 = fully transparent, 100 = fully opaque)
(set-frame-parameter nil 'alpha-background 90)
(add-to-list 'default-frame-alist '(alpha-background . 90))
