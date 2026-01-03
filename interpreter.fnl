(local fennel (require :fennel))
; (require :fennel)

; Nested macros don't work
; (macros {
;     :i32-const (fn [x] ["i32.const" x])
;     :i32-add (fn [x y] [x y "i32.add"])
; })

; (macrodebug (i32-add (i32-const 4) (i32-const 5)))

; (macro <- [...]
;     (let [args []]
;         (each [_ arg (pairs [...])]
;             (table.insert args 1 arg))
;         (values args)
;     ))

; (macrodebug (<- 1))
; (macrodebug (<- 2 12))
; (print (+ (<- 1)))

; (macro noop [...]
;     (values (unpack [...])))

; (macro noop [...]
;     `(values ,(unpack [...])))

; (macrodebug (noop :foo 2))

; (print (noop :foo 2))
; (print :foo 2)

; (macro <- [...]
;     `(,(. [...] 1) ,(fcollect [i (# [...]) 2 -1] (. [...] i)))
; )

; (macro <- [f ...]
;     (fn step [arg ...]
;         (if arg
;             [(step ...) arg]
;             [...])
;     )
;     `(f ,(list (step ...)))
; )

; (macrodebug (<- // 2 12))

; (print (<- // 2 12))

; I'm stupid
; (macro <- [x]
;     (for [i 2 (// (+ (# x) 1) 2) 1]
;         (let [
;             j (+ (- (# x) i) 2)
;             temp (. x i)]
;             (print i j)
;             (set (. x i) (. x j))
;             (set (. x j) temp)))
;     x)

; [:i32.div_u] (<- (// (pop-i32) (pop-i32)))
; [:i32.div_u] (let [a (pop-i32) b (pop-i32)] (// b a))
; This is getting very confusing, (<- (// 12 2)) == (// 12 2) but it's fine?
; This evaluates from right to left, instead of evaluating from left to right and swapping
(macro <- [x]
  (let [vars []]
    (for [i 2 (length x) 1]
      (let [s (gensym)]
        (table.insert vars 1 s)
        (table.insert vars 2 (. x i))
        (set (. x i) s)))
    `(let ,vars ,x)))

; (macrodebug (<- (// 12 2)))
; (os.exit)

(macro lets [binds ...]
  (let [locals []]
    (for [i 1 (length binds) 1]
      (let [[ty bind] (. binds i)]
        (table.insert locals 1 (sym bind))
        (table.insert locals 2 (list (sym (.. :pop- (tostring ty)))))))
    `(let ,locals ,...)))

; (let [b (pop-i32) a (pop-i32)] (print a) (/ a b))
; (let [b (case (pop) [:i32 b] b _ (assert false)) a (case (pop) [:i32 a] a _ (assert false))] (print a) (/ a b))
; (macrodebug (lets [(i32 a) (f64 b)] (print a) (/ a b)))
; (os.exit)

; TODO: Make it parse entire module
(macro wat [...]
  (local fennel (require :fennel))
  (local ops [])

  (fn visit [e]
    (let [op []]
      (for [i 1 (length e) 1]
        (let [v (. e i)]
          (if (list? v)
              (visit v)
              (table.insert op (if (sym? v)
                                   (sym (.. ":" (. (. e 1) 1)))
                                   v)))))
      (if (> (length op) 0)
          (table.insert ops op))))

  (visit [...])
  ops)

; (macrodebug (wat (i32.add (i32.const 4) (i32.const 5))))
; [[:i32 4] [:i32 5] [:i32.add]] gg

; (os.exit)

(fn step [{: call : functions : memory : stack &as state}]
  (fn push [val]
    (assert val)
    (table.insert stack val))

  (fn pop [] (table.remove stack (length stack)))

  (fn push-i32 [val] (table.insert stack [:i32 val]))

  (fn pop-i32 []
    (case (table.remove stack (length stack))
      [:i32 val] val
      nil (do
            (print "stack empty") (assert false))
      _ (assert false))) ; FIXME: Rethink how this works, should blocks be call frames? They share globals with the function call frame

  (fn call-frame [frame] ; FIXME: Push amount of parameters in function and in reverse order ; (for [i 1 (# stack) 1] ; (for [i 1 1 1] ;     (set (. locals i) (pop))) ; (table.insert call frame)
    (print :TODO.call-frame))

  (fn drop-frame []
    (table.remove call (length call)))

  (let [{: func : locals : pc} (. call (length call))]
    (case (do
            (let [op (. functions func :code pc)]
              (set (. call (length call) :pc) (+ (. call (length call) :pc) 1))
              ; (print "op: " (. op 1))
              op))
      [:i32.const val] (push-i32 val)
      [:drop] (pop)
      [:i32.add] (push-i32 (+ (pop-i32) (pop-i32)))
      [:i32.div_u] (push-i32 (<- (// (pop-i32) (pop-i32))))
      ; [:i32.div_u] (push-i32 (lets [(i32 a) (i32 b)] (// a b)))
      [:i32.div_s] (push-i32 (<- (// (pop-i32) (pop-i32))))
      [:i32.rem_s] (push-i32 (<- (% (pop-i32) (pop-i32))))
      [:i32.rem_u] (push-i32 (<- (% (pop-i32) (pop-i32))))
      [:i32.and] (push-i32 (and (pop-i32) (pop-i32)))
      [:i32.or] (push-i32 (or (pop-i32) (pop-i32)))
      [:i32.xor] (push-i32 (bxor (pop-i32) (pop-i32)))
      [:i32.shl] (push-i32 (<- (lshift (pop-i32) (pop-i32)))) ; TODO: Sign extension
      [:i32.shr_s] (push-i32 (<- (rshift (pop-i32) (pop-i32))))
      [:i32.shr_u] (push-i32 (<- (rshift (pop-i32) (pop-i32)))) ; TODO: rotation
      [:i32.rotl] (push-i32 (<- (lshift (pop-i32) (pop-i32))))
      [:i32.rotr] (push-i32 (<- (rshift (pop-i32) (pop-i32))))
      [:local.get loc] (push (. locals (+ loc 1)))
      [:local.set loc] (set (. locals (+ loc 1)) (pop))
      [:local.tee loc] (do
                        (print (# locals))
                        (set (. locals loc) (pop))
                        (push (. locals loc)))
      [:i32.store] (set (. memory (pop-i32)) (pop-i32))
      [:i32.load] (push-i32 (. memory (pop-i32)))
      [:call index]
          (case (. functions index)
              {: native :type [params result]} (do
                  (let [args []]
                      (each [_ v (ipairs params)]
                          (assert (= v :i32))
                          (table.insert args 1 (pop-i32)))
                      (each [i v (ipairs (table.pack (native state (table.unpack args))))]
                          (assert (= (. result i) :i32))
                          (table.insert stack [(. result i) v]))
                  )
                  ; (assert (= (# params) 4))
                  ; (table.insert stack [(. result 1) (<- (native state (pop-i32) (pop-i32) (pop-i32) (pop-i32)))])
                )
              {: code : locals : type} (print :TODO.call-code)
              _ (assert false)
            )
        ; (call-frame [(+ index 1) 1])
      [:block blocktype] (call-frame (. call (length call)))
      [:if blocktype] (call-frame (. call (length call)))
      [:loop blocktype] (call-frame (. call (length call)))
      [:end] (drop-frame)
      ; [:unreachable] (do (print "unreachable") (assert false))
      [:unreachable] (do)
      _ (do
        (print (fennel.view _)) (assert false)))
    (if (and (> (# call) 0) (let [{: pc} (. call (# call))]
          (> pc (length (. functions func :code)))))
        (drop-frame))))

; (var state {
;             :code [
;                    [ ;_start
;                        [:i32.const 12]
;                        [:local.tee 0]
;                        [:local.get 0]
;                        [:call 1]
;                        [:i32.add]]
;                    [ ;add_2
;                        [:local.get 0]
;                        [:i32.const 2]
;                        [:i32.div_u]]]
;             :call [[1 1]] :stack [] :locals [nil]
;             :memory (setmetatable (fcollect [_ 1 4096 1] 0) {:__fennelview #"(memory 0)"})
;         })

; (while (> (# state.call) 0)
;     (print (fennel.view state))
;     (step state))

; (print (fennel.view state))

{: step}
