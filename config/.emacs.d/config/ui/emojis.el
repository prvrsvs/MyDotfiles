;;; emojis.el --- Terminal emoji character width alignment -*- lexical-binding: t; -*-

(unless (display-graphic-p)
  (setq-default cjk-ambiguous-width 1)
  ;; Anula el ancho de los Variation Selectors (U+FE00..U+FE0F) y modificadores de tono de piel
  (set-char-table-range char-width-table '(#xFE00 . #xFE0F) 0)
  (set-char-table-range char-width-table '(#x1F3FB . #x1F3FF) 0)
  ;; Fuerza ancho de 2 celdas para todos los bloques principales de emojis
  (dolist (range '((#x2300 . #x23FF)    ; Misc Technical (⌚, ⏰, ⌨️)
                   (#x2600 . #x26FF)    ; Misc Symbols (☀️, ⚡, ⚙️)
                   (#x2700 . #x27BF)    ; Dingbats (✨, ✅, ✂️)
                   (#x2B00 . #x2BFF)    ; Misc Symbols and Arrows (⭐, ⬅️)
                   (#x1F000 . #x1FAFF))) ; Emojis modernos, banderas y pictografías (🚀, 🛠️, 📁)
    (set-char-table-range char-width-table range 2)))

(provide 'emojis)
;;; emojis.el ends here
