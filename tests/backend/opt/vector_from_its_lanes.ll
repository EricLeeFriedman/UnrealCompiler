; A vector that is put together from all lanes of another in their order is that one, and a shuffle of what is a constant in the lanes it
; takes is a constant.
; gone: insertelement
; gone: extractelement
; gone: shufflevector
target triple = "x86_64-pc-windows-msvc"

define <2 x double> @whole(<2 x double> %v) noinline {
  %a = extractelement <2 x double> %v, i64 0
  %b = extractelement <2 x double> %v, i64 1
  %x = insertelement <2 x double> undef, double %b, i64 1
  %y = insertelement <2 x double> %x, double %a, i64 0
  ret <2 x double> %y
}

define <2 x double> @nothing(double %n) noinline {
  %x = insertelement <2 x double> zeroinitializer, double %n, i64 0
  %y = shufflevector <2 x double> %x, <2 x double> undef, <2 x i32> <i32 1, i32 1>
  ret <2 x double> %y
}

@in = global <2 x double> <double 3.0, double 4.0>
@out = global [2 x <2 x double>] zeroinitializer

define i32 @main() {
  %v = load <2 x double>, ptr @in
  %w = call <2 x double> @whole(<2 x double> %v)
  store <2 x double> %w, ptr @out
  %z = call <2 x double> @nothing(double 7.0)
  %p = getelementptr i8, ptr @out, i64 16
  store <2 x double> %z, ptr %p
  %a = load double, ptr @out
  %q = getelementptr i8, ptr @out, i64 8
  %b = load double, ptr %q
  %r = getelementptr i8, ptr @out, i64 24
  %c = load double, ptr %r
  %e1 = fcmp une double %a, 3.0
  %e2 = fcmp une double %b, 4.0
  %e3 = fcmp une double %c, 0.0
  %f1 = or i1 %e1, %e2
  %f2 = or i1 %f1, %e3
  %s = zext i1 %f2 to i32
  ret i32 %s
}
