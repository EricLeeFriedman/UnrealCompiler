; The smaller of a number and a constant is one instruction, however often the constant is written, and a clamp that
; chooses between the addresses of three numbers chooses between the numbers.
; count 0: alloca
; count 0: phi
; count 3: = select i1
; gone: ^  br i1
target triple = "x86_64-pc-windows-msvc"

define internal double @at_most(double %x) noinline {
  %c = fcmp ogt double %x, 0x3F9EB851EB851EB8
  br i1 %c, label %end, label %same
same:
  br label %end
end:
  %r = phi double [ 0x3F9EB851EB851EB8, %0 ], [ %x, %same ]
  ret double %r
}
define internal float @clamp(float %x, float %low, float %high) noinline {
entry:
  %px = alloca float, align 4
  %pl = alloca float, align 4
  %ph = alloca float, align 4
  store float %x, ptr %px
  store float %low, ptr %pl
  store float %high, ptr %ph
  %below = fcmp olt float %x, %low
  br i1 %below, label %end, label %inside
inside:
  %under = fcmp olt float %x, %high
  br i1 %under, label %yes, label %no
yes:
  br label %both
no:
  br label %both
both:
  %q = phi ptr [ %px, %yes ], [ %ph, %no ]
  br label %end
end:
  %p = phi ptr [ %pl, %entry ], [ %q, %both ]
  %r = load float, ptr %p
  ret float %r
}
define i32 @main() {
  %a = call double @at_most(double 1.0)
  %b = call double @at_most(double -2.0)
  %n = call double @at_most(double 0x7FF8000000000000)
  %c = call float @clamp(float 5.0, float 1.0, float 3.0)
  %d = call float @clamp(float 0.0, float 1.0, float 3.0)
  %e = call float @clamp(float 2.0, float 1.0, float 3.0)
  ; (With the bounds the wrong way round the lower one is asked first; what is no number is the upper one.)
  %f = call float @clamp(float 2.0, float 4.0, float 1.0)
  %g = call float @clamp(float 0x7FF8000000000000, float 1.0, float 3.0)
  %a1 = fcmp oeq double %a, 0x3F9EB851EB851EB8
  %b1 = fcmp oeq double %b, -2.0
  %n1 = fcmp uno double %n, 0.0
  %c1 = fcmp oeq float %c, 3.0
  %d1 = fcmp oeq float %d, 1.0
  %e1 = fcmp oeq float %e, 2.0
  %f1 = fcmp oeq float %f, 4.0
  %g1 = fcmp oeq float %g, 3.0
  %k1 = and i1 %a1, %b1
  %k2 = and i1 %n1, %c1
  %k3 = and i1 %d1, %e1
  %k4 = and i1 %f1, %g1
  %k5 = and i1 %k1, %k2
  %k6 = and i1 %k3, %k4
  %k = and i1 %k5, %k6
  %x = xor i1 %k, true
  %z = zext i1 %x to i32
  ret i32 %z
}
