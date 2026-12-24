; The same work on two doubles, or four floats, next to each other is done at once, from the loads to the stores. The third
; double of a vector is by itself, and so are numbers that something may have written in between. Where the result goes is
; not what is passed.
; count 1: fadd <2 x double>
; count 1: fsub <2 x double>
; count 3: fmul <2 x double>
; count 1: fmul <4 x float>
; count 4: fadd double
; gone: <double 0x4022000000000000, double 0x4022000000000000>
target triple = "x86_64-pc-windows-msvc"

@a = internal global [6 x double] [double 1.0, double 2.0, double 3.0, double 4.0, double 5.0, double 6.0], align 16
@f = internal global [8 x float] [float 1.0, float 2.0, float 3.0, float 4.0, float 5.0, float 6.0, float 7.0, float 8.0], align 16

define void @move(ptr sret([24 x i8]) align 8 %r, ptr %p, ptr %v, double %t) noinline {
  store <2 x double> <double 9.0, double 9.0>, ptr %r, align 8
  %v0 = load double, ptr %v
  %x = fmul double %v0, %t
  %p0 = load double, ptr %p
  %xs = fadd double %p0, %x
  store double %xs, ptr %r
  %v1p = getelementptr i8, ptr %v, i64 8
  %v1 = load double, ptr %v1p
  %y = fmul double %t, %v1
  %p1p = getelementptr i8, ptr %p, i64 8
  %p1 = load double, ptr %p1p
  %ys = fadd double %y, %p1
  %r1 = getelementptr i8, ptr %r, i64 8
  store double %ys, ptr %r1
  %v2p = getelementptr i8, ptr %v, i64 16
  %v2 = load double, ptr %v2p
  %z = fmul double %v2, %t
  %p2p = getelementptr i8, ptr %p, i64 16
  %p2 = load double, ptr %p2p
  %zs = fadd double %p2, %z
  %r2 = getelementptr i8, ptr %r, i64 16
  store double %zs, ptr %r2
  ret void
}
; (`q` may be `p` and a double further.)
define void @written(ptr %q, ptr %p, double %t) noinline {
  %a = load double, ptr %p
  %x = fadd double %a, %t
  store double %x, ptr %q
  %p1 = getelementptr i8, ptr %p, i64 8
  %b = load double, ptr %p1
  %y = fadd double %b, %t
  %q1 = getelementptr i8, ptr %q, i64 8
  store double %y, ptr %q1
  ret void
}
; (What the sum pays for is there for the product that is stored.)
define void @along(ptr sret([16 x i8]) align 8 %r, ptr %p, ptr %n) noinline {
  %p0 = load double, ptr %p
  %n0 = load double, ptr %n
  %x = fmul double %p0, %n0
  %p1p = getelementptr i8, ptr %p, i64 8
  %p1 = load double, ptr %p1p
  %n1p = getelementptr i8, ptr %n, i64 8
  %n1 = load double, ptr %n1p
  %y = fmul double %p1, %n1
  %d = fadd double %x, %y
  %nx = fmul double %n0, %d
  %ny = fmul double %n1, %d
  %rx = fsub double %p0, %nx
  %ry = fsub double %p1, %ny
  store double %rx, ptr %r
  %r1 = getelementptr i8, ptr %r, i64 8
  store double %ry, ptr %r1
  ret void
}
define void @color(ptr %p, float %s) noinline {
  %p1 = getelementptr i8, ptr %p, i64 4
  %p2 = getelementptr i8, ptr %p, i64 8
  %p3 = getelementptr i8, ptr %p, i64 12
  %a = load float, ptr %p
  %b = load float, ptr %p1
  %c = load float, ptr %p2
  %d = load float, ptr %p3
  %w = fmul float %a, %s
  %x = fmul float %s, %b
  %y = fmul float %c, %s
  %z = fmul float %d, %s
  store float %z, ptr %p3
  store float %w, ptr %p
  store float %x, ptr %p1
  store float %y, ptr %p2
  ret void
}
define i32 @main() {
  %r = alloca [3 x double], align 16
  %v = getelementptr i8, ptr @a, i64 24
  call void @move(ptr sret([24 x i8]) align 8 %r, ptr @a, ptr %v, double 2.0)
  %r2 = getelementptr i8, ptr %r, i64 16
  %m = load <2 x double>, ptr %r, align 16
  %z = load double, ptr %r2
  %m1 = fcmp oeq <2 x double> %m, <double 9.0, double 12.0>
  %z1 = fcmp oeq double %z, 15.0
  call void @along(ptr sret([16 x i8]) align 8 %r, ptr @a, ptr @a)
  %l = load <2 x double>, ptr %r, align 16
  %l1 = fcmp oeq <2 x double> %l, <double -4.0, double -8.0>
  %q = getelementptr i8, ptr @a, i64 8
  call void @written(ptr %q, ptr @a, double 10.0)
  %w = load <2 x double>, ptr %q, align 8
  %w1 = fcmp oeq <2 x double> %w, <double 11.0, double 21.0>
  call void @color(ptr @f, float 2.0)
  %c = load <4 x float>, ptr @f, align 16
  %c1 = fcmp oeq <4 x float> %c, <float 2.0, float 4.0, float 6.0, float 8.0>
  %k = and <2 x i1> %m1, %l1
  %k2 = and <2 x i1> %k, %w1
  %kb = bitcast <2 x i1> %k2 to i2
  %cb = bitcast <4 x i1> %c1 to i4
  %k3 = icmp eq i2 %kb, -1
  %k4 = icmp eq i4 %cb, -1
  %k5 = and i1 %k3, %k4
  %k6 = and i1 %k5, %z1
  %e = select i1 %k6, i32 0, i32 1
  ret i32 %e
}
