(module
  (type (;0;) (func (param i32 i32 i32 i32) (result i32)))
  (type (;1;) (func))
  (type (;2;) (func (param i32) (result i32)))
  (import "wasi_snapshot_preview1" "fd_write" (func (;0;) (type 0)))
  (import "wasi_snapshot_preview1" "fd_read" (func (;1;) (type 0)))
  (func (;2;) (type 1)
    (local i32)
    i32.const 32768
    local.tee 0
    local.get 0
    i32.load8_u
    i32.const 1
    i32.add
    i32.const 255
    i32.and
    i32.store8
    local.get 0
    local.tee 0
    local.get 0
    i32.load8_u
    i32.const 1
    i32.add
    i32.const 255
    i32.and
    i32.store8
    local.get 0
    local.tee 0
    local.get 0
    i32.load8_u
    i32.const 1
    i32.add
    i32.const 255
    i32.and
    i32.store8
    local.get 0
    local.tee 0
    local.get 0
    i32.load8_u
    i32.const 1
    i32.add
    i32.const 255
    i32.and
    i32.store8
    local.get 0
    local.tee 0
    local.get 0
    i32.load8_u
    i32.const 1
    i32.add
    i32.const 255
    i32.and
    i32.store8
    local.get 0
    local.tee 0
    local.get 0
    i32.load8_u
    i32.const 1
    i32.add
    i32.const 255
    i32.and
    i32.store8
    local.get 0
    local.tee 0
    local.get 0
    i32.load8_u
    i32.const 1
    i32.add
    i32.const 255
    i32.and
    i32.store8
    local.get 0
    local.tee 0
    local.get 0
    i32.load8_u
    i32.const 1
    i32.add
    i32.const 255
    i32.and
    i32.store8
    local.get 0
    loop (param i32) (result i32)  ;; label = @1
      local.tee 0
      local.get 0
      i32.load8_u
      if (param i32) (result i32)  ;; label = @2
        i32.const 1
        i32.add
        local.tee 0
        local.get 0
        i32.load8_u
        i32.const 1
        i32.add
        i32.const 255
        i32.and
        i32.store8
        local.get 0
        local.tee 0
        local.get 0
        i32.load8_u
        i32.const 1
        i32.add
        i32.const 255
        i32.and
        i32.store8
        local.get 0
        local.tee 0
        local.get 0
        i32.load8_u
        i32.const 1
        i32.add
        i32.const 255
        i32.and
        i32.store8
        local.get 0
        local.tee 0
        local.get 0
        i32.load8_u
        i32.const 1
        i32.add
        i32.const 255
        i32.and
        i32.store8
        local.get 0
        loop (param i32) (result i32)  ;; label = @3
          local.tee 0
          local.get 0
          i32.load8_u
          if (param i32) (result i32)  ;; label = @4
            i32.const 1
            i32.add
            local.tee 0
            local.get 0
            i32.load8_u
            i32.const 1
            i32.add
            i32.const 255
            i32.and
            i32.store8
            local.get 0
            local.tee 0
            local.get 0
            i32.load8_u
            i32.const 1
            i32.add
            i32.const 255
            i32.and
            i32.store8
            local.get 0
            i32.const 1
            i32.add
            local.tee 0
            local.get 0
            i32.load8_u
            i32.const 1
            i32.add
            i32.const 255
            i32.and
            i32.store8
            local.get 0
            local.tee 0
            local.get 0
            i32.load8_u
            i32.const 1
            i32.add
            i32.const 255
            i32.and
            i32.store8
            local.get 0
            local.tee 0
            local.get 0
            i32.load8_u
            i32.const 1
            i32.add
            i32.const 255
            i32.and
            i32.store8
            local.get 0
            i32.const 1
            i32.add
            local.tee 0
            local.get 0
            i32.load8_u
            i32.const 1
            i32.add
            i32.const 255
            i32.and
            i32.store8
            local.get 0
            local.tee 0
            local.get 0
            i32.load8_u
            i32.const 1
            i32.add
            i32.const 255
            i32.and
            i32.store8
            local.get 0
            local.tee 0
            local.get 0
            i32.load8_u
            i32.const 1
            i32.add
            i32.const 255
            i32.and
            i32.store8
            local.get 0
            i32.const 1
            i32.add
            local.tee 0
            local.get 0
            i32.load8_u
            i32.const 1
            i32.add
            i32.const 255
            i32.and
            i32.store8
            local.get 0
            i32.const 1
            i32.sub
            i32.const 1
            i32.sub
            i32.const 1
            i32.sub
            i32.const 1
            i32.sub
            local.tee 0
            local.get 0
            i32.load8_u
            i32.const 1
            i32.sub
            i32.const 255
            i32.and
            i32.store8
            local.get 0
          end
          local.tee 0
          local.get 0
          i32.load8_u
          br_if 0 (;@3;)
        end
        i32.const 1
        i32.add
        local.tee 0
        local.get 0
        i32.load8_u
        i32.const 1
        i32.add
        i32.const 255
        i32.and
        i32.store8
        local.get 0
        i32.const 1
        i32.add
        local.tee 0
        local.get 0
        i32.load8_u
        i32.const 1
        i32.add
        i32.const 255
        i32.and
        i32.store8
        local.get 0
        i32.const 1
        i32.add
        local.tee 0
        local.get 0
        i32.load8_u
        i32.const 1
        i32.sub
        i32.const 255
        i32.and
        i32.store8
        local.get 0
        i32.const 1
        i32.add
        i32.const 1
        i32.add
        local.tee 0
        local.get 0
        i32.load8_u
        i32.const 1
        i32.add
        i32.const 255
        i32.and
        i32.store8
        local.get 0
        loop (param i32) (result i32)  ;; label = @3
          local.tee 0
          local.get 0
          i32.load8_u
          if (param i32) (result i32)  ;; label = @4
            i32.const 1
            i32.sub
          end
          local.tee 0
          local.get 0
          i32.load8_u
          br_if 0 (;@3;)
        end
        i32.const 1
        i32.sub
        local.tee 0
        local.get 0
        i32.load8_u
        i32.const 1
        i32.sub
        i32.const 255
        i32.and
        i32.store8
        local.get 0
      end
      local.tee 0
      local.get 0
      i32.load8_u
      br_if 0 (;@1;)
    end
    i32.const 1
    i32.add
    i32.const 1
    i32.add
    local.tee 0
    i32.const 0
    local.get 0
    i32.store
    i32.const 1
    i32.const 0
    i32.const 1
    i32.const 8
    call 0
    drop
    i32.const 1
    i32.add
    local.tee 0
    local.get 0
    i32.load8_u
    i32.const 1
    i32.sub
    i32.const 255
    i32.and
    i32.store8
    local.get 0
    local.tee 0
    local.get 0
    i32.load8_u
    i32.const 1
    i32.sub
    i32.const 255
    i32.and
    i32.store8
    local.get 0
    local.tee 0
    local.get 0
    i32.load8_u
    i32.const 1
    i32.sub
    i32.const 255
    i32.and
    i32.store8
    local.get 0
    local.tee 0
    i32.const 0
    local.get 0
    i32.store
    i32.const 1
    i32.const 0
    i32.const 1
    i32.const 8
    call 0
    drop
    local.tee 0
    local.get 0
    i32.load8_u
    i32.const 1
    i32.add
    i32.const 255
    i32.and
    i32.store8
    local.get 0
    local.tee 0
    local.get 0
    i32.load8_u
    i32.const 1
    i32.add
    i32.const 255
    i32.and
    i32.store8
    local.get 0
    local.tee 0
    local.get 0
    i32.load8_u
    i32.const 1
    i32.add
    i32.const 255
    i32.and
    i32.store8
    local.get 0
    local.tee 0
    local.get 0
    i32.load8_u
    i32.const 1
    i32.add
    i32.const 255
    i32.and
    i32.store8
    local.get 0
    local.tee 0
    local.get 0
    i32.load8_u
    i32.const 1
    i32.add
    i32.const 255
    i32.and
    i32.store8
    local.get 0
    local.tee 0
    local.get 0
    i32.load8_u
    i32.const 1
    i32.add
    i32.const 255
    i32.and
    i32.store8
    local.get 0
    local.tee 0
    local.get 0
    i32.load8_u
    i32.const 1
    i32.add
    i32.const 255
    i32.and
    i32.store8
    local.get 0
    local.tee 0
    i32.const 0
    local.get 0
    i32.store
    i32.const 1
    i32.const 0
    i32.const 1
    i32.const 8
    call 0
    drop
    local.tee 0
    i32.const 0
    local.get 0
    i32.store
    i32.const 1
    i32.const 0
    i32.const 1
    i32.const 8
    call 0
    drop
    local.tee 0
    local.get 0
    i32.load8_u
    i32.const 1
    i32.add
    i32.const 255
    i32.and
    i32.store8
    local.get 0
    local.tee 0
    local.get 0
    i32.load8_u
    i32.const 1
    i32.add
    i32.const 255
    i32.and
    i32.store8
    local.get 0
    local.tee 0
    local.get 0
    i32.load8_u
    i32.const 1
    i32.add
    i32.const 255
    i32.and
    i32.store8
    local.get 0
    local.tee 0
    i32.const 0
    local.get 0
    i32.store
    i32.const 1
    i32.const 0
    i32.const 1
    i32.const 8
    call 0
    drop
    i32.const 1
    i32.add
    i32.const 1
    i32.add
    local.tee 0
    i32.const 0
    local.get 0
    i32.store
    i32.const 1
    i32.const 0
    i32.const 1
    i32.const 8
    call 0
    drop
    i32.const 1
    i32.sub
    local.tee 0
    local.get 0
    i32.load8_u
    i32.const 1
    i32.sub
    i32.const 255
    i32.and
    i32.store8
    local.get 0
    local.tee 0
    i32.const 0
    local.get 0
    i32.store
    i32.const 1
    i32.const 0
    i32.const 1
    i32.const 8
    call 0
    drop
    i32.const 1
    i32.sub
    local.tee 0
    i32.const 0
    local.get 0
    i32.store
    i32.const 1
    i32.const 0
    i32.const 1
    i32.const 8
    call 0
    drop
    local.tee 0
    local.get 0
    i32.load8_u
    i32.const 1
    i32.add
    i32.const 255
    i32.and
    i32.store8
    local.get 0
    local.tee 0
    local.get 0
    i32.load8_u
    i32.const 1
    i32.add
    i32.const 255
    i32.and
    i32.store8
    local.get 0
    local.tee 0
    local.get 0
    i32.load8_u
    i32.const 1
    i32.add
    i32.const 255
    i32.and
    i32.store8
    local.get 0
    local.tee 0
    i32.const 0
    local.get 0
    i32.store
    i32.const 1
    i32.const 0
    i32.const 1
    i32.const 8
    call 0
    drop
    local.tee 0
    local.get 0
    i32.load8_u
    i32.const 1
    i32.sub
    i32.const 255
    i32.and
    i32.store8
    local.get 0
    local.tee 0
    local.get 0
    i32.load8_u
    i32.const 1
    i32.sub
    i32.const 255
    i32.and
    i32.store8
    local.get 0
    local.tee 0
    local.get 0
    i32.load8_u
    i32.const 1
    i32.sub
    i32.const 255
    i32.and
    i32.store8
    local.get 0
    local.tee 0
    local.get 0
    i32.load8_u
    i32.const 1
    i32.sub
    i32.const 255
    i32.and
    i32.store8
    local.get 0
    local.tee 0
    local.get 0
    i32.load8_u
    i32.const 1
    i32.sub
    i32.const 255
    i32.and
    i32.store8
    local.get 0
    local.tee 0
    local.get 0
    i32.load8_u
    i32.const 1
    i32.sub
    i32.const 255
    i32.and
    i32.store8
    local.get 0
    local.tee 0
    i32.const 0
    local.get 0
    i32.store
    i32.const 1
    i32.const 0
    i32.const 1
    i32.const 8
    call 0
    drop
    local.tee 0
    local.get 0
    i32.load8_u
    i32.const 1
    i32.sub
    i32.const 255
    i32.and
    i32.store8
    local.get 0
    local.tee 0
    local.get 0
    i32.load8_u
    i32.const 1
    i32.sub
    i32.const 255
    i32.and
    i32.store8
    local.get 0
    local.tee 0
    local.get 0
    i32.load8_u
    i32.const 1
    i32.sub
    i32.const 255
    i32.and
    i32.store8
    local.get 0
    local.tee 0
    local.get 0
    i32.load8_u
    i32.const 1
    i32.sub
    i32.const 255
    i32.and
    i32.store8
    local.get 0
    local.tee 0
    local.get 0
    i32.load8_u
    i32.const 1
    i32.sub
    i32.const 255
    i32.and
    i32.store8
    local.get 0
    local.tee 0
    local.get 0
    i32.load8_u
    i32.const 1
    i32.sub
    i32.const 255
    i32.and
    i32.store8
    local.get 0
    local.tee 0
    local.get 0
    i32.load8_u
    i32.const 1
    i32.sub
    i32.const 255
    i32.and
    i32.store8
    local.get 0
    local.tee 0
    local.get 0
    i32.load8_u
    i32.const 1
    i32.sub
    i32.const 255
    i32.and
    i32.store8
    local.get 0
    local.tee 0
    i32.const 0
    local.get 0
    i32.store
    i32.const 1
    i32.const 0
    i32.const 1
    i32.const 8
    call 0
    drop
    i32.const 1
    i32.add
    i32.const 1
    i32.add
    local.tee 0
    local.get 0
    i32.load8_u
    i32.const 1
    i32.add
    i32.const 255
    i32.and
    i32.store8
    local.get 0
    local.tee 0
    i32.const 0
    local.get 0
    i32.store
    i32.const 1
    i32.const 0
    i32.const 1
    i32.const 8
    call 0
    drop
    i32.const 1
    i32.add
    local.tee 0
    local.get 0
    i32.load8_u
    i32.const 1
    i32.add
    i32.const 255
    i32.and
    i32.store8
    local.get 0
    local.tee 0
    local.get 0
    i32.load8_u
    i32.const 1
    i32.add
    i32.const 255
    i32.and
    i32.store8
    local.get 0
    local.tee 0
    i32.const 0
    local.get 0
    i32.store
    i32.const 1
    i32.const 0
    i32.const 1
    i32.const 8
    call 0
    drop
    drop)
  (memory (;0;) 1)
  (export "_start" (func 2))
  (export "memory" (memory 0))
  (data (;0;) (i32.const 4) "\01\00\00\00"))
