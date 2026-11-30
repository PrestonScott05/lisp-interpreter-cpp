; this is the final project (lisp extension) feature tour. 

; Below, I have written code showcasing each of the features I added to the interpreter. 

(display "== 1. lambda + closures ==") (newline)

(set make-adder (lambda (n) (lambda (x) (add x n))))
(set add5 (make-adder 5))

(display "(add5 10) => " (add5 10)) (newline)
(display "((lambda (x) (mul x x)) 9) => " ((lambda (x) (mul x x)) 9)) (newline)

(newline) (display "== 2. set! + private state ==") (newline)

(set make-counter
  (lambda ()
    (let ((count 0))
      (lambda () (set! count (add count 1)) count))))
(set c1 (make-counter))
(set c2 (make-counter))
(c1) (c1)

(display "c1 called 3x => " (c1) ", c2 called 1x => " (c2)) (newline)

(newline) (display "== 3. let / let* ==") (newline)

(display "(let ((a 2) (b 3)) (mul a b)) => " (let ((a 2) (b 3)) (mul a b))) (newline)
(display "(let* ((a 1) (b (add a 1))) b) => " (let* ((a 1) (b (add a 1))) b)) (newline)

(newline) (display "== 4. while + begin ==") (newline)

(set i 1)
(while (lt i 6)
  (display i " ")
  (set! i (add i 1)))

(newline)

(display "(begin 1 2 3) => " (begin 1 2 3)) (newline)

(newline) (display "== 5. strings ==") (newline)
(set greeting (string-append "hello, " "world"))
(display greeting " has length " (string-length greeting)) (newline)
(display "(string? greeting) => " (string? greeting)) (newline)
(display "printed form keeps quotes: ") (display '("in a list"))
(newline)

(newline) (display "== 6. tail calls don't grow the stack ==") (newline)
(set countdown (lambda (n) (if (lt n 1) 'done (countdown (sub n 1)))))
(display "(countdown 100000) => " (countdown 100000)) (newline)

(newline) (display "== 7. old def still works ==") (newline)
(def fact (n) (if (lt n 1) 1 (mul n (fact (sub n 1)))))
(display "(fact 10) => " (fact 10)) (newline)

(newline) (display "== 8. read-line ==") (newline)
(display "what's your name? ")
(set name (read-line))
(if (nil? name) (set name "stranger"))
(newline)
(display "nice to meet you, " name "!") (newline)