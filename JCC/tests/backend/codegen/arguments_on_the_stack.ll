; Arguments after the fourth stay where the caller put them: used after calls, in loops, beside a stack that grows, and as
; the arguments of a call that puts its own there.
target triple = "x86_64-pc-windows-msvc"
@seen = internal global i64 0
define internal void @note(i64 %x) noinline {
  %a = load volatile i64, ptr @seen
  %b = mul i64 %a, 3
  %c = add i64 %b, %x
  store volatile i64 %c, ptr @seen
  ret void
}
define internal i64 @later(i32 %a, i32 %b, i32 %c, i32 %d, i8 %e, i16 %f, double %g, float %h, ptr %p, i64 %q) noinline {
  %e1 = sext i8 %e to i64
  call void @note(i64 %e1)
  %f1 = zext i16 %f to i64
  call void @note(i64 %f1)
  %g1 = fptosi double %g to i64
  call void @note(i64 %g1)
  %h1 = fptosi float %h to i64
  call void @note(i64 %h1)
  %v = load i64, ptr %p
  call void @note(i64 %v)
  %r = add i64 %q, %f1
  ret i64 %r
}
define internal i64 @around(i64 %a, i64 %b, i64 %c, i64 %d, i64 %e, i64 %f, i64 %n) noinline {
entry:
  %n1 = and i64 %n, 63
  %room = alloca i64, i64 %n1, align 16
  store volatile i64 %f, ptr %room
  br label %loop
loop:
  %i = phi i64 [ 0, %entry ], [ %i1, %loop ]
  %s = phi i64 [ %a, %entry ], [ %s2, %loop ]
  %x = add i64 %e, %i
  call void @note(i64 %x)
  %s1 = mul i64 %s, %f
  %s2 = add i64 %s1, %e
  %i1 = add i64 %i, 1
  %more = icmp ult i64 %i1, %n
  br i1 %more, label %loop, label %end
end:
  %t = load volatile i64, ptr %room
  %u = add i64 %s2, %t
  ret i64 %u
}
; Each round passes its arguments on, turned around.
define internal i64 @turned(i64 %n, i64 %b, i64 %c, i64 %d, i64 %e, i64 %f, i64 %g) noinline {
  call void @note(i64 %e)
  call void @note(i64 %g)
  %done = icmp eq i64 %n, 0
  br i1 %done, label %end, label %again
again:
  %m = sub i64 %n, 1
  %r = musttail call i64 @turned(i64 %m, i64 %b, i64 %c, i64 %d, i64 %f, i64 %g, i64 %e)
  ret i64 %r
end:
  %x = mul i64 %e, 100
  %y = mul i64 %f, 10
  %z = add i64 %x, %y
  %w = add i64 %z, %g
  ret i64 %w
}
define i32 @main() {
  %p = alloca i64
  store i64 77, ptr %p
  %a = call i64 @later(i32 1, i32 2, i32 3, i32 4, i8 -5, i16 -6, double 7.0, float -8.0, ptr %p, i64 9)
  %b = call i64 @around(i64 1, i64 2, i64 3, i64 4, i64 5, i64 6, i64 4)
  %c = call i64 @turned(i64 4, i64 0, i64 0, i64 0, i64 1, i64 2, i64 3)
  %a1 = icmp ne i64 %a, 65539
  %b1 = icmp ne i64 %b, 2597
  %c1 = icmp ne i64 %c, 231
  %s = load volatile i64, ptr @seen
  %d1 = icmp ne i64 %s, 8461185521452
  %x1 = or i1 %a1, %b1
  %x2 = or i1 %x1, %c1
  %x3 = or i1 %x2, %d1
  %r = zext i1 %x3 to i32
  ret i32 %r
}
