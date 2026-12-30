;;; ui.el --- theme and fonts, nothing that costs per redisplay -*- lexical-binding: t; -*-
(defvar my/profile)

(setq modus-themes-italic-constructs t)
(load-theme 'modus-operandi t)

;; Hebrew glyphs from one fixed family, so Emacs does not search fonts per run.
;; Every profile: notes and code contain Hebrew too.
(defun my/apply-hebrew-font (&optional _frame)
  "Give Hebrew one fixed family on the default fontset.
A daemon loads this before any GUI frame exists; the first frame then
recreates the fontset and drops the mapping, so this runs again on every
new frame.  Without it Hebrew falls back to whichever font comes first."
  (set-fontset-font t 'hebrew (font-spec :family "Noto Serif Hebrew")))

(my/apply-hebrew-font)
(add-hook 'after-make-frame-functions #'my/apply-hebrew-font)
