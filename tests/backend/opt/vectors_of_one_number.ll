; A vector times ones is itself, and times minus ones its negative, which makes a subtraction of the sum around it. A
; shuffle of a shuffle of one vector is one shuffle, or none.
; count 1: = fmul
; count 1: = fsub
; count 0: = fadd
; count 1: = shufflevector
target triple = "x86_64-pc-windows-msvc"

@v = global <2 x double> <double 3.0, double 5.0>
@w = global <2 x double> <double 7.0, double 11.0>
@x = global <4 x i32> <i32 1, i32 2, i32 3, i32 4>

define double @signs(ptr %p, ptr %q) noinline {
  %a = load <2 x double>, ptr %p
  %b = load <2 x double>, ptr %q
  %ab = fmul <2 x double> %a, %b
  %one = fmul <2 x double> %ab, <double 1.0, double 1.0>
  %neg = fmul <2 x double> <double -1.0, double -1.0>, %b
  %s = fadd <2 x double> %one, %neg
  %d = fdiv <2 x double> %s, <double 1.0, double 1.0>
  %z = fsub <2 x double> %d, zeroinitializer
  %r = extractelement <2 x double> %z, i64 1
  ret double %r
}
define <4 x i32> @back(ptr %p) noinline {
  %x = load <4 x i32>, ptr %p
  %a = shufflevector <4 x i32> %x, <4 x i32> %x, <4 x i32> <i32 7, i32 2, i32 5, i32 0>
  %b = shufflevector <4 x i32> poison, <4 x i32> %a, <4 x i32> <i32 7, i32 6, i32 5, i32 4>
  ret <4 x i32> %b
}
define <4 x i32> @turned(ptr %p) noinline {
  %x = load <4 x i32>, ptr %p
  %a = shufflevector <4 x i32> %x, <4 x i32> poison, <4 x i32> <i32 1, i32 2, i32 3, i32 0>
  %b = shufflevector <4 x i32> %a, <4 x i32> %a, <4 x i32> <i32 5, i32 2, i32 3, i32 0>
  ret <4 x i32> %b
}
define i32 @main() {
  %r = call double @signs(ptr @v, ptr @w)
  %c = fcmp une double %r, 44.0
  %b = call <4 x i32> @back(ptr @x)
  %b0 = extractelement <4 x i32> %b, i64 0
  %b3 = extractelement <4 x i32> %b, i64 3
  %b03 = mul i32 %b0, 10
  %bb = add i32 %b03, %b3
  %cb = icmp ne i32 %bb, 14
  %t = call <4 x i32> @turned(ptr @x)
  %t0 = extractelement <4 x i32> %t, i64 0
  %t2 = extractelement <4 x i32> %t, i64 2
  %t02 = mul i32 %t0, 10
  %tt = add i32 %t02, %t2
  %ct = icmp ne i32 %tt, 31
  %o = or i1 %c, %cb
  %o1 = or i1 %o, %ct
  %z = zext i1 %o1 to i32
  ret i32 %z
}
