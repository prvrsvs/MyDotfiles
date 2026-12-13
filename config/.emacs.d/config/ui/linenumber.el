;;; -*- lexical-binding: t; -*-

;; Mostrar números de línea
(global-display-line-numbers-mode 1)

;; No mostrar números en buffers que no los necesitan
(dolist (mode '(term-mode-hook
		eshell-mode-hook
		shell-mode-hook
		vterm-mode-hook
		treemacs-mode-hook))
  (add-hook mode
	    (lambda ()
	      (display-line-numbers-mode -1))))

;; Reserva siempre 4 columnas (ej. " 100 ") para que el texto nunca salte al llegar a 100 o 1000
(setq-default display-line-numbers-width 4)
;; Evita que el margen vuelva a encogerse si subes o borras líneas
(setq-default display-line-numbers-grow-only t)

;; Estilo de los números de línea (blanco inactivo, morado activo, fondo blur)
(defun my/style-line-numbers (&optional frame)
  (let ((f (or frame (selected-frame))))
    (dolist (target (list nil f))
      (when (facep 'line-number)
	(set-face-attribute 'line-number target
			    :foreground "#cdd6f4"
			    :background (if (display-graphic-p f) :unspecified "unspecified-bg")
			    :weight 'normal))
      (when (facep 'line-number-current-line)
	(set-face-attribute 'line-number-current-line target
			    :foreground "#cba6f7"
			    :background (if (display-graphic-p f) :unspecified "unspecified-bg")
			    :weight 'bold)))))

(add-hook 'window-setup-hook #'my/style-line-numbers)
(add-hook 'after-make-frame-functions #'my/style-line-numbers)
(add-hook 'enable-theme-functions (lambda (_) (my/style-line-numbers)))

(my/style-line-numbers)

(provide 'linenumber)
