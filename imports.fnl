(local {: view} (require :fennel))

(local imports { :wasi_snapshot_preview1 {} :terminal {} })

(fn imports.wasi_snapshot_preview1.fd_write [{: memory} fd iovs iovs-len nwritten]
    (for [i 0 (- iovs-len 1) 1]
        (let [iov (+ iovs (* i 8))
              ptr (or
                  (. memory iov)
                  (rshift (. memory (+ iov 1)) 8)
                  (rshift (. memory (+ iov 2)) 16)
                  (rshift (. memory (+ iov 3)) 24))
              len (or
                  (. memory (+ iov 4))
                  (rshift (. memory (+ iov 5)) 8)
                  (rshift (. memory (+ iov 6)) 16)
                  (rshift (. memory (+ iov 7)) 24))]
            (for [p ptr (- (+ ptr len) 1) 1]
                (io.write (string.char (. memory p))))
            (set (. memory nwritten) (band len 255))
            (set (. memory (+ nwritten 1)) (band (rshift len 8) 255))
            (set (. memory (+ nwritten 2)) (band (rshift len 16) 255))
            (set (. memory (+ nwritten 3)) (band (rshift len 24) 255))
        )
    )
)

(fn imports.wasi_snapshot_preview1.fd_read [{: memory} fd iovs iovs-len nread]
    (for [i 0 (- iovs-len 1) 1]
        (let [iov (+ iovs (* i 8))
              ptr (or
                  (. memory iov)
                  (rshift (. memory (+ iov 1)) 8)
                  (rshift (. memory (+ iov 2)) 16)
                  (rshift (. memory (+ iov 3)) 24))
              len (or
                  (. memory (+ iov 4))
                  (rshift (. memory (+ iov 5)) 8)
                  (rshift (. memory (+ iov 6)) 16)
                  (rshift (. memory (+ iov 7)) 24))]
            (for [p ptr (- (+ ptr len) 1) 1]
                (set (. memory p) (string.byte (io.read 1))))
            (set (. memory nread) (band len 255))
            (set (. memory (+ nread 1)) (band (rshift len 8) 255))
            (set (. memory (+ nread 2)) (band (rshift len 16) 255))
            (set (. memory (+ nread 3)) (band (rshift len 24) 255))
        )
    )
)

; Based on https://github.com/sunfishcode/wasi-cli/blob/37522b6a91ccf05c9383029043fcccd66b2f4974/wit-0.3.0-draft/terminal.wit#L268
; TODO: Picotron version: each cell is 5x11: [(// (: (get_display) :width) 5) (// (: (get_display) :height) 11)]
(fn imports.terminal.window_size [{}]
    (let [stty (io.popen "stty size")
          out (stty:read :*a)
          (succ e msg) (stty:close)]
    (assert succ)
    (local (lines cols) (out:match "(%d+)%s+(%d+)"))
    (assert lines cols)
    [(tonumber cols) (tonumber lines)]
))

; (print (view (imports.terminal.window_size)))


(fn zero [array]
    (local {: view} (require :fennel))
    (set (. array 0) (table.remove array 1))
    (local mt {})
    (fn mt.__fennelview []
        (view (fcollect [i 0 (# array) 1]
            (. array i)))
    )
    (setmetatable array mt)
    array
)

; (local state {:memory (zero [0 0 0 0
;                              0 0 0 0
;                             17 0 0 0
;                             12 0 0 0
;                             0x20 0x48 0x65 0x6c 0x6c 0x6f 0x20 0x77 0x6f 0x72 0x6c 0x64 0x21])})
; (imports.wasi_snapshot_preview1.fd_read state 1 8 1 4)
; (imports.wasi_snapshot_preview1.fd_write state 1 8 1 4)
; (print (view state.memory))

imports
