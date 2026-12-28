; Two rotations that are blended: their numbers are loaded for the angle, then sines are called, and then all of them are wanted. They are
; loaded again, as registers that calls keep would each be saved and restored; and what is stored is worked out two at a time. A number
; that is loaded before a loop stays in its register over the calls in it.
; count 4: load <2 x double>
; count 4: fmul <2 x double>
; want: @scaled.*\n(?:.*\n)*?.*load double.*\n(?:.*\n)*?b[0-9]+:\n(?:.*phi.*\n)+(?!.*load)
; count 1: load double, ptr %v[0-9]+, align 32
target triple = "x86_64-pc-windows-msvc"
declare double @sin(double)
@a = internal global [4 x double] [double 1.0, double 2.0, double 3.0, double 4.0], align 16
@b = internal global [4 x double] [double 0.5, double 0.25, double 0.125, double 1.0], align 16
@r = internal global [4 x double] zeroinitializer, align 16

define void @blend(ptr %to, ptr %x, ptr %y) noinline {
  %x1p = getelementptr i8, ptr %x, i64 8
  %x2p = getelementptr i8, ptr %x, i64 16
  %x3p = getelementptr i8, ptr %x, i64 24
  %y1p = getelementptr i8, ptr %y, i64 8
  %y2p = getelementptr i8, ptr %y, i64 16
  %y3p = getelementptr i8, ptr %y, i64 24
  %x0 = load double, ptr %x, align 8
  %y0 = load double, ptr %y, align 8
  %x3 = load double, ptr %x3p, align 8
  %y3 = load double, ptr %y3p, align 8
  %m0 = fmul double %x0, %y0
  %m3 = fmul double %x3, %y3
  %angle = fsub double %m0, %m3
  %zero = fadd double %angle, 3.5
  %s = call double @sin(double %zero)
  %s1 = fadd double %s, 2.0
  %t = call double @sin(double %s)
  %t1 = fadd double %t, 3.0
  %xa = load double, ptr %x, align 8
  %xb = load double, ptr %x1p, align 8
  %xc = load double, ptr %x2p, align 8
  %xd = load double, ptr %x3p, align 8
  %ya = load double, ptr %y, align 8
  %yb = load double, ptr %y1p, align 8
  %yc = load double, ptr %y2p, align 8
  %yd = load double, ptr %y3p, align 8
  %pa = fmul double %s1, %xa
  %pb = fmul double %s1, %xb
  %pc = fmul double %s1, %xc
  %pd = fmul double %s1, %xd
  %qa = fmul double %t1, %ya
  %qb = fmul double %t1, %yb
  %qc = fmul double %t1, %yc
  %qd = fmul double %t1, %yd
  %ra = fadd double %pa, %qa
  %rb = fadd double %pb, %qb
  %rc = fadd double %pc, %qc
  %rd = fadd double %pd, %qd
  %to1 = getelementptr i8, ptr %to, i64 8
  %to2 = getelementptr i8, ptr %to, i64 16
  %to3 = getelementptr i8, ptr %to, i64 24
  store double %ra, ptr %to, align 8
  store double %rb, ptr %to1, align 8
  store double %rc, ptr %to2, align 8
  store double %rd, ptr %to3, align 8
  ret void
}

define double @scaled(ptr %p, i32 %n) noinline {
  %first = load double, ptr %p, align 32
  br label %loop
loop:
  %i = phi i32 [ 0, %0 ], [ %j, %loop ]
  %sum = phi double [ %first, %0 ], [ %next, %loop ]
  %s = call double @sin(double 0.0)
  %by = load double, ptr %p, align 32
  %part = fmul double %by, 2.0
  %more = fadd double %part, %s
  %next = fadd double %sum, %more
  %j = add i32 %i, 1
  %go = icmp slt i32 %j, %n
  br i1 %go, label %loop, label %done
done:
  ret double %next
}

define i32 @main() {
  call void @blend(ptr @r, ptr @a, ptr @b)
  %s = call double @scaled(ptr @a, i32 3)
  %r0 = load double, ptr @r
  %p1 = getelementptr i8, ptr @r, i64 24
  %r1 = load double, ptr %p1
  %x0 = fcmp une double %r0, 3.5
  %x1 = fcmp une double %r1, 11.0
  %x2 = fcmp une double %s, 7.0
  %y0 = or i1 %x0, %x1
  %y = or i1 %y0, %x2
  %r = zext i1 %y to i32
  ret i32 %r
}
