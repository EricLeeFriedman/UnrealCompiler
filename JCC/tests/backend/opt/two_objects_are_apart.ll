; Addresses in two stack slots, or in a slot and a variable, are never the same, unless one is behind the end of its object.
; count 1: icmp eq ptr
target triple = "x86_64-pc-windows-msvc"
@shared = global [2 x i64] zeroinitializer
declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)
define internal void @use(ptr %p) noinline {
  store volatile i64 1, ptr %p
  ret void
}
define internal i32 @ask() noinline {
  %a = alloca [2 x i64], align 16
  %b = alloca [2 x i64], align 16
  call void @use(ptr %a)
  call void @use(ptr %b)
  %a1 = getelementptr i8, ptr %a, i64 8
  %x = icmp eq ptr %a1, %b
  %y = icmp ne ptr %b, @shared
  %end = getelementptr i8, ptr %a, i64 16
  %z = icmp eq ptr %end, %b
  %x1 = select i1 %x, i32 1, i32 0
  %y1 = select i1 %y, i32 2, i32 0
  %z1 = select i1 %z, i32 4, i32 0
  %r = or i32 %x1, %y1
  %z2 = and i32 %z1, 3
  %keep = zext i1 %z to i64
  store volatile i64 %keep, ptr @shared
  %s = or i32 %r, %z2
  ret i32 %s
}
define i32 @main() {
  %a = call i32 @ask()
  %r = sub i32 %a, 2
  ret i32 %r
}
