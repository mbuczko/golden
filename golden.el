;;; golden.el --- Automatic sizing of windows according to the golden ratio -*- lexical-binding: t -*-

;; Copyright (C) 2012 Roman Gonzalez
;; Copyright (C) 2020 Walter Lewis

;; Author: Roman Gonzalez <romanandreg@gmail.com>
;;   Walter Lewis <wklew@mailbox.org>
;; Created: 23 Dec 2020
;; Keywords: frames
;; URL: https://git.sr.ht/~wklew/golden

;; This file is not part of GNU Emacs

;; This file is free software (MIT License)

;;; Code:

(defgroup golden nil
  "Automatically resize windows according to the golden ratio."
  :group 'windows)

(defcustom golden-inhibit-predicates nil
  "Functions checking whether to inhibit resizing for a buffer.
Each function is called with no arguments in every new buffer in
which `global-golden-mode' might be enabled.  Don't enable
automatic resizing if any function returns nil."
  :group 'golden
  :type 'hook)

;;;###autoload
(define-minor-mode golden-mode
  "Automatic window resizing according to the golden ratio."
  :lighter " Golden"
  (if golden-mode (golden--init) (golden--quit)))

;;;###autoload
(define-globalized-minor-mode global-golden-mode golden-mode golden--maybe-init
  :group 'golden
  (unless global-golden-mode
    (golden--quit)))

;;;###autoload
(defun golden-resize (&optional window)
  "Resizes WINDOW as long as it's the current window."
  (interactive (list (selected-window)))
  (when (eq window (selected-window))
    (when (and (not (one-window-p))
               (not (window-minibuffer-p)))
      (balance-windows)
      (enlarge-window (- (golden--scale (frame-height))
                         (window-height)))
      (enlarge-window (- (golden--scale (frame-width))
                         (window-width))
                      t))))

(defun golden--init ()
  (add-hook 'window-selection-change-functions #'golden-resize nil t)
  (golden-resize))

(defun golden--quit ()
  (remove-hook 'window-selection-change-functions #'golden-resize t))

(defun golden--maybe-init ()
  (unless (or (minibufferp)
              (seq-reduce (lambda (p pred) (or p (funcall pred)))
                          golden-inhibit-predicates
                          nil))
    (golden--init)))

(defun golden--scale (x)
  (floor (/ x 1.618)))

(provide 'golden)

;;; golden.el ends here
