; Whether numbers are below -c or above c is one comparison of their absolute value, and so is whether they are inside; also with the limit
; on the left, and for doubles. Not with two different limits, nor when one of the two comparisons is asked for by itself.
; count 4: fcmp o(gt|ge|lt|le) <4 x float>
; count 1: fcmp o(gt|ge|lt|le) <2 x double>
; count 2: and <4 x i32> .*<i32 2147483647, i32 2147483647
target triple = "x86_64-pc-windows-msvc"

@n = global [4 x float] [float -5.0, float 3.0, float 0x7FF8000000000000, float 2.0], align 16
@d = global [2 x double] [double -5.0, double 0.5], align 16

define <4 x i32> @outside(<4 x float> %x) noinline {
  %a = fcmp olt <4 x float> %x, <float -3.0, float -3.0, float -3.0, float -3.0>
  %b = sext <4 x i1> %a to <4 x i32>
  %c = fcmp olt <4 x float> <float 3.0, float 3.0, float 3.0, float 3.0>, %x
  %e = sext <4 x i1> %c to <4 x i32>
  %r = or <4 x i32> %b, %e
  ret <4 x i32> %r
}

define <4 x i32> @inside(<4 x float> %x) noinline {
  %a = fcmp ole <4 x float> %x, <float 3.0, float 3.0, float 3.0, float 3.0>
  %c = fcmp oge <4 x float> %x, <float -3.0, float -3.0, float -3.0, float -3.0>
  %b = sext <4 x i1> %a to <4 x i32>
  %e = sext <4 x i1> %c to <4 x i32>
  %r = and <4 x i32> %e, %b
  ret <4 x i32> %r
}

define <4 x i32> @not_the_same(<4 x float> %x) noinline {
  %a = fcmp olt <4 x float> %x, <float -2.5, float -2.5, float -2.5, float -2.5>
  %c = fcmp ogt <4 x float> %x, <float 3.0, float 3.0, float 3.0, float 3.0>
  %b = sext <4 x i1> %a to <4 x i32>
  %e = sext <4 x i1> %c to <4 x i32>
  %r = or <4 x i32> %e, %b
  ret <4 x i32> %r
}

define <2 x i64> @doubles(<2 x double> %x) noinline {
  %a = fcmp olt <2 x double> %x, <double -3.0, double -3.0>
  %c = fcmp ogt <2 x double> %x, <double 3.0, double 3.0>
  %b = sext <2 x i1> %a to <2 x i64>
  %e = sext <2 x i1> %c to <2 x i64>
  %r = or <2 x i64> %e, %b
  ret <2 x i64> %r
}

define internal i32 @sum(<4 x i32> %v) {
  %a = extractelement <4 x i32> %v, i32 0
  %b = extractelement <4 x i32> %v, i32 1
  %c = extractelement <4 x i32> %v, i32 2
  %d = extractelement <4 x i32> %v, i32 3
  %b2 = mul i32 %b, 10
  %c2 = mul i32 %c, 100
  %d2 = mul i32 %d, 1000
  %s0 = add i32 %a, %b2
  %s1 = add i32 %s0, %c2
  %s2 = add i32 %s1, %d2
  ret i32 %s2
}

define i32 @main() {
  %x = load volatile <4 x float>, ptr @n, align 16
  %y = load volatile <2 x double>, ptr @d, align 16
  %o = call <4 x i32> @outside(<4 x float> %x)       ; -1, 0, 0, 0
  %i = call <4 x i32> @inside(<4 x float> %x)        ; 0, -1, 0, -1
  %s = call <4 x i32> @not_the_same(<4 x float> %x)  ; -1, 0, 0, 0
  %t = call <2 x i64> @doubles(<2 x double> %y)      ; -1, 0
  %o1 = call i32 @sum(<4 x i32> %o)
  %i1 = call i32 @sum(<4 x i32> %i)
  %s1 = call i32 @sum(<4 x i32> %s)
  %t0 = bitcast <2 x i64> %t to <4 x i32>
  %t1 = call i32 @sum(<4 x i32> %t0)
  %e0 = icmp ne i32 %o1, -1
  %e1 = icmp ne i32 %i1, -1010
  %e2 = icmp ne i32 %s1, -1
  %e3 = icmp ne i32 %t1, -11
  %f0 = or i1 %e0, %e1
  %f1 = or i1 %e2, %e3
  %f = or i1 %f0, %f1
  %r = zext i1 %f to i32
  ret i32 %r
}
