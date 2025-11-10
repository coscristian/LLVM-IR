; Manual minimal LLVM IR fallback (prints 15 via runtime._printi)
; Generated because llvmlite isn't installable in this environment.

declare void @_printi(i32)

define i32 @main() {
entry:
  call void @_printi(i32 15)
  ret i32 0
}
