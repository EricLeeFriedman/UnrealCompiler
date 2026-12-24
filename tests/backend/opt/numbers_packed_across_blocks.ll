; Pairs of numbers stay pairs from one block to the next: around a loop, and where two ways meet. A fill that is written
; over right after is not there.
; count 2: phi <2 x double>
; count 2: fadd <2 x double>
; count 1: fsub <2 x double>
; gone: call void @llvm.memset
; gone: store double 0x0000000000000000
target triple = "x86_64-pc-windows-msvc"

@p = internal global [6 x double] [double 1.0, double 2.0, double 3.0, double 4.0, double 5.0, double 6.0], align 16

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

; (The sum of `n` vectors.)
define void @sum(ptr sret([24 x i8]) align 8 %r, ptr %a, i32 %n) noinline {
entry:
  br label %loop
loop:
  %i = phi i32 [ 0, %entry ], [ %in, %loop ]
  %x = phi double [ 0.0, %entry ], [ %xn, %loop ]
  %y = phi double [ 0.0, %entry ], [ %yn, %loop ]
  %z = phi double [ 0.0, %entry ], [ %zn, %loop ]
  %w = sext i32 %i to i64
  %at = getelementptr [24 x i8], ptr %a, i64 %w
  %at1 = getelementptr i8, ptr %at, i64 8
  %at2 = getelementptr i8, ptr %at, i64 16
  %ax = load double, ptr %at
  %ay = load double, ptr %at1
  %az = load double, ptr %at2
  %xn = fadd double %x, %ax
  %yn = fadd double %y, %ay
  %zn = fadd double %z, %az
  %in = add i32 %i, 1
  %more = icmp slt i32 %in, %n
  br i1 %more, label %loop, label %done
done:
  store double %xn, ptr %r
  %r1 = getelementptr i8, ptr %r, i64 8
  store double %yn, ptr %r1
  %r2 = getelementptr i8, ptr %r, i64 16
  store double %zn, ptr %r2
  ret void
}
; (Moved by `t`, or back when there is none.)
define void @either(ptr %q, ptr %v, double %t) noinline {
entry:
  %q1 = getelementptr i8, ptr %q, i64 8
  %v1 = getelementptr i8, ptr %v, i64 8
  %qx = load double, ptr %q
  %qy = load double, ptr %q1
  %vx = load double, ptr %v
  %vy = load double, ptr %v1
  %c = fcmp ogt double %t, 0.0
  br i1 %c, label %on, label %back
on:
  %ox = fmul double %vx, %t
  %oy = fmul double %vy, %t
  %ax = fadd double %qx, %ox
  %ay = fadd double %qy, %oy
  br label %end
back:
  %bx = fsub double %qx, %vx
  %by = fsub double %qy, %vy
  br label %end
end:
  %x = phi double [ %ax, %on ], [ %bx, %back ]
  %y = phi double [ %ay, %on ], [ %by, %back ]
  store double %x, ptr %q
  store double %y, ptr %q1
  ret void
}
define void @filled(ptr sret([24 x i8]) align 8 %r, double %x) noinline {
  call void @llvm.memset.p0.i64(ptr %r, i8 0, i64 24, i1 false)
  %r1 = getelementptr i8, ptr %r, i64 8
  %r2 = getelementptr i8, ptr %r, i64 16
  store double %x, ptr %r
  store double 1.0, ptr %r1
  store double 2.0, ptr %r2
  ret void
}
define i32 @main() {
  %r = alloca [3 x double], align 16
  %r2 = getelementptr i8, ptr %r, i64 16
  call void @sum(ptr sret([24 x i8]) align 8 %r, ptr @p, i32 2)
  %s = load <2 x double>, ptr %r, align 16
  %sz = load double, ptr %r2
  %s1 = fcmp oeq <2 x double> %s, <double 5.0, double 7.0>
  %s2 = fcmp oeq double %sz, 9.0
  %v = getelementptr i8, ptr @p, i64 24
  call void @either(ptr @p, ptr %v, double 2.0)
  %e = load <2 x double>, ptr @p, align 16
  %e1 = fcmp oeq <2 x double> %e, <double 9.0, double 12.0>
  call void @either(ptr @p, ptr %v, double 0.0)
  %f = load <2 x double>, ptr @p, align 16
  %f1 = fcmp oeq <2 x double> %f, <double 5.0, double 7.0>
  call void @filled(ptr sret([24 x i8]) align 8 %r, double 4.0)
  %g = load <2 x double>, ptr %r, align 16
  %gz = load double, ptr %r2
  %g1 = fcmp oeq <2 x double> %g, <double 4.0, double 1.0>
  %g2 = fcmp oeq double %gz, 2.0
  %k = and <2 x i1> %s1, %e1
  %k1 = and <2 x i1> %k, %f1
  %k2 = and <2 x i1> %k1, %g1
  %kb = bitcast <2 x i1> %k2 to i2
  %k3 = icmp eq i2 %kb, -1
  %k4 = and i1 %k3, %s2
  %k5 = and i1 %k4, %g2
  %x = select i1 %k5, i32 0, i32 1
  ret i32 %x
}
