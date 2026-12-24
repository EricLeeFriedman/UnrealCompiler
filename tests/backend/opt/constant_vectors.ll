; Conversions and shuffles of constant vectors are done while compiling.
; gone: fpext|shufflevector|sitofp|zext <
target triple = "x86_64-pc-windows-msvc"

define <2 x double> @wide(<2 x double> %x) noinline {
  %s = shufflevector <4 x float> <float 1.0, float 2.5, float 3.0, float 4.0>, <4 x float> undef, <2 x i32> <i32 2, i32 1>
  %a = fpext <2 x float> %s to <2 x double>
  %z = fpext <2 x float> zeroinitializer to <2 x double>
  %b = fadd <2 x double> %x, %a
  %c = fsub <2 x double> %b, %z
  ret <2 x double> %c
}
define <4 x float> @numbers(<4 x float> %x) noinline {
  %a = sitofp <4 x i32> <i32 1, i32 -2, i32 3, i32 4> to <4 x float>
  %same = shufflevector <4 x float> %x, <4 x float> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 3>
  %b = fadd <4 x float> %same, %a
  ret <4 x float> %b
}
define <4 x i32> @both(<4 x i32> %x) noinline {
  %a = shufflevector <4 x i32> <i32 1, i32 2, i32 3, i32 4>, <4 x i32> <i32 5, i32 6, i32 7, i32 8>, <4 x i32> <i32 7, i32 0, i32 5, i32 2>
  %n = zext <4 x i16> <i16 -1, i16 0, i16 1, i16 2> to <4 x i32>
  %b = add <4 x i32> %x, %a
  %c = xor <4 x i32> %b, %n
  ret <4 x i32> %c
}
define i32 @main() {
  %a = call <2 x double> @wide(<2 x double> <double 1.0, double 2.0>)
  %b = call <4 x float> @numbers(<4 x float> <float 1.0, float 2.0, float 3.0, float 4.0>)
  %c = call <4 x i32> @both(<4 x i32> <i32 10, i32 20, i32 30, i32 40>)
  %x = fcmp oeq <2 x double> %a, <double 4.0, double 4.5>
  %y = fcmp oeq <4 x float> %b, <float 2.0, float 0.0, float 6.0, float 8.0>
  %z = icmp eq <4 x i32> %c, <i32 65517, i32 21, i32 37, i32 41>
  %xs = bitcast <2 x i1> %x to i2
  %ys = bitcast <4 x i1> %y to i4
  %zs = bitcast <4 x i1> %z to i4
  %x1 = icmp eq i2 %xs, -1
  %y1 = icmp eq i4 %ys, -1
  %z1 = icmp eq i4 %zs, -1
  %p = and i1 %x1, %y1
  %q = and i1 %p, %z1
  %r = select i1 %q, i32 0, i32 1
  ret i32 %r
}
