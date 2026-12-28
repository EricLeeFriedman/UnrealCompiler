; Lanes in another order, or of two vectors, are not the vector they are from.
; count 2: ret <2 x double> %v[2-9]
target triple = "x86_64-pc-windows-msvc"

define <2 x double> @crossed(<2 x double> %v) noinline {
  %a = extractelement <2 x double> %v, i64 0
  %b = extractelement <2 x double> %v, i64 1
  %x = insertelement <2 x double> undef, double %b, i64 0
  %y = insertelement <2 x double> %x, double %a, i64 1
  ret <2 x double> %y
}

define <2 x double> @both(<2 x double> %v, <2 x double> %w) noinline {
  %a = extractelement <2 x double> %v, i64 0
  %b = extractelement <2 x double> %w, i64 1
  %x = insertelement <2 x double> undef, double %a, i64 0
  %y = insertelement <2 x double> %x, double %b, i64 1
  ret <2 x double> %y
}

@in = global <2 x double> <double 3.0, double 4.0>
@too = global <2 x double> <double 5.0, double 6.0>
@out = global <2 x double> zeroinitializer

define i32 @main() {
  %v = load <2 x double>, ptr @in
  %w = load <2 x double>, ptr @too
  %c = call <2 x double> @crossed(<2 x double> %v)
  %d = call <2 x double> @both(<2 x double> %c, <2 x double> %w)   ; 4, 6
  store <2 x double> %d, ptr @out
  %a = load double, ptr @out
  %q = getelementptr i8, ptr @out, i64 8
  %b = load double, ptr %q
  %e1 = fcmp une double %a, 4.0
  %e2 = fcmp une double %b, 6.0
  %f1 = or i1 %e1, %e2
  %s = zext i1 %f1 to i32
  ret i32 %s
}
