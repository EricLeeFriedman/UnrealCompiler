; musttail calls whose results are returned, one of them as another type, and the blocks around them.
target triple = "x86_64-pc-windows-msvc"

define internal i32 @sum(ptr %p, i32 %n) {
  %v = load i32, ptr %p
  %r = add i32 %v, %n
  ret i32 %r
}

define internal double @half(double %x) {
  %r = fmul double %x, 5.000000e-01
  ret double %r
}

; The frame has a variable, and its register is saved: both are gone before the jump.
define internal i32 @pick(i1 %direct, ptr %p, i32 %n, ptr %f) {
  br i1 %direct, label %a, label %b
a:
  %x = musttail call i32 @sum(ptr %p, i32 %n)
  ret i32 %x
b:
  %y = musttail call i32 %f(ptr %p, i32 %n)
  ret i32 %y
}

define internal i32 @forward(ptr %p, i32 %n) {
  %slot = alloca i32
  %w = load volatile i32, ptr %p
  store volatile i32 %w, ptr %slot
  %q = call i32 @sum(ptr %slot, i32 %n)
  %m = add i32 %q, %w
  %r = musttail call i32 @sum(ptr %p, i32 %m)
  ret i32 %r
}

define internal double @forward_double(double %x) {
  %r = musttail call double @half(double %x)
  ret double %r
}

define i32 @main() {
  %v = alloca i32
  store i32 10, ptr %v
  %a = call i32 @sum(ptr %v, i32 1)
  %b = call i32 @forward(ptr %v, i32 2)
  %d = call double @forward_double(double 8.000000e+00)
  %e = fptosi double %d to i32
  %f = call i32 @apply(ptr @pick2, ptr %v)
  %s1 = sub i32 %a, 11
  %s2 = sub i32 %b, 32
  %s3 = sub i32 %e, 4
  %s4 = sub i32 %f, 28
  %t1 = or i32 %s1, %s2
  %t2 = or i32 %s3, %s4
  %t = or i32 %t1, %t2
  %bad = icmp ne i32 %t, 0
  %status = zext i1 %bad to i32
  ret i32 %status
}

define internal i32 @pick2(ptr %p, i32 %n) {
  %r = call i32 @choose(i1 false, ptr %p, i32 %n, ptr @sum)
  %s = call i32 @choose(i1 true, ptr %p, i32 %n, ptr null)
  %t = add i32 %r, %s
  ret i32 %t
}

define internal i32 @choose(i1 %direct, ptr %p, i32 %n, ptr %f) {
  %r = musttail call i32 @pick(i1 %direct, ptr %p, i32 %n, ptr %f)
  ret i32 %r
}

define internal i32 @apply(ptr %f, ptr %p) {
  %r = call i32 %f(ptr %p, i32 4)
  ret i32 %r
}
