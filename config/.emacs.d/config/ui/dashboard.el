;;; -*- lexical-binding: t; -*-
;;; dashboard.el --- Emacs Dashboard Configuration

(require 'cl-lib)

(use-package nerd-icons
  :ensure t
  :config
  (setq nerd-icons-font-family "Symbols Nerd Font"))

(defun select-random-banner ()
  (let* ((banners-dir "~/.emacs.d/config/ui/banners/")
         (files (directory-files banners-dir t "^[^.]")))
    (when files
      (nth (random (length files)) files))))

(use-package dashboard
  :ensure t
  :demand t
  :custom
  (dashboard-projects-backend 'project-el)
  (dashboard-icon-type 'nerd-icons)
  (dashboard-set-heading-icons t)
  (dashboard-set-file-icons t)
  (dashboard-center-content t)
  (dashboard-banner-logo-title "Welcome again")
  (dashboard-startup-banner "~/.emacs.d/config/ui/banners/prvrsvs.txt")
  (dashboard-footer-messages '("I code something that is similar to, but not exactly."))
  (dashboard-footer-icon
   (nerd-icons-mdicon "nf-md-coffee" :height 1.0 :v-adjust -0.05))
  (dashboard-items '((projects . 5) (recents . 5)))
  (dashboard-startupify-list
   '(dashboard-insert-newline
     dashboard-insert-newline
     dashboard-insert-banner
     dashboard-insert-newline
     dashboard-insert-banner-title
     dashboard-insert-newline
     dashboard-insert-navigator
     dashboard-insert-items
     dashboard-insert-newline
     dashboard-insert-footer
     dashboard-insert-newline
     dashboard-insert-init-info))
  (dashboard-navigator-buttons
   `(((,(nerd-icons-mdicon "nf-md-github" :height 1.1 :v-adjust 0.0)
       "Github" "Browse GitHub profile"
       (lambda (&rest _) (browse-url "https://github.com/prvrsvs")))
      (,(nerd-icons-mdicon "nf-md-cog" :height 1.1 :v-adjust 0.0)
       "Settings" "Open init.el"
       (lambda (&rest _) (find-file user-init-file))))))
  :config
  (defun my/dashboard-maybe-show ()
    (unless (buffer-file-name)
      (dashboard-refresh-buffer)
      (switch-to-buffer dashboard-buffer-name)))
  (add-hook 'after-init-hook #'my/dashboard-maybe-show)

  (set-face-attribute 'dashboard-banner-logo-title nil :height 180 :weight 'bold)
  (set-face-foreground 'dashboard-banner-logo-title "#cba6f7")

  (when (fboundp 'my/apply-matugen-colors)
    (my/apply-matugen-colors)))

(defun my/dashboard-project-name (project-path)
  (file-name-nondirectory (directory-file-name project-path)))

(advice-add 'dashboard-insert-projects :around
            (lambda (orig-fun &rest args)
              (cl-letf (((symbol-function 'abbreviate-file-name) #'my/dashboard-project-name))
                (apply orig-fun args))))

(provide 'dashboard)
;;; dashboard.el ends here
