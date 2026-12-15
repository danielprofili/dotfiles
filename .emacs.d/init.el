;; -*- lexical-binding: t; -*-
(org-babel-load-file "~/.emacs.d/config.org")
;; (use-package evil
;;   :ensure t
;;   ;; :pin melpa
;;   :init
;;   (setopt evil-default-state 'emacs)
;;   (setopt evil-emacs-state-modes nil)
;;   (setopt evil-insert-state-modes nil)
;;   (setopt evil-motion-state-modes nil)
;;   (setopt evil-normal-state-modes nil)
;;   :hook
;;   (change-major-mode . evil-change-to-initial-state)

;;   (after-change-major-mode
;;    . (lambda ()
;;        (when (and (bound-and-true-p evil-local-mode)
;;                   (not buffer-read-only)
;;                   (not (evil-normal-state-p)))
;;          (evil-normal-state))))
;;   :config
;;   (evil-mode +1))

(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(package-selected-packages '(evil)))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
