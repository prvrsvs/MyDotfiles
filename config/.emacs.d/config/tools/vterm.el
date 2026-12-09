;;; -*- lexical-binding: t; -*-
;;; vterm.el --- Terminal emulator configuration

(use-package vterm
  :ensure t
  :commands (vterm vterm-other-window)
  :custom
  (vterm-shell "/bin/zsh")
  (vterm-always-compile-module t)
  (vterm-max-scrollback 10000)
  (vterm-timer-delay 0.01)
  (vterm-keymap-exceptions '("C-c" "C-x" "C-u" "C-g" "C-h" "C-l" "M-x" "M-o" "C-y" "M-y"))
  :bind
  ("C-c t" . vterm))

(provide 'vterm)
;;; vterm.el ends here
