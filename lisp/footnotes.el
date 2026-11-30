;;; footnotes.el --- footnote settings -*- lexical-binding: t; -*-
(with-eval-after-load 'org
  (setq org-footnote-section "Footnotes"
        org-footnote-define-inline nil
        ;; Renumber fn:N labels and sort definitions after every insert or
        ;; delete, as `C-u C-c C-x f S' would. Costs ~863 ms per insertion on
        ;; the 407 KB sefer (measured); chosen anyway, by request.
        org-footnote-auto-adjust t))
