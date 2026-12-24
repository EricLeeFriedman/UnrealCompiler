; A product with numbers that are 1 or -1, by one bit of each, only turns signs: Unreal's sine and cosine of four numbers
; do that, and those of doubles. Not when the numbers are anything else, or when another bit is chosen too.
; count 2: fmul <
; want: xor <2 x i64>
target triple = "x86_64-pc-windows-msvc"

define <4 x float> @cosine(<4 x float> %x, <4 x float> %a) noinline {
  %c = fcmp ole <4 x float> %a, <float 1.5, float 1.5, float 1.5, float 1.5>
  %m = sext <4 x i1> %c to <4 x i32>
  %s = and <4 x i32> %m, <i32 -2147483648, i32 -2147483648, i32 -2147483648, i32 -2147483648>
  %n = xor <4 x i32> %s, <i32 -1082130432, i32 -1082130432, i32 1065353216, i32 1065353216>
  %by = bitcast <4 x i32> %n to <4 x float>
  %r = fmul <4 x float> %x, %by
  ret <4 x float> %r
}
define <2 x double> @with_sign_of(<2 x double> %x, <2 x double> %a) noinline {
  %b = bitcast <2 x double> %a to <2 x i64>
  %s = and <2 x i64> %b, <i64 -9223372036854775808, i64 -9223372036854775808>
  %n = or <2 x i64> %s, <i64 4607182418800017408, i64 4607182418800017408>
  %by = bitcast <2 x i64> %n to <2 x double>
  %r = fmul <2 x double> %by, %x
  ret <2 x double> %r
}
define <4 x float> @by_two(<4 x float> %x, <4 x i32> %b) noinline {
  %s = and <4 x i32> %b, <i32 -2147483648, i32 -2147483648, i32 -2147483648, i32 -2147483648>
  %n = xor <4 x i32> %s, <i32 1073741824, i32 1073741824, i32 1073741824, i32 1073741824>
  %by = bitcast <4 x i32> %n to <4 x float>
  %r = fmul <4 x float> %x, %by
  ret <4 x float> %r
}
define <4 x float> @and_a_half(<4 x float> %x, <4 x i32> %b) noinline {
  %s = and <4 x i32> %b, <i32 -2143289344, i32 -2143289344, i32 -2143289344, i32 -2143289344>
  %n = xor <4 x i32> %s, <i32 1065353216, i32 1065353216, i32 1065353216, i32 1065353216>
  %by = bitcast <4 x i32> %n to <4 x float>
  %r = fmul <4 x float> %x, %by
  ret <4 x float> %r
}
define i32 @main() {
  %a = call <4 x float> @cosine(<4 x float> <float 3.0, float 4.0, float 5.0, float 6.0>, <4 x float> <float 1.0, float 2.0, float 1.0, float 2.0>)
  %b = call <2 x double> @with_sign_of(<2 x double> <double 3.0, double -4.0>, <2 x double> <double -7.0, double -0.0>)
  %c = call <4 x float> @by_two(<4 x float> <float 3.0, float 4.0, float 5.0, float 6.0>, <4 x i32> <i32 -1, i32 1, i32 0, i32 -2147483648>)
  %d = call <4 x float> @and_a_half(<4 x float> <float 3.0, float 4.0, float 5.0, float 6.0>, <4 x i32> <i32 -1, i32 4194304, i32 0, i32 -2147483648>)
  %as = fcmp oeq <4 x float> %a, <float 3.0, float -4.0, float -5.0, float 6.0>
  %bs = fcmp oeq <2 x double> %b, <double -3.0, double 4.0>
  %cs = fcmp oeq <4 x float> %c, <float -6.0, float 8.0, float 10.0, float -12.0>
  %ds = fcmp oeq <4 x float> %d, <float -4.5, float 6.0, float 5.0, float -6.0>
  %ac = and <4 x i1> %as, %cs
  %acd = and <4 x i1> %ac, %ds
  %four = bitcast <4 x i1> %acd to i4
  %two = bitcast <2 x i1> %bs to i2
  %p = icmp eq i4 %four, -1
  %q = icmp eq i2 %two, -1
  %all = and i1 %p, %q
  %r = select i1 %all, i32 0, i32 1
  ret i32 %r
}
