(local {: view} (require :fennel))
(local {: parse} (require :parser))
(local {: step} (require :interpreter))
(local imports (require :imports))

(fn instantiate [module imports]
    (fn eval-const [code]
        (assert (. (. code 2) 1) :end)
        (let [instr (. code 1)]
            (assert (= (. instr 1) :i32.const))
            (. instr 2)
        )
    )
    (fn init-locals [def]
        (local locals {})
        (var i 0)
        (each [_ [count ty] (ipairs def)]
        (for [_ 1 count 1]
            (set (. locals i) [ty 0])
            (set i (+ i 1))))
        locals)
    (local state {})
    (set state.functions {})
    (if module.import (do (var i 0) (each [[namespace name] [ty index] (pairs module.import)]
        (print namespace name index)
        (case ty
            :function (do (print "setting import at " i) (set (. state.functions i)
                {:native (. imports namespace name)}))
            :table (assert false)
            :memory (do)
            :global (assert false)
            )
        (set i (+ i 1))
    )))
    (each [i code (ipairs module.code)]
        (print "setting code at " (+ (if module.import (# module.import) -1) i))
        ; FIXME: This works for brainfuck_hello_world and the other one works for hello_world
        ; (set (. state.functions (+ (if module.import (+ (# module.import) 1) -1) i)) code)
        (set (. state.functions (+ (if module.import (# module.import) -1) i)) code)
    )
    (print (# state.functions))
    ; FIXME: This is wrong, imports reference type indicies not the other way around
    (each [i ty (ipairs module.types)]
        (set (. state.functions (- i 1) :type) ty)
    )
    (if module.memory (let [{: min : max} (. module.memory 1)]
        (set state.memory
            (setmetatable
                (fcollect [_ 1 (* min 4096) 1] 0)
                {:__fennelview #(.. "(memory :pages " min ")")}
            )
        )
    ))
    (if module.data (each [_ {: init : memory : offset} (ipairs module.data)]
        (var ptr (+ (* memory 4096) (eval-const offset)))
        (each [_ byte (ipairs init)]
            (set (. state.memory ptr) byte)
            (set ptr (+ ptr 1)))))
    (let [[ty index] module.export._start]
        (assert (= ty :function))
        (set state.call [{:func index :pc 1 :locals (init-locals (. (. state.functions index) :locals))}]))
    (set state.stack [])
state)

(local bytes (: (io.open (or (. arg 1) "hello_world.wasm") "rb") "read" "*all"))
(local module (parse bytes))
(print (view module))
(local instance (instantiate module imports))


(print (view instance))
(while (> (# instance.call) 0)
    (step instance)
    ; (print :STEP)
    ; (print (view instance))
)
