;;; emacs-colors.el --- Generado por Matugen -*- lexical-binding: t; -*-

(set-face-attribute 'default nil :foreground "{{colors.on_surface.default.hex}}")
(set-face-attribute 'cursor nil :background "{{colors.primary.default.hex}}")
(set-face-attribute 'mode-line nil :foreground "{{colors.primary.default.hex}}" :overline "{{colors.outline_variant.default.hex}}")
(when (facep 'mode-line-active)
  (set-face-attribute 'mode-line-active nil :foreground "{{colors.primary.default.hex}}" :overline "{{colors.outline_variant.default.hex}}"))
(set-face-attribute 'mode-line-inactive nil :foreground "{{colors.outline.default.hex}}" :overline "{{colors.surface_container.default.hex}}")
(set-face-attribute 'line-number-current-line nil :foreground "{{colors.primary.default.hex}}" :weight 'bold)
(set-face-attribute 'region nil :foreground "{{colors.primary.default.hex}}" :underline t)
(set-face-attribute 'font-lock-keyword-face nil :foreground "{{colors.primary.default.hex}}" :weight 'bold)
(set-face-attribute 'font-lock-function-name-face nil :foreground "{{colors.tertiary.default.hex}}")
(set-face-attribute 'font-lock-string-face nil :foreground "{{colors.secondary.default.hex}}")
(set-face-attribute 'font-lock-type-face nil :foreground "{{colors.primary_fixed_dim.default.hex}}")

;; Dashboard
(when (facep 'dashboard-banner-logo-title)
  (set-face-attribute 'dashboard-banner-logo-title nil
                      :foreground "{{colors.primary.default.hex}}"
                      :weight 'bold))
