;;; mariana-theme.el --- Sublime Text's Mariana dark color theme -*- lexical-binding: t; -*-

;; Copyright (C) 2026 Daniel Freire

;; Author: Daniel Freire <https://daniel-freire.com>
;; URL: https://github.com/danielfreire-dev/Yet-Another-Sublime-Theme
;; Version: 1.1.0
;; Package-Requires: ((emacs "27.1"))
;; Keywords: faces theme

;; This program is free software; you can redistribute it and/or modify
;; it under the terms of the GNU General Public License as published by
;; the Free Software Foundation, either version 3 of the License, or
;; (at your option) any later version.

;; This program is distributed in the hope that it will be useful,
;; but WITHOUT ANY WARRANTY; without even the implied warranty of
;; MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
;; GNU General Public License for more details.

;; You should have received a copy of the GNU General Public License
;; along with this program.  If not, see <https://www.gnu.org/licenses/>.

;;; Commentary:

;; A faithful Emacs port of Sublime Text's Mariana dark color scheme,
;; derived directly from `themes/Mariana-color-theme.json' (v1.1.0).
;; Translucent editor overlays from the VS Code theme are pre-blended
;; against the main editor background (#303841).

;;; Code:

(deftheme mariana
  "A dark color theme reproducing Sublime Text's Mariana color scheme.")

(let ((class '((class color) (min-colors 89)))
      ;; Core surfaces
      (bg                 "#303841")
      (bg-alt             "#282F37")
      (bg-dark            "#242A31")
      (fg                 "#D8DEE9")
      (white              "#FFFFFF")
      (fg-invalid         "#F7F7F7")
      (comment            "#A6ACB9")
      (slate              "#647382")
      (border             "#45505B")

      ;; Blended overlays over #303841
      (hl-line            "#3A444E")
      (selection          "#4D5864")
      (selection-dim      "#45505B")
      (hover              "#404A55")
      (find-match         "#81714E")
      (find-highlight     "#585547")
      (paren-bg           "#36484F")
      (diff-add-refine    "#394D55")
      (diff-add-line      "#36454E")
      (diff-rem-refine    "#474048")
      (diff-rem-line      "#3E3D45")
      (markup-raw         "#3B444E")
      (markup-raw-inline  "#3E4852")

      ;; Mariana accents
      (red                "#EC5F66")
      (red-orange         "#F97B58")
      (orange             "#F9AE58")
      (orange-dark        "#EE932B")
      (yellow             "#FAC761")
      (green              "#99C794")
      (teal               "#5FB4B4")
      (blue               "#6699CC")
      (blue-focus         "#5C99D6")
      (purple             "#C695C6"))

  (custom-theme-set-faces
   'mariana

   ;; Core UI
   `(default ((,class (:background ,bg :foreground ,fg))))
   `(cursor ((,class (:background ,orange))))
   `(region ((,class (:background ,selection :extend t))))
   `(secondary-selection ((,class (:background ,selection-dim :extend t))))
   `(highlight ((,class (:background ,hover))))
   `(hl-line ((,class (:background ,hl-line :extend t))))
   `(fringe ((,class (:background ,bg :foreground ,slate))))
   `(vertical-border ((,class (:foreground ,border))))
   `(window-divider ((,class (:foreground ,border))))
   `(window-divider-first-pixel ((,class (:foreground ,border))))
   `(window-divider-last-pixel ((,class (:foreground ,border))))
   `(shadow ((,class (:foreground ,comment))))
   `(minibuffer-prompt ((,class (:foreground ,blue-focus :weight bold))))
   `(link ((,class (:foreground ,blue :underline t))))
   `(link-visited ((,class (:foreground ,purple :underline t))))
   `(button ((,class (:foreground ,blue :underline t))))
   `(match ((,class (:background ,find-match :foreground ,white :weight bold))))
   `(isearch ((,class (:background ,find-match :foreground ,white :weight bold))))
   `(isearch-fail ((,class (:background ,red :foreground ,fg-invalid))))
   `(lazy-highlight ((,class (:background ,find-highlight :foreground ,fg))))
   `(trailing-whitespace ((,class (:background ,red :foreground ,fg-invalid))))
   `(escape-glyph ((,class (:foreground ,teal))))
   `(homoglyph ((,class (:foreground ,orange))))
   `(nobreak-space ((,class (:foreground ,slate :underline t))))
   `(error ((,class (:foreground ,red :weight bold))))
   `(warning ((,class (:foreground ,yellow :weight bold))))
   `(success ((,class (:foreground ,green :weight bold))))
   `(tooltip ((,class (:background ,bg-alt :foreground ,fg))))
   `(child-frame-border ((,class (:background ,border))))
   `(header-line ((,class (:background ,bg-alt :foreground ,fg :box nil))))

   ;; Mode line
   `(mode-line ((,class (:background ,bg-dark :foreground ,fg :box (:line-width 1 :color ,border)))))
   `(mode-line-inactive ((,class (:background ,bg-dark :foreground ,comment :box (:line-width 1 :color ,bg-alt)))))
   `(mode-line-buffer-id ((,class (:foreground ,white :weight bold))))
   `(mode-line-highlight ((,class (:background ,hover :box nil))))
   `(mode-line-emphasis ((,class (:foreground ,orange :weight bold))))

   ;; Line numbers & whitespace
   `(line-number ((,class (:background ,bg :foreground ,comment))))
   `(line-number-current-line ((,class (:background ,hl-line :foreground ,fg :weight bold))))
   `(whitespace-space ((,class (:foreground ,slate))))
   `(whitespace-tab ((,class (:foreground ,slate))))
   `(whitespace-newline ((,class (:foreground ,slate))))
   `(whitespace-trailing ((,class (:background ,red :foreground ,fg-invalid))))
   `(whitespace-indentation ((,class (:foreground ,slate))))
   `(whitespace-line ((,class (:background ,diff-rem-line))))

   ;; Tab bar & tab line
   `(tab-bar ((,class (:background ,bg-alt :foreground ,comment))))
   `(tab-bar-tab ((,class (:background ,bg :foreground ,fg :weight bold))))
   `(tab-bar-tab-inactive ((,class (:background ,bg-alt :foreground ,comment))))
   `(tab-line ((,class (:background ,bg-alt :foreground ,comment))))
   `(tab-line-tab ((,class (:background ,bg-alt :foreground ,comment))))
   `(tab-line-tab-current ((,class (:background ,bg :foreground ,fg :weight bold))))
   `(tab-line-tab-inactive ((,class (:background ,bg-alt :foreground ,comment))))
   `(tab-line-highlight ((,class (:background ,hover :foreground ,fg))))

   ;; Font Lock (classic & Emacs 29+ tree-sitter faces)
   `(font-lock-bracket-face ((,class (:foreground ,white))))
   `(font-lock-builtin-face ((,class (:foreground ,blue :slant italic))))
   `(font-lock-comment-delimiter-face ((,class (:foreground ,comment))))
   `(font-lock-comment-face ((,class (:foreground ,comment))))
   `(font-lock-constant-face ((,class (:foreground ,purple))))
   `(font-lock-delimiter-face ((,class (:foreground ,comment))))
   `(font-lock-doc-face ((,class (:foreground ,comment))))
   `(font-lock-doc-markup-face ((,class (:foreground ,purple))))
   `(font-lock-escape-face ((,class (:foreground ,teal))))
   `(font-lock-function-call-face ((,class (:foreground ,blue))))
   `(font-lock-function-name-face ((,class (:foreground ,teal))))
   `(font-lock-keyword-face ((,class (:foreground ,purple))))
   `(font-lock-misc-punctuation-face ((,class (:foreground ,teal))))
   `(font-lock-negation-char-face ((,class (:foreground ,red-orange))))
   `(font-lock-number-face ((,class (:foreground ,orange))))
   `(font-lock-operator-face ((,class (:foreground ,red-orange))))
   `(font-lock-preprocessor-face ((,class (:foreground ,purple))))
   `(font-lock-property-name-face ((,class (:foreground ,fg))))
   `(font-lock-property-use-face ((,class (:foreground ,fg))))
   `(font-lock-punctuation-face ((,class (:foreground ,comment))))
   `(font-lock-regexp-face ((,class (:foreground ,teal))))
   `(font-lock-regexp-grouping-backslash ((,class (:foreground ,teal :weight bold))))
   `(font-lock-regexp-grouping-construct ((,class (:foreground ,teal :weight bold))))
   `(font-lock-string-face ((,class (:foreground ,green))))
   `(font-lock-type-face ((,class (:foreground ,orange))))
   `(font-lock-variable-name-face ((,class (:foreground ,fg))))
   `(font-lock-variable-use-face ((,class (:foreground ,fg))))
   `(font-lock-warning-face ((,class (:background ,orange-dark :foreground ,fg-invalid))))

   ;; Parentheses & rainbow delimiters
   `(show-paren-match ((,class (:background ,paren-bg :foreground ,white :box (:line-width -1 :color ,orange)))))
   `(show-paren-mismatch ((,class (:background ,red :foreground ,fg-invalid :weight bold))))
   `(rainbow-delimiters-depth-1-face ((,class (:foreground ,fg))))
   `(rainbow-delimiters-depth-2-face ((,class (:foreground ,purple))))
   `(rainbow-delimiters-depth-3-face ((,class (:foreground ,green))))
   `(rainbow-delimiters-depth-4-face ((,class (:foreground ,yellow))))
   `(rainbow-delimiters-depth-5-face ((,class (:foreground ,orange))))
   `(rainbow-delimiters-depth-6-face ((,class (:foreground ,teal))))
   `(rainbow-delimiters-depth-7-face ((,class (:foreground ,blue))))
   `(rainbow-delimiters-unmatched-face ((,class (:background ,red :foreground ,fg-invalid))))

   ;; Diagnostics (Flymake & Flycheck)
   `(flymake-error ((,class (:underline (:style wave :color ,red)))))
   `(flymake-warning ((,class (:underline (:style wave :color ,yellow)))))
   `(flymake-note ((,class (:underline (:style wave :color ,blue)))))
   `(flycheck-error ((,class (:underline (:style wave :color ,red)))))
   `(flycheck-warning ((,class (:underline (:style wave :color ,yellow)))))
   `(flycheck-info ((,class (:underline (:style wave :color ,blue)))))

   ;; Diff & version control
   `(diff-added ((,class (:background ,diff-add-line :foreground ,green :extend t))))
   `(diff-removed ((,class (:background ,diff-rem-line :foreground ,red :extend t))))
   `(diff-changed ((,class (:foreground ,orange))))
   `(diff-refine-added ((,class (:background ,diff-add-refine :foreground ,green))))
   `(diff-refine-removed ((,class (:background ,diff-rem-refine :foreground ,red))))
   `(diff-refine-changed ((,class (:background ,find-highlight :foreground ,orange))))
   `(diff-header ((,class (:foreground ,purple))))
   `(diff-file-header ((,class (:foreground ,purple :weight bold))))
   `(diff-hunk-header ((,class (:background ,bg-alt :foreground ,purple))))
   `(diff-context ((,class (:foreground ,comment))))
   `(diff-hl-insert ((,class (:background ,green :foreground ,green))))
   `(diff-hl-delete ((,class (:background ,red :foreground ,red))))
   `(diff-hl-change ((,class (:background ,orange :foreground ,orange))))
   `(magit-section-heading ((,class (:foreground ,orange :weight bold))))
   `(magit-branch-local ((,class (:foreground ,teal))))
   `(magit-branch-remote ((,class (:foreground ,green))))
   `(magit-diff-added ((,class (:background ,diff-add-line :foreground ,green :extend t))))
   `(magit-diff-added-highlight ((,class (:background ,diff-add-refine :foreground ,green :extend t))))
   `(magit-diff-removed ((,class (:background ,diff-rem-line :foreground ,red :extend t))))
   `(magit-diff-removed-highlight ((,class (:background ,diff-rem-refine :foreground ,red :extend t))))
   `(magit-diff-context ((,class (:foreground ,comment :extend t))))
   `(magit-diff-context-highlight ((,class (:background ,hl-line :foreground ,fg :extend t))))
   `(magit-diff-hunk-heading ((,class (:background ,bg-alt :foreground ,purple :extend t))))
   `(magit-diff-hunk-heading-highlight ((,class (:background ,hover :foreground ,purple :extend t))))

   ;; Markdown
   `(markdown-header-face ((,class (:weight bold))))
   `(markdown-header-face-1 ((,class (:foreground ,red :weight bold))))
   `(markdown-header-face-2 ((,class (:foreground ,red-orange :weight bold))))
   `(markdown-header-face-3 ((,class (:foreground ,orange :weight bold))))
   `(markdown-header-face-4 ((,class (:foreground ,yellow :weight bold))))
   `(markdown-header-face-5 ((,class (:foreground ,green :weight bold))))
   `(markdown-header-face-6 ((,class (:foreground ,teal :weight bold))))
   `(markdown-header-delimiter-face ((,class (:foreground ,red-orange))))
   `(markdown-bold-face ((,class (:weight bold))))
   `(markdown-italic-face ((,class (:slant italic))))
   `(markdown-inline-code-face ((,class (:background ,markup-raw-inline :foreground ,fg))))
   `(markdown-code-face ((,class (:background ,markup-raw :extend t))))
   `(markdown-pre-face ((,class (:background ,markup-raw :foreground ,fg))))
   `(markdown-link-face ((,class (:foreground ,blue))))
   `(markdown-url-face ((,class (:foreground ,blue :underline t))))
   `(markdown-blockquote-face ((,class (:foreground ,orange :slant italic))))
   `(markdown-list-face ((,class (:foreground ,orange))))

   ;; Org mode
   `(org-document-title ((,class (:foreground ,red :weight bold))))
   `(org-document-info ((,class (:foreground ,blue))))
   `(org-level-1 ((,class (:foreground ,red :weight bold))))
   `(org-level-2 ((,class (:foreground ,red-orange :weight bold))))
   `(org-level-3 ((,class (:foreground ,orange :weight bold))))
   `(org-level-4 ((,class (:foreground ,yellow :weight bold))))
   `(org-level-5 ((,class (:foreground ,green :weight bold))))
   `(org-level-6 ((,class (:foreground ,teal :weight bold))))
   `(org-code ((,class (:background ,markup-raw-inline :foreground ,fg))))
   `(org-verbatim ((,class (:background ,markup-raw-inline :foreground ,green))))
   `(org-block ((,class (:background ,markup-raw :extend t))))
   `(org-block-begin-line ((,class (:background ,bg-alt :foreground ,comment :extend t))))
   `(org-block-end-line ((,class (:background ,bg-alt :foreground ,comment :extend t))))
   `(org-link ((,class (:foreground ,blue :underline t))))
   `(org-quote ((,class (:foreground ,comment :slant italic))))
   `(org-todo ((,class (:foreground ,red :weight bold))))
   `(org-done ((,class (:foreground ,green :weight bold))))
   `(org-date ((,class (:foreground ,teal :underline t))))

   ;; Web, Shell, CSS, JS, JSON, YAML
   `(web-mode-html-tag-face ((,class (:foreground ,red))))
   `(web-mode-html-tag-bracket-face ((,class (:foreground ,teal))))
   `(web-mode-html-attr-name-face ((,class (:foreground ,purple))))
   `(web-mode-html-attr-value-face ((,class (:foreground ,green))))
   `(sh-quoted-exec ((,class (:foreground ,teal))))
   `(sh-heredoc ((,class (:foreground ,green))))
   `(css-property ((,class (:foreground ,fg))))
   `(css-selector ((,class (:foreground ,red))))
   `(js2-function-param ((,class (:foreground ,orange))))
   `(js2-object-property ((,class (:foreground ,fg))))
   `(js2-error ((,class (:underline (:style wave :color ,red)))))
   `(js2-warning ((,class (:underline (:style wave :color ,yellow)))))
   `(json-mode-object-key-face ((,class (:foreground ,teal))))
   `(yaml-tab-face ((,class (:background ,red :foreground ,fg-invalid))))

   ;; Dired
   `(dired-directory ((,class (:foreground ,blue :weight bold))))
   `(dired-symlink ((,class (:foreground ,teal :slant italic))))
   `(dired-flagged ((,class (:foreground ,red :weight bold))))
   `(dired-marked ((,class (:foreground ,orange :weight bold))))
   `(dired-header ((,class (:foreground ,orange :weight bold))))

   ;; Completion (built-in, Orderless, Vertico, Corfu, Company)
   `(completions-common-part ((,class (:foreground ,blue-focus :weight bold))))
   `(completions-first-difference ((,class (:foreground ,orange :weight bold))))
   `(orderless-match-face-0 ((,class (:foreground ,blue-focus :weight bold))))
   `(orderless-match-face-1 ((,class (:foreground ,purple :weight bold))))
   `(orderless-match-face-2 ((,class (:foreground ,green :weight bold))))
   `(orderless-match-face-3 ((,class (:foreground ,orange :weight bold))))
   `(vertico-current ((,class (:background ,selection :extend t))))
   `(corfu-default ((,class (:background ,bg-alt :foreground ,fg))))
   `(corfu-current ((,class (:background ,selection :foreground ,fg))))
   `(corfu-border ((,class (:background ,border))))
   `(company-tooltip ((,class (:background ,bg-alt :foreground ,fg))))
   `(company-tooltip-selection ((,class (:background ,selection :foreground ,fg))))
   `(company-tooltip-common ((,class (:foreground ,blue-focus :weight bold))))
   `(company-tooltip-annotation ((,class (:foreground ,comment))))

   ;; ANSI terminal colors (Emacs 28+ ansi-color & term)
   `(ansi-color-black ((,class (:background ,bg :foreground ,bg))))
   `(ansi-color-red ((,class (:background ,red :foreground ,red))))
   `(ansi-color-green ((,class (:background ,green :foreground ,green))))
   `(ansi-color-yellow ((,class (:background ,yellow :foreground ,yellow))))
   `(ansi-color-blue ((,class (:background ,blue :foreground ,blue))))
   `(ansi-color-magenta ((,class (:background ,purple :foreground ,purple))))
   `(ansi-color-cyan ((,class (:background ,teal :foreground ,teal))))
   `(ansi-color-white ((,class (:background ,fg :foreground ,fg))))
   `(ansi-color-bright-black ((,class (:background ,slate :foreground ,slate))))
   `(ansi-color-bright-red ((,class (:background ,red :foreground ,red))))
   `(ansi-color-bright-green ((,class (:background ,green :foreground ,green))))
   `(ansi-color-bright-yellow ((,class (:background ,yellow :foreground ,yellow))))
   `(ansi-color-bright-blue ((,class (:background ,blue :foreground ,blue))))
   `(ansi-color-bright-magenta ((,class (:background ,purple :foreground ,purple))))
   `(ansi-color-bright-cyan ((,class (:background ,teal :foreground ,teal))))
   `(ansi-color-bright-white ((,class (:background ,white :foreground ,white))))
   `(term-color-black ((,class (:background ,bg :foreground ,bg))))
   `(term-color-red ((,class (:background ,red :foreground ,red))))
   `(term-color-green ((,class (:background ,green :foreground ,green))))
   `(term-color-yellow ((,class (:background ,yellow :foreground ,yellow))))
   `(term-color-blue ((,class (:background ,blue :foreground ,blue))))
   `(term-color-magenta ((,class (:background ,purple :foreground ,purple))))
   `(term-color-cyan ((,class (:background ,teal :foreground ,teal))))
   `(term-color-white ((,class (:background ,fg :foreground ,fg)))))

  (custom-theme-set-variables
   'mariana
   `(ansi-color-names-vector
     [,bg ,red ,green ,yellow ,blue ,purple ,teal ,fg])))

;;;###autoload
(when load-file-name
  (add-to-list 'custom-theme-load-path
               (file-name-as-directory (file-name-directory load-file-name))))

(provide-theme 'mariana)

;;; mariana-theme.el ends here
