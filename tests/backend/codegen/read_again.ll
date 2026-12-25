; expect: 0
; optimized bytes 1: 66440f584a40
; optimized bytes 1: 440f105260
; Twelve vectors that a block loads and uses twice, with registers for fewer. One that has to leave its register is not written to the
; frame but read again from where it was loaded, unless something may have been stored there since (which is so in @stored, where q is
; p + 16), or the load is volatile.
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.35220"

@out = global [2 x double] zeroinitializer, align 16
@numbers = global [24 x double] [double 1.0, double 2.0, double 3.0, double -1.0, double 2.0, double 1.0, double -2.0, double 3.0, double 1.0, double 2.0, double -1.0, double 1.0, double 2.0, double 1.0, double -1.0, double 1.0, double 2.0, double -2.0, double 1.0, double 1.0, double 3.0, double -1.0, double 1.0, double 2.0], align 16

define void @aligned(ptr %o, ptr %p, ptr %q) noinline {
  %p0 = getelementptr <2 x double>, ptr %p, i64 0
  %x0 = load <2 x double>, ptr %p0, align 16
  %p1 = getelementptr <2 x double>, ptr %p, i64 1
  %x1 = load <2 x double>, ptr %p1, align 16
  %p2 = getelementptr <2 x double>, ptr %p, i64 2
  %x2 = load <2 x double>, ptr %p2, align 16
  %p3 = getelementptr <2 x double>, ptr %p, i64 3
  %x3 = load <2 x double>, ptr %p3, align 16
  %p4 = getelementptr <2 x double>, ptr %p, i64 4
  %x4 = load <2 x double>, ptr %p4, align 16
  %p5 = getelementptr <2 x double>, ptr %p, i64 5
  %x5 = load <2 x double>, ptr %p5, align 16
  %p6 = getelementptr <2 x double>, ptr %p, i64 6
  %x6 = load <2 x double>, ptr %p6, align 16
  %p7 = getelementptr <2 x double>, ptr %p, i64 7
  %x7 = load <2 x double>, ptr %p7, align 16
  %p8 = getelementptr <2 x double>, ptr %p, i64 8
  %x8 = load <2 x double>, ptr %p8, align 16
  %p9 = getelementptr <2 x double>, ptr %p, i64 9
  %x9 = load <2 x double>, ptr %p9, align 16
  %p10 = getelementptr <2 x double>, ptr %p, i64 10
  %x10 = load <2 x double>, ptr %p10, align 16
  %p11 = getelementptr <2 x double>, ptr %p, i64 11
  %x11 = load <2 x double>, ptr %p11, align 16
  %a1 = fadd <2 x double> %x0, %x1
  %a2 = fadd <2 x double> %a1, %x2
  %a3 = fadd <2 x double> %a2, %x3
  %a4 = fadd <2 x double> %a3, %x4
  %a5 = fadd <2 x double> %a4, %x5
  %a6 = fadd <2 x double> %a5, %x6
  %a7 = fadd <2 x double> %a6, %x7
  %a8 = fadd <2 x double> %a7, %x8
  %a9 = fadd <2 x double> %a8, %x9
  %a10 = fadd <2 x double> %a9, %x10
  %a11 = fadd <2 x double> %a10, %x11
  %b1 = fsub <2 x double> %x0, %x1
  %c1 = fmul <2 x double> %b1, %x0
  %b2 = fsub <2 x double> %c1, %x2
  %c2 = fmul <2 x double> %b2, %x1
  %b3 = fsub <2 x double> %c2, %x3
  %c3 = fmul <2 x double> %b3, %x2
  %b4 = fsub <2 x double> %c3, %x4
  %c4 = fmul <2 x double> %b4, %x3
  %b5 = fsub <2 x double> %c4, %x5
  %c5 = fmul <2 x double> %b5, %x4
  %b6 = fsub <2 x double> %c5, %x6
  %c6 = fmul <2 x double> %b6, %x5
  %b7 = fsub <2 x double> %c6, %x7
  %c7 = fmul <2 x double> %b7, %x6
  %b8 = fsub <2 x double> %c7, %x8
  %c8 = fmul <2 x double> %b8, %x7
  %b9 = fsub <2 x double> %c8, %x9
  %c9 = fmul <2 x double> %b9, %x8
  %b10 = fsub <2 x double> %c9, %x10
  %c10 = fmul <2 x double> %b10, %x9
  %b11 = fsub <2 x double> %c10, %x11
  %c11 = fmul <2 x double> %b11, %x10
  %r = fadd <2 x double> %a11, %c11
  store <2 x double> %r, ptr %o, align 8
  ret void
}

define void @anywhere(ptr %o, ptr %p, ptr %q) noinline {
  %p0 = getelementptr <2 x double>, ptr %p, i64 0
  %x0 = load <2 x double>, ptr %p0, align 8
  %p1 = getelementptr <2 x double>, ptr %p, i64 1
  %x1 = load <2 x double>, ptr %p1, align 8
  %p2 = getelementptr <2 x double>, ptr %p, i64 2
  %x2 = load <2 x double>, ptr %p2, align 8
  %p3 = getelementptr <2 x double>, ptr %p, i64 3
  %x3 = load <2 x double>, ptr %p3, align 8
  %p4 = getelementptr <2 x double>, ptr %p, i64 4
  %x4 = load <2 x double>, ptr %p4, align 8
  %p5 = getelementptr <2 x double>, ptr %p, i64 5
  %x5 = load <2 x double>, ptr %p5, align 8
  %p6 = getelementptr <2 x double>, ptr %p, i64 6
  %x6 = load <2 x double>, ptr %p6, align 8
  %p7 = getelementptr <2 x double>, ptr %p, i64 7
  %x7 = load <2 x double>, ptr %p7, align 8
  %p8 = getelementptr <2 x double>, ptr %p, i64 8
  %x8 = load <2 x double>, ptr %p8, align 8
  %p9 = getelementptr <2 x double>, ptr %p, i64 9
  %x9 = load <2 x double>, ptr %p9, align 8
  %p10 = getelementptr <2 x double>, ptr %p, i64 10
  %x10 = load <2 x double>, ptr %p10, align 8
  %p11 = getelementptr <2 x double>, ptr %p, i64 11
  %x11 = load <2 x double>, ptr %p11, align 8
  %a1 = fadd <2 x double> %x0, %x1
  %a2 = fadd <2 x double> %a1, %x2
  %a3 = fadd <2 x double> %a2, %x3
  %a4 = fadd <2 x double> %a3, %x4
  %a5 = fadd <2 x double> %a4, %x5
  %a6 = fadd <2 x double> %a5, %x6
  %a7 = fadd <2 x double> %a6, %x7
  %a8 = fadd <2 x double> %a7, %x8
  %a9 = fadd <2 x double> %a8, %x9
  %a10 = fadd <2 x double> %a9, %x10
  %a11 = fadd <2 x double> %a10, %x11
  %b1 = fsub <2 x double> %x0, %x1
  %c1 = fmul <2 x double> %b1, %x0
  %b2 = fsub <2 x double> %c1, %x2
  %c2 = fmul <2 x double> %b2, %x1
  %b3 = fsub <2 x double> %c2, %x3
  %c3 = fmul <2 x double> %b3, %x2
  %b4 = fsub <2 x double> %c3, %x4
  %c4 = fmul <2 x double> %b4, %x3
  %b5 = fsub <2 x double> %c4, %x5
  %c5 = fmul <2 x double> %b5, %x4
  %b6 = fsub <2 x double> %c5, %x6
  %c6 = fmul <2 x double> %b6, %x5
  %b7 = fsub <2 x double> %c6, %x7
  %c7 = fmul <2 x double> %b7, %x6
  %b8 = fsub <2 x double> %c7, %x8
  %c8 = fmul <2 x double> %b8, %x7
  %b9 = fsub <2 x double> %c8, %x9
  %c9 = fmul <2 x double> %b9, %x8
  %b10 = fsub <2 x double> %c9, %x10
  %c10 = fmul <2 x double> %b10, %x9
  %b11 = fsub <2 x double> %c10, %x11
  %c11 = fmul <2 x double> %b11, %x10
  %r = fadd <2 x double> %a11, %c11
  store <2 x double> %r, ptr %o, align 8
  ret void
}

define void @stored(ptr %o, ptr %p, ptr %q) noinline {
  %p0 = getelementptr <2 x double>, ptr %p, i64 0
  %x0 = load <2 x double>, ptr %p0, align 16
  %p1 = getelementptr <2 x double>, ptr %p, i64 1
  %x1 = load <2 x double>, ptr %p1, align 16
  %p2 = getelementptr <2 x double>, ptr %p, i64 2
  %x2 = load <2 x double>, ptr %p2, align 16
  %p3 = getelementptr <2 x double>, ptr %p, i64 3
  %x3 = load <2 x double>, ptr %p3, align 16
  %p4 = getelementptr <2 x double>, ptr %p, i64 4
  %x4 = load <2 x double>, ptr %p4, align 16
  %p5 = getelementptr <2 x double>, ptr %p, i64 5
  %x5 = load <2 x double>, ptr %p5, align 16
  %p6 = getelementptr <2 x double>, ptr %p, i64 6
  %x6 = load <2 x double>, ptr %p6, align 16
  %p7 = getelementptr <2 x double>, ptr %p, i64 7
  %x7 = load <2 x double>, ptr %p7, align 16
  %p8 = getelementptr <2 x double>, ptr %p, i64 8
  %x8 = load <2 x double>, ptr %p8, align 16
  %p9 = getelementptr <2 x double>, ptr %p, i64 9
  %x9 = load <2 x double>, ptr %p9, align 16
  %p10 = getelementptr <2 x double>, ptr %p, i64 10
  %x10 = load <2 x double>, ptr %p10, align 16
  %p11 = getelementptr <2 x double>, ptr %p, i64 11
  %x11 = load <2 x double>, ptr %p11, align 16
  %a1 = fadd <2 x double> %x0, %x1
  %a2 = fadd <2 x double> %a1, %x2
  %a3 = fadd <2 x double> %a2, %x3
  %a4 = fadd <2 x double> %a3, %x4
  %a5 = fadd <2 x double> %a4, %x5
  %a6 = fadd <2 x double> %a5, %x6
  %a7 = fadd <2 x double> %a6, %x7
  %a8 = fadd <2 x double> %a7, %x8
  %a9 = fadd <2 x double> %a8, %x9
  %a10 = fadd <2 x double> %a9, %x10
  %a11 = fadd <2 x double> %a10, %x11
  store <2 x double> %a11, ptr %q, align 8
  %b1 = fsub <2 x double> %x0, %x1
  %c1 = fmul <2 x double> %b1, %x0
  %b2 = fsub <2 x double> %c1, %x2
  %c2 = fmul <2 x double> %b2, %x1
  %b3 = fsub <2 x double> %c2, %x3
  %c3 = fmul <2 x double> %b3, %x2
  %b4 = fsub <2 x double> %c3, %x4
  %c4 = fmul <2 x double> %b4, %x3
  %b5 = fsub <2 x double> %c4, %x5
  %c5 = fmul <2 x double> %b5, %x4
  %b6 = fsub <2 x double> %c5, %x6
  %c6 = fmul <2 x double> %b6, %x5
  %b7 = fsub <2 x double> %c6, %x7
  %c7 = fmul <2 x double> %b7, %x6
  %b8 = fsub <2 x double> %c7, %x8
  %c8 = fmul <2 x double> %b8, %x7
  %b9 = fsub <2 x double> %c8, %x9
  %c9 = fmul <2 x double> %b9, %x8
  %b10 = fsub <2 x double> %c9, %x10
  %c10 = fmul <2 x double> %b10, %x9
  %b11 = fsub <2 x double> %c10, %x11
  %c11 = fmul <2 x double> %b11, %x10
  %r = fadd <2 x double> %a11, %c11
  store <2 x double> %r, ptr %o, align 8
  ret void
}

define void @watched(ptr %o, ptr %p, ptr %q) noinline {
  %p0 = getelementptr <2 x double>, ptr %p, i64 0
  %x0 = load volatile <2 x double>, ptr %p0, align 16
  %p1 = getelementptr <2 x double>, ptr %p, i64 1
  %x1 = load volatile <2 x double>, ptr %p1, align 16
  %p2 = getelementptr <2 x double>, ptr %p, i64 2
  %x2 = load volatile <2 x double>, ptr %p2, align 16
  %p3 = getelementptr <2 x double>, ptr %p, i64 3
  %x3 = load volatile <2 x double>, ptr %p3, align 16
  %p4 = getelementptr <2 x double>, ptr %p, i64 4
  %x4 = load volatile <2 x double>, ptr %p4, align 16
  %p5 = getelementptr <2 x double>, ptr %p, i64 5
  %x5 = load volatile <2 x double>, ptr %p5, align 16
  %p6 = getelementptr <2 x double>, ptr %p, i64 6
  %x6 = load volatile <2 x double>, ptr %p6, align 16
  %p7 = getelementptr <2 x double>, ptr %p, i64 7
  %x7 = load volatile <2 x double>, ptr %p7, align 16
  %p8 = getelementptr <2 x double>, ptr %p, i64 8
  %x8 = load volatile <2 x double>, ptr %p8, align 16
  %p9 = getelementptr <2 x double>, ptr %p, i64 9
  %x9 = load volatile <2 x double>, ptr %p9, align 16
  %p10 = getelementptr <2 x double>, ptr %p, i64 10
  %x10 = load volatile <2 x double>, ptr %p10, align 16
  %p11 = getelementptr <2 x double>, ptr %p, i64 11
  %x11 = load volatile <2 x double>, ptr %p11, align 16
  %a1 = fadd <2 x double> %x0, %x1
  %a2 = fadd <2 x double> %a1, %x2
  %a3 = fadd <2 x double> %a2, %x3
  %a4 = fadd <2 x double> %a3, %x4
  %a5 = fadd <2 x double> %a4, %x5
  %a6 = fadd <2 x double> %a5, %x6
  %a7 = fadd <2 x double> %a6, %x7
  %a8 = fadd <2 x double> %a7, %x8
  %a9 = fadd <2 x double> %a8, %x9
  %a10 = fadd <2 x double> %a9, %x10
  %a11 = fadd <2 x double> %a10, %x11
  %b1 = fsub <2 x double> %x0, %x1
  %c1 = fmul <2 x double> %b1, %x0
  %b2 = fsub <2 x double> %c1, %x2
  %c2 = fmul <2 x double> %b2, %x1
  %b3 = fsub <2 x double> %c2, %x3
  %c3 = fmul <2 x double> %b3, %x2
  %b4 = fsub <2 x double> %c3, %x4
  %c4 = fmul <2 x double> %b4, %x3
  %b5 = fsub <2 x double> %c4, %x5
  %c5 = fmul <2 x double> %b5, %x4
  %b6 = fsub <2 x double> %c5, %x6
  %c6 = fmul <2 x double> %b6, %x5
  %b7 = fsub <2 x double> %c6, %x7
  %c7 = fmul <2 x double> %b7, %x6
  %b8 = fsub <2 x double> %c7, %x8
  %c8 = fmul <2 x double> %b8, %x7
  %b9 = fsub <2 x double> %c8, %x9
  %c9 = fmul <2 x double> %b9, %x8
  %b10 = fsub <2 x double> %c9, %x10
  %c10 = fmul <2 x double> %b10, %x9
  %b11 = fsub <2 x double> %c10, %x11
  %c11 = fmul <2 x double> %b11, %x10
  %r = fadd <2 x double> %a11, %c11
  store <2 x double> %r, ptr %o, align 8
  ret void
}

define i32 @right(double %a, double %b) noinline {
  %x = load double, ptr @out, align 8
  %p = getelementptr double, ptr @out, i64 1
  %y = load double, ptr %p, align 8
  %e = fcmp oeq double %x, %a
  %f = fcmp oeq double %y, %b
  %g = and i1 %e, %f
  %r = select i1 %g, i32 0, i32 1
  ret i32 %r
}

define i32 @main() {
  %q = getelementptr double, ptr @numbers, i64 2
  call void @aligned(ptr @out, ptr @numbers, ptr %q)
  %r0 = call i32 @right(double 486.0, double -115.0)
  call void @anywhere(ptr @out, ptr @numbers, ptr %q)
  %r1 = call i32 @right(double 486.0, double -115.0)
  call void @watched(ptr @out, ptr @numbers, ptr %q)
  %r2 = call i32 @right(double 486.0, double -115.0)
  call void @stored(ptr @out, ptr @numbers, ptr %q)
  %r3 = call i32 @right(double 486.0, double -115.0)
  %s1 = shl i32 %r1, 1
  %s2 = shl i32 %r2, 2
  %s3 = shl i32 %r3, 3
  %t1 = or i32 %r0, %s1
  %t2 = or i32 %t1, %s2
  %t3 = or i32 %t2, %s3
  ret i32 %t3
}
