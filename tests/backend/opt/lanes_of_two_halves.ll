; Shuffles of two lanes that take what others put together are of the vectors those took it from, as when a matrix is made
; from products. A vector of a constant with a number put into it is the constant where that number is not asked for.
; gone: insertelement
; count 3: = shufflevector
; Two comparisons joined as bits are there when the first is.
; gone: shl
target triple = "x86_64-pc-windows-msvc"

define <2 x double> @both(<2 x double> %a, <2 x double> %b) noinline {
  %x = shufflevector <2 x double> %a, <2 x double> undef, <2 x i32> <i32 1, i32 1>
  %y = shufflevector <2 x double> %b, <2 x double> %a, <2 x i32> <i32 0, i32 2>
  %z = shufflevector <2 x double> %x, <2 x double> %y, <2 x i32> <i32 0, i32 2>
  ret <2 x double> %z
}

define <2 x double> @zero(<2 x double> %a, double %n) noinline {
  %x = insertelement <2 x double> zeroinitializer, double %n, i32 0
  %y = shufflevector <2 x double> %x, <2 x double> %a, <2 x i32> <i32 1, i32 3>
  ret <2 x double> %y
}

; Of three vectors there is no one shuffle.
define <2 x double> @other(<2 x double> %a, <2 x double> %b) noinline {
  %x = shufflevector <2 x double> %a, <2 x double> %b, <2 x i32> <i32 1, i32 2>
  %y = fadd <2 x double> %x, %x
  ret <2 x double> %y
}

define i1 @any(i32 %m) noinline {
  %n = shl i32 %m, 2
  %all = or i32 %m, %n
  %r = icmp ne i32 %all, 0
  ret i1 %r
}

define i32 @main() {
  %a = call <2 x double> @both(<2 x double> <double 1.0, double 2.0>, <2 x double> <double 3.0, double 4.0>)   ; 2, 3
  %b = call <2 x double> @zero(<2 x double> <double 5.0, double 6.0>, double 7.0)                               ; 0, 6
  %c = call <2 x double> @other(<2 x double> <double 1.0, double 2.0>, <2 x double> <double 3.0, double 4.0>)  ; 4, 6
  %a0 = extractelement <2 x double> %a, i32 0
  %a1 = extractelement <2 x double> %a, i32 1
  %b0 = extractelement <2 x double> %b, i32 0
  %b1 = extractelement <2 x double> %b, i32 1
  %c0 = extractelement <2 x double> %c, i32 0
  %c1 = extractelement <2 x double> %c, i32 1
  %s0 = fmul double %a0, 10.0
  %s1 = fadd double %s0, %a1                 ; 23
  %s2 = fmul double %b0, 100.0
  %s3 = fadd double %b1, %s2                 ; 6
  %s4 = fmul double %c0, 10.0
  %s5 = fadd double %s4, %c1                 ; 46
  %t0 = fmul double %s1, 1000.0
  %t1 = fadd double %t0, %s3
  %t2 = fmul double %t1, 100.0
  %t3 = fadd double %t2, %s5
  %good = fcmp oeq double %t3, 2300646.0
  %one = call i1 @any(i32 1073741824)
  %none = call i1 @any(i32 0)
  %no = xor i1 %none, true
  %g1 = and i1 %good, %one
  %g2 = and i1 %g1, %no
  %bad = xor i1 %g2, true
  %r = zext i1 %bad to i32
  ret i32 %r
}
