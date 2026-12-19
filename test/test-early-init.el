;;; test/test-early-init.el --- Tests for early-init -*-

;; This file is part of my Emacs configuration

;;; Code:

;; In batch mode the tests run before `emacs-startup-hook', so the hook is
;; run explicitly to observe the threshold of an interactive session.
(ert-deftest test/gc-threshold-restored-after-startup ()
  "Garbage collection is re-enabled once startup is over"
  (let ((gc-cons-threshold gc-cons-threshold))
    (run-hooks 'emacs-startup-hook)
    (should (< gc-cons-threshold most-positive-fixnum))))

;; Snapshot `native-comp-eln-load-path' as early-init left it: by the time
;; the tests run, `ert-run-tests-batch-and-exit' has replaced its first
;; element with a temporary directory.
(defvar test--eln-load-path-after-early-init
  (copy-sequence (bound-and-true-p native-comp-eln-load-path)))

(ert-deftest test/eln-cache-redirected-keeping-system-dir ()
  "The user eln-cache moves under .eln-cache/ and the system one stays"
  (skip-unless (native-comp-available-p))
  (should (equal (car test--eln-load-path-after-early-init)
                 (expand-file-name ".eln-cache/" user-emacs-directory)))
  (should (cdr test--eln-load-path-after-early-init)))

(provide 'test-early-init)

;;; test/test-early-init.el ends here
