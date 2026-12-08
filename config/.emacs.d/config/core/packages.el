;;; -*- lexical-binding: t; -*-
;; -------------------- Package --------------------

(require 'package)

(setq package-archives
      '(("gnu"   . "https://elpa.gnu.org/packages/")
	("nongnu" . "https://elpa.nongnu.org/nongnu/")
        ("melpa" . "https://melpa.org/packages/")))

(require 'use-package)
(provide 'packages)
