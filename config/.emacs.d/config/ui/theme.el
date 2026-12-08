;;; -*- lexical-binding: t; -*-

;;-------------------- catppuccin --------------------
(use-package catppuccin-theme
  :vc (:url "https://github.com/bbatsov/catppuccin-emacs" :rev :newest)
  :init
  ;; Opciones disponibles: 'mocha, 'macchiato, 'frappe, 'latte
  (setq catppuccin-flavor 'mocha)
  :config
  (load-theme 'catppuccin t)

  ;; Italic color gris en comentarios (aplicado después de cargar el tema)
  (set-face-attribute 'font-lock-comment-face nil
		      :slant 'italic
		      :foreground "gray50")

  ;; Re-aplicar transparencia en terminal (-nw) para no perder el blur de Kitty
  (when (fboundp 'my/enable-terminal-transparency)
    (my/enable-terminal-transparency)))

(defun my/enable-terminal-transparency (&optional frame)
  (let ((f (or frame (selected-frame))))
    (unless (display-graphic-p f)
      ;; 1. Limpiar el fondo en el tema global (nil) y en el frame actual (f)
      (dolist (target (list nil f))
	(dolist (face '(default
			line-number
			line-number-current-line
			fringe
			mode-line
			mode-line-active
			mode-line-inactive
			region))
	  (when (facep face)
	    (set-face-attribute face target
				:background "unspecified-bg"
				:inverse-video nil
				:box nil)))

	;; Separador sutil para el mode-line sin quitar el blur
	(set-face-attribute 'mode-line target :overline "#45475a")
	(when (facep 'mode-line-active)
	  (set-face-attribute 'mode-line-active target :overline "#45475a"))
	(set-face-attribute 'mode-line-inactive target :overline "#313244")

	;; Estilo para el texto seleccionado (C-SPC) manteniendo el fondo blur
	(set-face-attribute 'region target
			    :background "unspecified-bg"
			    :foreground "#f5c2e7"
			    :underline t)))))

;; Ejecutar al iniciar, al abrir nuevos frames y cada vez que se cargue un tema
(add-hook 'window-setup-hook #'my/enable-terminal-transparency)
(add-hook 'after-make-frame-functions #'my/enable-terminal-transparency)
(add-hook 'enable-theme-functions (lambda (_) (my/enable-terminal-transparency)))

(my/enable-terminal-transparency)

;; Desactivar barras de interfaz por defecto
(menu-bar-mode -1)
(when (fboundp 'tool-bar-mode)
  (tool-bar-mode -1))
(when (fboundp 'scroll-bar-mode)
  (scroll-bar-mode -1))

;; Permitir clic y scroll del ratón dentro de Emacs en terminal (Kitty)
(unless (display-graphic-p)
  (xterm-mouse-mode 1)
  (global-set-key [mouse-4] (lambda () (interactive) (scroll-down 3)))
      (global-set-key [mouse-5] (lambda () (interactive) (scroll-up 3))))



(provide 'theme)
