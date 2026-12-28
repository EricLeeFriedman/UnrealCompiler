; A constant is in a module as often as it is written. What is computed from the same ones is still computed once.
; count 1: fdiv <2 x double>
; count 1: fmul double
; gone: and i64
; Another number, or the same bits as another type, is not the same.
; count 2: fadd double
; count 1: fadd float
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define double @halves(<2 x double> %v, <2 x double> %w) noinline {
  %a = fdiv <2 x double> <double 1.0, double 2.0>, %v
  %x = fmul <2 x double> %a, %w
  %b = fdiv <2 x double> <double 1.0, double 2.0>, %v
  %y = fsub <2 x double> %b, %x
  %lo = extractelement <2 x double> %y, i64 0
  %hi = extractelement <2 x double> %y, i64 1
  %r = fsub double %lo, %hi
  ret double %r
}

define double @scalars(double %v, float %f, i64 %n) noinline {
  %a = fmul double %v, 3.5
  %b = fmul double %v, 3.5
  %m1 = and i64 %n, 1311768467463790320
  %m2 = and i64 %n, 1311768467463790320
  %m = sub i64 %m1, %m2
  %c = fadd double %v, 2.5
  %d = fadd double %v, -2.5
  %e = fadd float %f, 2.5
  %s = fsub double %a, %b
  %t = fsub double %c, %d
  %u = fpext float %e to double
  %z = sitofp i64 %m to double
  %q = fsub double %t, %u
  %w = fsub double %q, %s
  %r = fsub double %w, %z
  ret double %r
}

define i32 @main() {
  %a = call double @halves(<2 x double> <double 4.0, double 4.0>, <2 x double> <double 2.0, double 3.0>)
  %b = call double @scalars(double 1.0, float 0.5, i64 77)
  %a1 = fcmp une double %a, 0.75
  %b1 = fcmp une double %b, 2.0
  %n = or i1 %a1, %b1
  %r = zext i1 %n to i32
  ret i32 %r
}
