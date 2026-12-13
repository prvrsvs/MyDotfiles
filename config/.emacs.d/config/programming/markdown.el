;;; markdown.el --- Markdown configuration -*- lexical-binding: t; -*-

(use-package markdown-mode
  :ensure t
  :mode ("\\.md\\'" . markdown-mode)
  :init
  ;; Desactiva el ocultamiento dinámico de sintaxis (principal causa de desincronización)
  (setq markdown-hide-markup nil)
  (setq markdown-hide-urls nil)
  ;; Evita viñetas Unicode de doble ancho y escalado de encabezados en terminal
  (setq markdown-list-item-bullets '("-" "*" "+"))
  (setq markdown-header-scaling nil)
  :hook
  (markdown-mode . (lambda ()
                     ;; Evita conflictos con el salto de línea suave y el cursor en TTY
                     (visual-line-mode -1)
                     (setq-local truncate-lines t))))

(provide 'markdown)
;;; markdown.el ends here
