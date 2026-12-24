; A vector in a stack slot of 16 aligned bytes is read by the instruction that needs it, though the load does not say that it is aligned
; (mulpd xmm1, [rsp+30h] for the second), and a loop's counter is compared as 32 bits where it is: cmp ebx, edx.
; optimized bytes 1: 660f594c2430
; optimized bytes 1: 3bda
target triple = "x86_64-pc-windows-msvc"
@sum = internal global i32 0

define void @fill(ptr %p) noinline {
  store volatile double 2.0, ptr %p
  %q = getelementptr i8, ptr %p, i64 8
  store volatile double 3.0, ptr %q
  %r = getelementptr i8, ptr %p, i64 16
  store volatile double 4.0, ptr %r
  %s = getelementptr i8, ptr %p, i64 24
  store volatile double 5.0, ptr %s
  ret void
}

define <2 x double> @reads(<2 x double> %v) noinline {
  %room = alloca [32 x i8], align 16
  call void @fill(ptr %room)
  %a = load <2 x double>, ptr %room, align 1
  %q = getelementptr i8, ptr %room, i64 16
  %b = load <2 x double>, ptr %q, align 1
  %x = fmul <2 x double> %v, %b
  %y = fadd <2 x double> %x, %a
  ret <2 x double> %y
}

; Not aligned: eight bytes on.
define <2 x double> @between(<2 x double> %v) noinline {
  %room = alloca [32 x i8], align 16
  call void @fill(ptr %room)
  %q = getelementptr i8, ptr %room, i64 8
  %b = load <2 x double>, ptr %q, align 1
  %x = fmul <2 x double> %v, %b
  ret <2 x double> %x
}

define internal i32 @add(i64 %x, i64 %y) noinline {
  %a = load volatile i32, ptr @sum
  %t = trunc i64 %x to i32
  %b = add i32 %a, %t
  store volatile i32 %b, ptr @sum
  ret i32 %t
}

define void @counts(ptr %n) noinline {
entry:
  br label %head
head:
  %i = phi i64 [ 0, %entry ], [ %j, %next ]
  %most = load volatile i32, ptr %n
  %w = sext i32 %most to i64
  %t = trunc i64 %i to i32
  %in = icmp slt i32 %t, %most
  br i1 %in, label %next, label %out
out:
  %u = call i32 @add(i64 1000, i64 %w)
  br label %next
next:
  %j = add nsw i64 %i, 1
  %d = call i32 @add(i64 %j, i64 0)
  %more = icmp slt i32 %d, 5
  br i1 %more, label %head, label %done
done:
  ret void
}

@out = global [2 x <2 x double>] zeroinitializer
@n = global i32 4

define i32 @main() {
  %v = call <2 x double> @reads(<2 x double> <double 10.0, double 100.0>)   ; 42, 503
  %w = call <2 x double> @between(<2 x double> %v)                          ; 126, 2012
  store <2 x double> %w, ptr @out
  %a = load double, ptr @out
  %q = getelementptr i8, ptr @out, i64 8
  %b = load double, ptr %q
  %e1 = fcmp une double %a, 126.0
  %e2 = fcmp une double %b, 2012.0
  %f1 = or i1 %e1, %e2
  call void @counts(ptr @n)
  %s = load volatile i32, ptr @sum
  %e3 = icmp ne i32 %s, 1015
  %f2 = or i1 %f1, %e3
  %r = zext i1 %f2 to i32
  ret i32 %r
}
