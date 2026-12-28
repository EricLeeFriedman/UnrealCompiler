; A double in both lanes of a vector is made by one instruction, and what is done to that vector knows of the second lane.
target triple = "x86_64-pc-windows-msvc"

@d = internal global [2 x double] [double 3.0, double 5.0], align 16

; (The first lane is another number then, and the second stays.)
define internal double @other_first(i64 %x, i64 %y) noinline {
  %a = sitofp i64 %x to double
  %b = sitofp i64 %y to double
  %v = insertelement <2 x double> undef, double %a, i64 0
  %s = shufflevector <2 x double> %v, <2 x double> undef, <2 x i32> zeroinitializer
  %o = insertelement <2 x double> %s, double %b, i64 0
  %p = fmul <2 x double> %o, <double 10.0, double 1.0>
  %l = extractelement <2 x double> %p, i64 0
  %h = extractelement <2 x double> %p, i64 1
  %t = shufflevector <2 x double> %o, <2 x double> %p, <2 x i32> <i32 1, i32 2>
  %th = extractelement <2 x double> %t, i64 0
  %lh = fadd double %l, %h
  %r = fadd double %lh, %th
  ret double %r
}
; (The number itself, the vector it is first in, and the one of both.)
define internal double @all_three(ptr %p) noinline {
  %a = load double, ptr %p, align 8
  %v = insertelement <2 x double> undef, double %a, i64 0
  %s = shufflevector <2 x double> %v, <2 x double> undef, <2 x i32> zeroinitializer
  %w = insertelement <2 x double> %v, double 7.0, i64 1
  %m = fmul <2 x double> %s, %w
  %l = extractelement <2 x double> %m, i64 0
  %h = extractelement <2 x double> %m, i64 1
  %d = fsub double %h, %l
  %r = fadd double %d, %a
  ret double %r
}
define i32 @main() {
  %a = call double @other_first(i64 2, i64 3)
  %b = call double @all_three(ptr @d)
  %a1 = fcmp oeq double %a, 34.0
  %b1 = fcmp oeq double %b, 15.0
  %k = and i1 %a1, %b1
  %e = select i1 %k, i32 0, i32 1
  ret i32 %e
}
