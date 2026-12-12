;; -*- lexical-binding: t; -*-

(defun my/enable-terminal-transparency (&optional frame)
  (let ((f (or frame (selected-frame))))
    (unless (display-graphic-p f)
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

        (set-face-attribute 'mode-line target :overline "#45475a")
        (when (facep 'mode-line-active)
          (set-face-attribute 'mode-line-active target :overline "#45475a"))
        (set-face-attribute 'mode-line-inactive target :overline "#313244")

        (set-face-attribute 'region target
                            :background "unspecified-bg"
                            :foreground "#f5c2e7"
                            :underline t)))))

;;-------------------- catppuccin (base) --------------------
(use-package catppuccin-theme
  :vc (:url "https://github.com/catppuccin/emacs")
  :init
  (setq catppuccin-flavor 'mocha)
  :config
  (load-theme 'catppuccin t)
  (set-face-attribute 'font-lock-comment-face nil
                      :slant 'italic
                      :foreground "gray50")
  (my/enable-terminal-transparency))

;;-------------------- matugen (colores dinámicos) --------------------
(defun my/apply-matugen-colors ()
  "Carga la paleta generada por matugen y reaplica transparencia en terminal."
  (let ((matugen-file (expand-file-name "~/.cache/matugen/emacs-colors.el")))
    (when (file-exists-p matugen-file)
      (load-file matugen-file)
      (my/enable-terminal-transparency))))

;; Aplicar colores de matugen al arrancar si ya existen
(my/apply-matugen-colors)

;; Iniciar servidor para que matugen pueda actualizar Emacs en vivo
(require 'server)
(unless (server-running-p)
  (server-start))

;; Ejecutar al abrir nuevos frames y cada vez que se cargue un tema
(add-hook 'after-make-frame-functions #'my/enable-terminal-transparency)
(add-hook 'enable-theme-functions (lambda (_) (my/enable-terminal-transparency)))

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
