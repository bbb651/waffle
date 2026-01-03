(module
  (import "wasi_snapshot_preview1" "fd_write"
    (func $__wasi_fd_write (param i32 i32 i32 i32) (result i32)))
  (func $_start
    (drop (call $__wasi_fd_write
      (i32.const 1)
      (i32.const 8)
      (i32.const 1)
      (i32.const 4)))
  )
  (memory 1)
  (export "memory" (memory 0))
  (export "_start" (func $_start))
  (data (i32.const 0) "\00\00\00\00\00\00\00\00\11\00\00\00\0d\00\00\00 Hello, wasi!\0ax")
)