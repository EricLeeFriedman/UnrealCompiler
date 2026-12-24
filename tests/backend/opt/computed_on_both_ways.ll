; What both sides of a branch compute alike of what is there before it is computed once, where they meet: the address of a
; slot's member is then no choice, and the slot becomes a number.
; count 1: = mul i32
; gone: = alloca
; count 1: = icmp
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
; A compare is the same one there: which way it asks goes with it.
define internal i32 @ask(i1 %c, i32 %x) noinline {
  br i1 %c, label %a, label %b
a:
  call void @call(i32 100)
  %a1 = icmp sgt i32 %x, 3
  br label %d
b:
  call void @call(i32 1000)
  %b1 = icmp sgt i32 %x, 3
  br label %d
d:
  %t = phi i1 [ %a1, %a ], [ %b1, %b ]
  %r = zext i1 %t to i32
  ret i32 %r
}
define i32 @main() {
  %a = call i32 @choose(i1 true, i32 3)
  %b = call i32 @choose(i1 false, i32 4)
  %e1 = call i32 @ask(i1 true, i32 3)
  %e2 = call i32 @ask(i1 false, i32 4)
  %c = load volatile i32, ptr @calls
  %d = add i32 %a, %b
  %e = add i32 %d, %c
  %f = shl i32 %e1, 3
  %g = add i32 %e, %f
  %h = add i32 %g, %e2
  %r = sub i32 %h, 1169
  ret i32 %r
}
