;;;; syzygies.lisp
(declaim (optimize (speed 3) (safety 0) (debug 0)))
(require 'uiop)
#+sb-thread (require 'sb-concurrency)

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

(defun valid-link-p (w1 w2)
  (and (string/= w1 w2)
       (>= (get-legal-overlap w1 w2) 3)))

(defun valid-chain-p (chain)
  (and (>= (length chain) 3)
       (<= (length chain) 10)
       (= (length chain) (length (remove-duplicates chain :test #'string=)))
       (loop for i from 0 below (1- (length chain))
             always (valid-link-p (nth i chain) (nth (1+ i) chain)))))

(defun calculate-path-bonus (chain)
  (let ((bonus 0))
    (declare (type fixnum bonus))
    (loop for i from 0 below (1- (length chain))
          for overlap = (get-legal-overlap (nth i chain) (nth (1+ i) chain))
          when (>= overlap 3)
          do (incf bonus (* (- overlap 3) 3)))
    bonus))

(defun calculate-chain-score (chain)
  (let* ((num-middle (- (length chain) 2))
         (cost (* num-middle 12))
         (bonus (calculate-path-bonus chain)))
    (max 0 (+ 100 (- cost) bonus))))

;; Pack 3 lowercase ascii letters into an 18-bit fixnum
(declaim (inline pack-trigram))
(defun pack-trigram (c1 c2 c3)
  (declare (type character c1 c2 c3)
           (optimize (speed 3) (safety 0)))
  (let ((v1 (- (char-code c1) 97))
        (v2 (- (char-code c2) 97))
        (v3 (- (char-code c3) 97)))
    (declare (type fixnum v1 v2 v3))
    (+ (* (+ (* v1 26) v2) 26) v3)))

;; Parallel batch worker helper
(defun parallel-map (items fn &optional (num-workers 8))
  (let ((len (length items)))
    (if (or (<= len 32) (<= num-workers 1))
        (mapcar fn items)
        (let* ((workers (min num-workers len))
               (chunk-size (ceiling len workers))
               (results (make-array workers :initial-element nil))
               (threads nil))
          (loop for w-idx of-type fixnum from 0 below workers do
            (let* ((wi w-idx)
                   (start (* wi chunk-size))
                   (end (min len (+ start chunk-size)))
                   (chunk (subseq items start end)))
              (push (sb-thread:make-thread
                     (lambda ()
                       (setf (aref results wi) (mapcar fn chunk)))
                     :name (format nil "syz-worker-~A" wi))
                    threads)))
          (dolist (th threads)
            (sb-thread:join-thread th))
          (apply #'append (coerce results 'list))))))

(defun solve-syzygies (dict-file start target)
  (setq start (string-downcase (string-trim " " start))
        target (string-downcase (string-trim " " target)))
  (format t "Decoding dictionary...~%")
  (let* ((raw (decode-dictionary dict-file))
         (v-words (make-hash-table :test 'equal)))
    (dolist (w raw)
      (when (and (>= (length w) 3) (every #'alpha-char-p w))
        (setf (gethash w v-words) t)))
    (setf (gethash start v-words) t (gethash target v-words) t)

    ;; Store words in a simple-vector for fast array indexing
    (let* ((word-count (hash-table-count v-words))
           (words-vec (make-array word-count :element-type 'simple-string :initial-element ""))
           (word-to-id (make-hash-table :test 'equal :size word-count))
           (idx 0))
      (format t "Indexing ~A words into array...~%" word-count)
      (maphash (lambda (w dummy)
                 (declare (ignore dummy))
                 (setf (aref words-vec idx) w)
                 (setf (gethash w word-to-id) idx)
                 (incf idx))
               v-words)

      ;; Sort words by length descending to prioritize long compounding words
      (format t "Sorting dictionary by length...~%")
      (setq words-vec (sort words-vec #'> :key #'length))
      (clrhash word-to-id)
      (loop for i from 0 below word-count do
        (setf (gethash (aref words-vec i) word-to-id) i))

      (let ((start-id (gethash start word-to-id))
            (target-id (gethash target word-to-id)))

        ;; Trigram index: vector of 17576 (26^3) buckets storing word indices
        (format t "Building compact trigram index...~%")
        (let ((trigram-table (make-array 17576 :initial-element nil)))
          ;; Iterate from shortest to longest so PUSH leaves longest at FRONT of bucket!
          (loop for w-idx from (1- word-count) downto 0
                for w = (aref words-vec w-idx)
                for wlen = (length w)
                do (let ((seen-tg (make-hash-table :test 'eql)))
                     (loop for k from 0 to (- wlen 3) do
                       (let ((tg (pack-trigram (schar w k)
                                               (schar w (+ k 1))
                                               (schar w (+ k 2)))))
                         (unless (gethash tg seen-tg)
                           (setf (gethash tg seen-tg) t)
                           (push w-idx (aref trigram-table tg)))))))

          ;; Pre-computed neighbor cache with thread safety
          (let ((n-cache (make-hash-table :test 'eql))
                (cache-lock (sb-thread:make-mutex :name "n-cache-lock")))
            (labels ((get-neighbors-by-id (id &optional (limit 160) (bucket-cap 100))
                       (or (sb-thread:with-mutex (cache-lock) (gethash id n-cache))
                           (let* ((w (aref words-vec id))
                                  (wlen (length w))
                                  (c-hash (make-hash-table :test 'eql)))
                             (loop for k from 0 to (- wlen 3) do
                               (let* ((tg (pack-trigram (schar w k)
                                                        (schar w (+ k 1))
                                                        (schar w (+ k 2))))
                                      (bucket (aref trigram-table tg)))
                                 (when bucket
                                   (loop for cand-id in bucket
                                         for count of-type fixnum from 1 to bucket-cap
                                         unless (= cand-id id)
                                         do (let ((cand-w (aref words-vec cand-id)))
                                              (let ((ov (get-legal-overlap w cand-w)))
                                                (when (>= ov 3)
                                                  (let ((prev-ov (gethash cand-id c-hash 0)))
                                                    (when (> ov prev-ov)
                                                      (setf (gethash cand-id c-hash) ov))))))))))
                             (let ((cands nil))
                               (maphash (lambda (cid ov) (push (cons cid ov) cands)) c-hash)
                               (setq cands (sort cands #'> :key #'cdr))
                               (let ((top-cands (loop for (cid . nil) in cands
                                                      for count of-type fixnum from 1 to limit
                                                      collect cid)))
                                 (sb-thread:with-mutex (cache-lock)
                                   (setf (gethash id n-cache) top-cands))
                                 top-cands))))))

              (format t "Running parallel bidirectional beam search (8 threads)...~%~%")
              ;; Deep neighbor scan for start and target anchors (larger limit so essential bridges like phonelescopic survive)
              (get-neighbors-by-id start-id 1200 350)
              (get-neighbors-by-id target-id 1200 350)

              (let ((f-front (make-hash-table :test 'eql))
                    (b-front (make-hash-table :test 'eql))
                    (chains-lock (sb-thread:make-mutex :name "chains-lock"))
                    (chains nil))
                ;; Format in frontier: (score head (path-of-ids))
                (setf (gethash start-id f-front) (list (list 0 start-id (list start-id))))
                (setf (gethash target-id b-front) (list (list 0 target-id (list target-id))))

                (loop for depth from 1 to 5 do
                  (format t "Searching depth ~A... (Frontier: F=~A, B=~A)~%"
                          depth (hash-table-count f-front) (hash-table-count b-front))

                  ;; Collect current items to expand in parallel
                  (let ((f-items-flat nil))
                    (maphash (lambda (curr items)
                               (dolist (item items)
                                 (push (cons curr item) f-items-flat)))
                             f-front)

                    ;; Parallel forward expansion
                    (let* ((expanded-batches
                            (parallel-map
                             f-items-flat
                             (lambda (pair)
                               (let* ((curr (car pair))
                                      (item (cdr pair))
                                      (path (third item))
                                      (local-res nil)
                                      (local-chains nil))
                                 (dolist (n (get-neighbors-by-id curr 160 100))
                                   (unless (member n path :test #'=)
                                     (let* ((n-path (append path (list n)))
                                            (word-path (mapcar (lambda (id) (aref words-vec id)) n-path))
                                            (bonus (calculate-path-bonus word-path))
                                            (n-len (length (aref words-vec n)))
                                            (heuristic (+ (* bonus 3) (* n-len 2))))
                                       (push (list heuristic n n-path) local-res)
                                       ;; Check meet-in-the-middle
                                       (let ((b-items (gethash n b-front)))
                                         (when b-items
                                           (dolist (b-item b-items)
                                             (let* ((b-path (third b-item))
                                                    (complete-ids (append n-path (cdr (reverse b-path))))
                                                    (complete-words (mapcar (lambda (id) (aref words-vec id)) complete-ids)))
                                               (when (valid-chain-p complete-words)
                                                 (push complete-words local-chains)))))))))
                                 (cons local-res local-chains)))
                             8))
                           (next-f-map (make-hash-table :test 'eql)))

                      ;; Merge results into next frontier
                      (dolist (batch expanded-batches)
                        (dolist (item (car batch))
                          (push item (gethash (second item) next-f-map nil)))
                        (when (cdr batch)
                          (sb-thread:with-mutex (chains-lock)
                            (dolist (c (cdr batch)) (push c chains)))))

                      (clrhash f-front)
                      (let ((ranked-f nil))
                        (maphash (lambda (k p-list)
                                   ;; Retain up to 2 best diverse paths per node to prevent early pruning
                                   (let ((sorted-p (sort p-list #'> :key #'car)))
                                     (push (cons k (first sorted-p)) ranked-f)
                                     (when (second sorted-p)
                                       (push (cons k (second sorted-p)) ranked-f))))
                                 next-f-map)
                        (setq ranked-f (sort ranked-f #'> :key (lambda (x) (first (cdr x)))))
                        (loop for (k . best-p) in ranked-f
                              for count of-type fixnum from 1 to 5000
                              do (push best-p (gethash k f-front nil))))))

                  ;; Collect backward items to expand in parallel
                  (let ((b-items-flat nil))
                    (maphash (lambda (curr items)
                               (dolist (item items)
                                 (push (cons curr item) b-items-flat)))
                             b-front)

                    ;; Parallel backward expansion
                    (let* ((expanded-batches
                            (parallel-map
                             b-items-flat
                             (lambda (pair)
                               (let* ((curr (car pair))
                                      (item (cdr pair))
                                      (path (third item))
                                      (local-res nil)
                                      (local-chains nil))
                                 (dolist (n (get-neighbors-by-id curr 160 100))
                                   (unless (member n path :test #'=)
                                     (let* ((n-path (append path (list n)))
                                            (word-path (mapcar (lambda (id) (aref words-vec id)) n-path))
                                            (bonus (calculate-path-bonus (reverse word-path)))
                                            (n-len (length (aref words-vec n)))
                                            (heuristic (+ (* bonus 3) (* n-len 2))))
                                       (push (list heuristic n n-path) local-res)
                                       ;; Check meet-in-the-middle
                                       (let ((f-items (gethash n f-front)))
                                         (when f-items
                                           (dolist (f-item f-items)
                                             (let* ((f-path (third f-item))
                                                    (complete-ids (append f-path (cdr (reverse n-path))))
                                                    (complete-words (mapcar (lambda (id) (aref words-vec id)) complete-ids)))
                                               (when (valid-chain-p complete-words)
                                                 (push complete-words local-chains)))))))))
                                 (cons local-res local-chains)))
                             8))
                           (next-b-map (make-hash-table :test 'eql)))

                      ;; Merge results into backward frontier
                      (dolist (batch expanded-batches)
                        (dolist (item (car batch))
                          (push item (gethash (second item) next-b-map nil)))
                        (when (cdr batch)
                          (sb-thread:with-mutex (chains-lock)
                            (dolist (c (cdr batch)) (push c chains)))))

                      (clrhash b-front)
                      (let ((ranked-b nil))
                        (maphash (lambda (k p-list)
                                   (let ((sorted-p (sort p-list #'> :key #'car)))
                                     (push (cons k (first sorted-p)) ranked-b)
                                     (when (second sorted-p)
                                       (push (cons k (second sorted-p)) ranked-b))))
                                 next-b-map)
                        (setq ranked-b (sort ranked-b #'> :key (lambda (x) (first (cdr x)))))
                        (loop for (k . best-p) in ranked-b
                              for count of-type fixnum from 1 to 5000
                              do (push best-p (gethash k b-front nil))))))

                  (when chains
                    ;; Deduplicate & retain top scoring complete chains
                    (let* ((scored (mapcar (lambda (p) (cons p (calculate-chain-score p))) chains))
                           (sorted (sort scored #'> :key #'cdr))
                           (uniq (remove-duplicates sorted :test #'equal :key #'car))
                           (top-lim (min 50 (length uniq))))
                      (setq chains (loop for i from 0 below top-lim collect (car (nth i uniq))))
                      (format t "Depth ~A found viable chains! Current Top Score: ~A pts.~%"
                              depth (cdr (first uniq))))))

                (if (null chains)
                    (format t "No valid connections found.~%")
                    (let* ((scored (mapcar (lambda (p) (cons p (calculate-chain-score p))) chains))
                           (sorted (sort scored #'> :key #'cdr))
                           (uniq (remove-duplicates sorted :test #'equal :key #'car))
                           (lim (min 10 (length uniq))))
                      (format t "~%Absolute Highest Scoring Solutions Found:~%")
                      (loop for i from 1 to lim
                            for item = (nth (1- i) uniq)
                            for path = (car item)
                            for score = (cdr item)
                            do (format t "Rank #~A Score: ~A pts | Middle Words: ~A~%  ~{~:@(~A~)~^ -> ~}~%~%"
                                       i score (- (length path) 2) path))))))))))))

(let* ((args uiop:*command-line-arguments*)
       (dict (get-or-download-dictionary))
       (s (if (>= (length args) 1) (nth 0 args) "wagon"))
       (targ (if (>= (length args) 2) (nth 1 args) "tunnel")))
  (solve-syzygies dict s targ))
