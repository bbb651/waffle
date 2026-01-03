(module
  (import "wasi_snapshot_preview1" "fd_write"
    (func $__wasi_fd_write (param i32 i32 i32 i32) (result i32)))
  (func $_start (result i32) (local $width i32) (local $height i32) (local $i i32)
    call $window_size
    local.set $width
    local.set $height
    (loop
        local.get $i
        i32.const 1
        i32.add
        local.tee $i
        
        local.get $height
        i32.rem_u
        i32.eqz
        (if (then
            i32.const 1
            i32.const 4
            i32.const 1
            i32.const 0
            call $__wasi_fd_write
            drop))

        i32.const 1
        i32.const 8
        i32.const 1
        i32.const 0
        call $__wasi_fd_write
        drop

        local.get $i
       
        local.get $width
        local.get $height
        i32.mul

        i32.ne
        br_if 0
    )

    local.get $width
    local.get $height
    i32.mul
  )
  (func $window_size (result i32 i32)
    (i32.const 17)
    (i32.const 6))
  (memory 1)
  (export "memory" (memory 0))
  (export "_start" (func $_start))
  (data (i32.const 0) "\00\00\00\00\40\00\00\00\01\00\00\00\40\00\00\00\06\00\00\00\40\00\00\00\06\00\00\00\43\00\00\00\06\00\00\00\46\00\00\00\06\00\00\00\49\00\00\00\06\00\00\00\4b\00\00\00\06\00\00\00\n╭─╮│╰╯")
)
