;; -*- lexical-binding: t; -*-

;; 1. Pausar el Garbage Collector y handlers de archivos durante el arranque
(setq gc-cons-threshold most-positive-fixnum)
(defvar my/default-file-name-handler-alist file-name-handler-alist)
(setq file-name-handler-alist nil)

(add-hook 'emacs-startup-hook
          (lambda ()
            (setq gc-cons-threshold (* 16 1024 1024))
            (setq file-name-handler-alist my/default-file-name-handler-alist)))

;; 2. Evitar que Emacs inicialice barras de interfaz desde antes de crear el frame
(push '(menu-bar-lines . 0) default-frame-alist)
(push '(tool-bar-lines . 0) default-frame-alist)
(push '(vertical-scroll-bars) default-frame-alist)
