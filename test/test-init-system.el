(ert-deftest test/primary-selection-enabled ()
  "the primary selection is shared with the system"
  (should select-enable-primary))

(ert-deftest test/recentf-mode ()
  "recentf mode is enabled"
  (should (bound-and-true-p recentf-mode)))

(provide 'test-init-system)

;;; test/test-init-system.el ends here
