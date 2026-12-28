; The sums of two products each may be packed in two ways: the two products of a sum, or the sums that are stored next to each other. That
; which takes less is done: here the second, with loads and stores of pairs.
; count 4: = fmul <2 x double>
; count 2: = fadd <2 x double>
; count 2: store <2 x double>
; gone: = fadd double
target triple = "x86_64-pc-windows-msvc"

@a = internal global [4 x double] [double 1.0, double 2.0, double 3.0, double 4.0], align 16
@b = internal global [4 x double] [double 10.0, double 20.0, double 30.0, double 40.0], align 16
@r = internal global [4 x double] zeroinitializer, align 16

define void @blend(ptr %r, ptr %a, ptr %b, double %x, double %y) noinline {
  %a1 = getelementptr i8, ptr %a, i64 8
  %a2 = getelementptr i8, ptr %a, i64 16
  %a3 = getelementptr i8, ptr %a, i64 24
  %b1 = getelementptr i8, ptr %b, i64 8
  %b2 = getelementptr i8, ptr %b, i64 16
  %b3 = getelementptr i8, ptr %b, i64 24
  %r1 = getelementptr i8, ptr %r, i64 8
  %r2 = getelementptr i8, ptr %r, i64 16
  %r3 = getelementptr i8, ptr %r, i64 24
  %va0 = load double, ptr %a, align 8
  %va1 = load double, ptr %a1, align 8
  %va2 = load double, ptr %a2, align 8
  %va3 = load double, ptr %a3, align 8
  %vb0 = load double, ptr %b, align 8
  %vb1 = load double, ptr %b1, align 8
  %vb2 = load double, ptr %b2, align 8
  %vb3 = load double, ptr %b3, align 8
  %p0 = fmul double %x, %va0
  %q0 = fmul double %y, %vb0
  %s0 = fadd double %p0, %q0
  %p1 = fmul double %x, %va1
  %q1 = fmul double %y, %vb1
  %s1 = fadd double %p1, %q1
  %p2 = fmul double %x, %va2
  %q2 = fmul double %y, %vb2
  %s2 = fadd double %p2, %q2
  %p3 = fmul double %x, %va3
  %q3 = fmul double %y, %vb3
  %s3 = fadd double %p3, %q3
  store double %s0, ptr %r, align 8
  store double %s1, ptr %r1, align 8
  store double %s2, ptr %r2, align 8
  store double %s3, ptr %r3, align 8
  ret void
}
define i32 @main() {
  call void @blend(ptr @r, ptr @a, ptr @b, double 2.0, double 0.5)
  %r1 = getelementptr i8, ptr @r, i64 8
  %r2 = getelementptr i8, ptr @r, i64 16
  %r3 = getelementptr i8, ptr @r, i64 24
  %v0 = load volatile double, ptr @r, align 8
  %v1 = load volatile double, ptr %r1, align 8
  %v2 = load volatile double, ptr %r2, align 8
  %v3 = load volatile double, ptr %r3, align 8
  %c0 = fcmp une double %v0, 7.0
  %c1 = fcmp une double %v1, 14.0
  %c2 = fcmp une double %v2, 21.0
  %c3 = fcmp une double %v3, 28.0
  %o0 = or i1 %c0, %c1
  %o1 = or i1 %o0, %c2
  %o2 = or i1 %o1, %c3
  %z = zext i1 %o2 to i32
  ret i32 %z
}
