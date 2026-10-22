;;;; syzygies-one-word.lisp
;;;; Solves Syzygies game for highest-scoring 1-word bridge (start -> word -> target).
(declaim (optimize (speed 3) (safety 0) (debug 0)))
(require 'uiop)

(defun get-or-download-dictionary ()
  (let ((m-file "dictionaries_manifest.json"))
    (uiop:run-program '("curl" "-s" "https://syzygies.zfixler.com/data/dictionaries.json" "-o" "dictionaries_manifest.json") :ignore-error-status t)
    (let* ((content (uiop:read-file-string m-file))
           (pos (search "\"url\"" content))
           (c-pos (position #\: content :start pos))
           (q1 (position #\" content :start c-pos))
           (q2 (position #\" content :start (1+ q1)))
           (url (subseq content (1+ q1) q2))
           (local-file (concatenate 'string "syzygies_" (file-namestring url))))
      (if (probe-file local-file)
          local-file
          (progn
            (uiop:run-program (list "curl" "-s" (concatenate 'string "https://syzygies.zfixler.com" url) "-o" local-file))
            local-file)))))

(defun decode-dictionary (file-path)
  (with-open-file (stream file-path :external-format :utf-8)
    (let ((f-line (read-line stream nil nil)) (words '()) (prev ""))
      (if (string/= f-line "SYZ1")
          (progn
            (when f-line (let ((c (string-downcase (string-trim " " f-line)))) (when (>= (length c) 3) (push c words))))
            (loop for line = (read-line stream nil nil) while line
                  for c = (string-downcase (string-trim " " line))
                  when (>= (length c) 3) do (push c words))
            (nreverse words))
          (progn
            (read-line stream nil nil) (read-line stream nil nil)
            (loop for line = (read-line stream nil nil) while line
                  unless (zerop (length line))
                  do (let* ((p-len (- (char-code (char line 0)) 33))
                            (suff (subseq line 1))
                            (m-len (min p-len (length prev)))
                            (w (concatenate 'string (subseq prev 0 m-len) suff))
                            (dw (string-downcase w)))
                       (push dw words) (setq prev w)))
            (nreverse words))))))

;;; Maximal common contiguous substring rule:
;;; An overlap S cannot begin both words (i=0, j=0)
;;; and cannot end both words (i+len=len1, j+len=len2).
(declaim (inline get-legal-overlap))
(defun get-legal-overlap (w1 w2)
  (declare (optimize (speed 3) (safety 0))
           (type simple-string w1 w2))
  (let* ((len1 (length w1))
         (len2 (length w2))
         (best 0))
    (declare (type fixnum len1 len2 best))
    (loop for i of-type fixnum from 0 below len1 do
      (loop for j of-type fixnum from 0 below len2 do
        (unless (and (> i 0) (> j 0) (char= (schar w1 (1- i)) (schar w2 (1- j))))
          (let ((mlen 0))
            (declare (type fixnum mlen))
            (loop while (and (< (+ i mlen) len1)
                             (< (+ j mlen) len2)
                             (char= (schar w1 (+ i mlen))
                                    (schar w2 (+ j mlen))))
                  do (incf mlen))
            (when (and (>= mlen 3)
                       (not (and (= i 0) (= j 0)))
                       (not (and (= (+ i mlen) len1) (= (+ j mlen) len2))))
              (when (> mlen best)
                (setq best mlen)))))))
    best))

(defun solve-syzygies-one-word (dict-file start target &optional (top-n 10))
  (setq start (string-downcase (string-trim " " start))
        target (string-downcase (string-trim " " target)))
  (format t "Decoding dictionary...~%")
  (let* ((raw (decode-dictionary dict-file))
         (results nil))
    (format t "Scanning ~A words for valid bridges between ~:@(~A~) and ~:@(~A~)...~%"
            (length raw) start target)
    (dolist (w raw)
      (declare (type simple-string w))
      (when (and (string/= w start)
                 (string/= w target)
                 (>= (length w) 3)
                 (every #'alpha-char-p w))
        (let ((ov1 (get-legal-overlap start w)))
          (declare (type fixnum ov1))
          (when (>= ov1 3)
            (let ((ov2 (get-legal-overlap w target)))
              (declare (type fixnum ov2))
              (when (>= ov2 3)
                ;; Score = 100 - (1 middle word * 12) + (ov1 - 3)*3 + (ov2 - 3)*3
                (let ((score (+ 88 (* (- ov1 3) 3) (* (- ov2 3) 3))))
                  (push (list score w ov1 ov2) results))))))))
    (if (null results)
        (format t "No valid 1-word connection found between ~:@(~A~) and ~:@(~A~).~%" start target)
        (progn
          (setq results (sort results #'> :key #'car))
          (let ((display-count (min top-n (length results))))
            (format t "~%Highest Scoring 1-Word Solutions Found (~A total):~%~%" (length results))
            (loop for i from 1 to display-count
                  for (score word ov1 ov2) = (nth (1- i) results)
                  do (format t "Rank #~A Score: ~A pts | Overlaps: ~A (~:@(~A~)), ~A (~:@(~A~))~%  ~:@(~A~) -> ~:@(~A~) -> ~:@(~A~)~%~%"
                             i score
                             ov1 (subseq start 0 (min ov1 (length start)))
                             ov2 (subseq target 0 (min ov2 (length target)))
                             start word target)))))))

(let* ((args uiop:*command-line-arguments*)
       (dict (get-or-download-dictionary))
       (s (if (>= (length args) 1) (nth 0 args) "wagon"))
       (targ (if (>= (length args) 2) (nth 1 args) "tunnel")))
  (solve-syzygies-one-word dict s targ))
