; What is added with the other sign is subtracted, and a * b + c is a product and a sum.
; gone: fneg|call .*fmuladd
target triple = "x86_64-pc-windows-msvc"

declare double @llvm.fmuladd.f64(double, double, double)
declare <2 x double> @llvm.fmuladd.v2f64(<2 x double>, <2 x double>, <2 x double>)
define double @one(double %a, double %b, double %c) noinline {
  %n = fneg double %b
  %x = fadd double %a, %n
  %m = fneg double %c
  %y = fsub double %x, %m
  %k = fneg double %y
  %z = fadd double %k, %a
  %r = call double @llvm.fmuladd.f64(double %z, double %b, double %c)
  ret double %r
}
define <2 x double> @two(<2 x double> %a, <2 x double> %b) noinline {
  %n = fneg <2 x double> %b
  %x = fadd <2 x double> %n, %a
  %r = call <2 x double> @llvm.fmuladd.v2f64(<2 x double> %x, <2 x double> %b, <2 x double> %a)
  ret <2 x double> %r
}
define i32 @main() {
  %a = call double @one(double 10.0, double 3.0, double 0.5)
  %b = call <2 x double> @two(<2 x double> <double 1.0, double 8.0>, <2 x double> <double 4.0, double 2.0>)
  %x = fcmp oeq double %a, 8.0
  %b0 = extractelement <2 x double> %b, i32 0
  %b1 = extractelement <2 x double> %b, i32 1
  %y = fcmp oeq double %b0, -11.0
  %z = fcmp oeq double %b1, 20.0
  %p = and i1 %x, %y
  %q = and i1 %p, %z
  %r = select i1 %q, i32 0, i32 1
  ret i32 %r
}
