; Arithmetic whose result is known, and what only looks like it.
; gone: mul
; gone: sdiv
; gone: = zext
; want: shl i32 %v\d+, 3
; want: fadd double %v\d+, 0
target triple = "x86_64-pc-windows-msvc"
@out = global i32 0

define double @plus_zero(double %x) noinline {
  %r = fadd double %x, 0.0
  ret double %r
}
define i32 @times(i32 %x) noinline {
  %r = mul nsw i32 %x, 8
  ret i32 %r
}
define i32 @between(i32 %x) noinline {
  %a = add i32 %x, 5
  %b = sub i32 %a, 3
  %c = add i32 %b, -2
  %d = xor i32 %c, -1
  %e = xor i32 %d, -1
  ret i32 %e
}
define i32 @main() {
  %z = call double @plus_zero(double -0.0)
  %zb = bitcast double %z to i64
  %x1 = icmp eq i64 %zb, 0
  %t = call i32 @times(i32 -3)
  %x2 = icmp eq i32 %t, -24
  %b = call i32 @between(i32 9)
  %x3 = icmp eq i32 %b, 9
  %q = sdiv i32 -7, 2
  %x4 = icmp eq i32 %q, -3
  %w = zext i8 200 to i32
  %x5 = icmp eq i32 %w, 200
  %v = bitcast <4 x i32> <i32 1, i32 2, i32 3, i32 4> to <2 x i64>
  %l = extractelement <2 x i64> %v, i32 1
  %x6 = icmp eq i64 %l, 17179869187
  %a = and i1 %x1, %x2
  %c = and i1 %x3, %x4
  %d = and i1 %x5, %x6
  %e = and i1 %a, %c
  %g = and i1 %e, %d
  %r = select i1 %g, i32 0, i32 1
  ret i32 %r
}
