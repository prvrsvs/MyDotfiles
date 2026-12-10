;;; python.el --- Configuración de Python -*- lexical-binding: t; -*-

(use-package poetry
  :ensure t
  :defer t
  :hook (python-mode . poetry-tracking-mode))

(use-package python
  :ensure nil
  :mode ("\\.py\\'" . python-mode)
  :config
  (setq python-indent-offset 4
        python-indent-guess-indent-offset t))

(use-package lsp-pyright
  :ensure t
  :defer t
  :init
  (setq lsp-pyright-diagnostic-mode "workspace")
  :hook
  (python-mode
   . (lambda ()
       (when (locate-dominating-file
              default-directory
              "pyproject.toml")
         (let ((venv
                (string-trim
                 (shell-command-to-string
                  "poetry env info -p"))))
           (setq-local
            lsp-pyright-venv-path
            (and (not (string-empty-p venv))
                 (file-directory-p venv)
                 venv)))
         (lsp-deferred)))))

(use-package toml-mode
  :ensure t
  :mode ("\\.toml\\'" . toml-mode))

(provide 'python)
;;; python.el ends here
