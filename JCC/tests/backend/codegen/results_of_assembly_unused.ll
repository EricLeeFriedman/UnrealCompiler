; not interpreted: inline assembly
; What inline assembly leaves in registers is not stored where nothing looks at it, and a trap is not followed by another.
; bytes 1: 0f0b
; bytes 0: 4889442420
; bytes 0: 4c894424
target triple = "x86_64-pc-windows-msvc"
@bad = global i32 0
declare void @llvm.trap()
define i32 @main() {
  %b = load volatile i32, ptr @bad
  %c = icmp ne i32 %b, 0
  br i1 %c, label %crash, label %on
crash:
  %r = call { ptr, i32, ptr, ptr } asm sideeffect "", "={ax},={cx},={dx},={r8},~{dirflag},~{fpsr},~{flags}"()
  call void @llvm.trap()
  unreachable
on:
  %q = call { i32, i32 } asm sideeffect "movl $$40, %eax; movl $$2, %ecx", "={ax},={cx},~{dirflag},~{fpsr},~{flags}"()
  %x = extractvalue { i32, i32 } %q, 0
  %y = extractvalue { i32, i32 } %q, 1
  %s = add i32 %x, %y
  %d = sub i32 %s, 42
  ret i32 %d
}
