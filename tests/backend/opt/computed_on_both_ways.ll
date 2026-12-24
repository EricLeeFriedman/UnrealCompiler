; What both sides of a branch compute alike of what is there before it is computed once, where they meet: the address of a
; slot's member is then no choice, and the slot becomes a number.
; count 1: = mul i32
; gone: = alloca
; gone: = phi ptr
target triple = "x86_64-pc-windows-msvc"
@calls = global i32 0
define internal void @call(i32 %by) noinline {
  %n = load volatile i32, ptr @calls
  %n1 = add i32 %n, %by
  store volatile i32 %n1, ptr @calls
  ret void
}
define internal i32 @choose(i1 %c, i32 %x) noinline {
  %s = alloca [2 x i32], align 8
  br i1 %c, label %a, label %b
a:
  call void @call(i32 1)
  %a1 = getelementptr i8, ptr %s, i64 4
  store i32 %x, ptr %a1
  %a2 = mul nsw i32 %x, 7
  br label %d
b:
  call void @call(i32 10)
  %b1 = getelementptr i8, ptr %s, i64 4
  store i32 5, ptr %b1
  %b2 = mul i32 %x, 7
  br label %d
d:
  %p = phi ptr [ %a1, %a ], [ %b1, %b ]
  %m = phi i32 [ %a2, %a ], [ %b2, %b ]
  %v = load i32, ptr %p
  %r = add i32 %v, %m
  ret i32 %r
}
define i32 @main() {
  %a = call i32 @choose(i1 true, i32 3)
  %b = call i32 @choose(i1 false, i32 4)
  %c = load volatile i32, ptr @calls
  %d = add i32 %a, %b
  %e = add i32 %d, %c
  %r = sub i32 %e, 68
  ret i32 %r
}
