; A fence for this thread alone, which the library has after most atomic loads, is no instruction; one for all is mfence.
; bytes 1: 0faef0
target triple = "x86_64-pc-windows-msvc"
@number = internal global i32 41
define internal i32 @read(ptr %p) noinline {
  %v = load volatile i32, ptr %p, align 4
  fence syncscope("singlethread") seq_cst
  fence syncscope("singlethread") acquire
  ret i32 %v
}
define internal void @write(ptr %p, i32 %v) noinline {
  store volatile i32 %v, ptr %p, align 4
  fence seq_cst
  fence release
  ret void
}
define i32 @main() {
  %a = call i32 @read(ptr @number)
  %b = add i32 %a, 1
  call void @write(ptr @number, i32 %b)
  %c = call i32 @read(ptr @number)
  %bad = icmp ne i32 %c, 42
  %r = zext i1 %bad to i32
  ret i32 %r
}
