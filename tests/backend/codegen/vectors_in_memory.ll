; A vector whose address is a multiple of 16 is read by the instruction that uses it, and single lanes and shuffles of
; one vector are read from memory whatever its address is. Not past a store, not as the first operand of a subtraction,
; and not when the address says less.
target triple = "x86_64-pc-windows-msvc"

@d = global [6 x double] [double 1.0, double 2.0, double 4.0, double 8.0, double 16.0, double 32.0], align 16
@f = global [8 x float] [float 1.0, float 2.0, float 3.0, float 4.0, float 5.0, float 6.0, float 7.0, float 8.0], align 16
@n = global [8 x i32] [i32 1, i32 2, i32 3, i32 4, i32 50, i32 60, i32 70, i32 80], align 16
@s = global [8 x i16] [i16 1, i16 2, i16 3, i16 4, i16 5, i16 6, i16 -7, i16 8], align 16

define <2 x double> @add.first(ptr %p, <2 x double> %y) noinline #0 {
  %x = load <2 x double>, ptr %p, align 16
  %r = fadd <2 x double> %x, %y
  ret <2 x double> %r
}
define <2 x double> @sub.first(ptr %p, <2 x double> %y) noinline #0 {
  %x = load <2 x double>, ptr %p, align 16
  %r = fsub <2 x double> %x, %y
  ret <2 x double> %r
}
define <2 x double> @sub.second(ptr %p, <2 x double> %y) noinline #0 {
  %x = load <2 x double>, ptr %p, align 16
  %r = fsub <2 x double> %y, %x
  ret <2 x double> %r
}
define <2 x double> @div.both(ptr %p, ptr %q) noinline #0 {
  %x = load <2 x double>, ptr %p, align 16
  %y = load <2 x double>, ptr %q, align 16
  %r = fdiv <2 x double> %x, %y
  ret <2 x double> %r
}
define <2 x double> @twice(ptr %p) noinline #0 {
  %x = load <2 x double>, ptr %p, align 16
  %r = fmul <2 x double> %x, %x
  ret <2 x double> %r
}
define <2 x double> @unaligned(ptr %p, <2 x double> %y) noinline #0 {
  %x = load <2 x double>, ptr %p, align 8
  %r = fadd <2 x double> %x, %y
  ret <2 x double> %r
}
define <2 x double> @past.store(ptr %p, <2 x double> %y) noinline #0 {
  %x = load <2 x double>, ptr %p, align 16
  %one = extractelement <2 x double> %x, i64 1
  store <2 x double> %y, ptr %p, align 16
  %r = fadd <2 x double> %x, %y
  %r1 = insertelement <2 x double> %r, double %one, i64 0
  store <2 x double> %x, ptr %p, align 16
  ret <2 x double> %r1
}
; Every lane twice, both from one load that is never made; at an address that is no multiple of 16.
define double @lanes.twice(ptr %p, i64 %i) noinline #0 {
  %q = getelementptr double, ptr %p, i64 %i
  %x = load <2 x double>, ptr %q, align 8
  %a = shufflevector <2 x double> %x, <2 x double> poison, <2 x i32> zeroinitializer
  %b = shufflevector <2 x double> %x, <2 x double> poison, <2 x i32> <i32 1, i32 1>
  %c = fmul <2 x double> %a, <double 1.0, double 10.0>
  %e = fmul <2 x double> %b, <double 100.0, double 1000.0>
  %g = fadd <2 x double> %c, %e
  %g0 = extractelement <2 x double> %g, i64 0
  %g1 = extractelement <2 x double> %g, i64 1
  %r = fadd double %g0, %g1
  ret double %r
}
define double @lanes.old(ptr %p, i64 %i) noinline {
  %q = getelementptr double, ptr %p, i64 %i
  %x = load <2 x double>, ptr %q, align 8
  %a = shufflevector <2 x double> %x, <2 x double> poison, <2 x i32> <i32 1, i32 0>
  %b = shufflevector <2 x double> %x, <2 x double> poison, <2 x i32> <i32 1, i32 1>
  %g = fsub <2 x double> %a, %b
  %g0 = extractelement <2 x double> %g, i64 0
  %g1 = extractelement <2 x double> %g, i64 1
  %h = extractelement <2 x double> %x, i64 1
  %r0 = fmul double %g0, %h
  %r = fadd double %r0, %g1
  ret double %r
}
define <4 x float> @order(ptr %p) noinline #0 {
  %x = load <4 x float>, ptr %p, align 16
  %a = shufflevector <4 x float> %x, <4 x float> poison, <4 x i32> <i32 3, i32 poison, i32 0, i32 1>
  %b = shufflevector <4 x float> %x, <4 x float> poison, <4 x i32> <i32 1, i32 1, i32 1, i32 1>
  %r = fmul <4 x float> %a, %b
  ret <4 x float> %r
}
define <4 x float> @order.unaligned(ptr %p) noinline #0 {
  %x = load <4 x float>, ptr %p, align 4
  %a = shufflevector <4 x float> %x, <4 x float> poison, <4 x i32> <i32 3, i32 2, i32 0, i32 1>
  ret <4 x float> %a
}
define <4 x i32> @ints(ptr %p, <4 x i32> %y) noinline #0 {
  %x = load <4 x i32>, ptr %p, align 16
  %q = getelementptr i32, ptr %p, i64 4
  %z = load <4 x i32>, ptr %q, align 16
  %a = sub <4 x i32> %y, %x
  %b = mul <4 x i32> %z, %a
  %c = load <4 x i32>, ptr %p, align 16
  %r = xor <4 x i32> %c, %b
  ret <4 x i32> %r
}
define i32 @extracts(ptr %p) noinline #0 {
  %x = load <8 x i16>, ptr %p, align 2
  %a = extractelement <8 x i16> %x, i64 1
  %b = extractelement <8 x i16> %x, i64 6
  %aw = zext i16 %a to i32
  %bw = sext i16 %b to i32
  %h = mul i32 %aw, 100
  %r = add i32 %h, %bw
  ret i32 %r
}
define i32 @pair(<2 x double> %v, double %a, double %b) noinline #0 {
  %w = insertelement <2 x double> undef, double %a, i64 0
  %w1 = insertelement <2 x double> %w, double %b, i64 1
  %c = fcmp une <2 x double> %v, %w1
  %c0 = extractelement <2 x i1> %c, i64 0
  %c1 = extractelement <2 x i1> %c, i64 1
  %d = or i1 %c0, %c1
  %r = zext i1 %d to i32
  ret i32 %r
}
define i32 @main() #0 {
  %two = getelementptr double, ptr @d, i64 2
  %r1 = call <2 x double> @add.first(ptr %two, <2 x double> <double 1.0, double 3.0>)
  %e1 = call i32 @pair(<2 x double> %r1, double 5.0, double 11.0)
  %r2 = call <2 x double> @sub.first(ptr %two, <2 x double> <double 1.0, double 3.0>)
  %e2 = call i32 @pair(<2 x double> %r2, double 3.0, double 5.0)
  %r3 = call <2 x double> @sub.second(ptr %two, <2 x double> <double 1.0, double 3.0>)
  %e3 = call i32 @pair(<2 x double> %r3, double -3.0, double -5.0)
  %r4 = call <2 x double> @div.both(ptr %two, ptr @d)
  %e4 = call i32 @pair(<2 x double> %r4, double 4.0, double 4.0)
  %r5 = call <2 x double> @twice(ptr %two)
  %e5 = call i32 @pair(<2 x double> %r5, double 16.0, double 64.0)
  %odd = getelementptr double, ptr @d, i64 1
  %r6 = call <2 x double> @unaligned(ptr %odd, <2 x double> <double 1.0, double 3.0>)
  %e6 = call i32 @pair(<2 x double> %r6, double 3.0, double 7.0)
  %r7 = call <2 x double> @past.store(ptr %two, <2 x double> <double 1.0, double 3.0>)
  %e7 = call i32 @pair(<2 x double> %r7, double 8.0, double 11.0)
  %r8 = call double @lanes.twice(ptr @d, i64 1)
  %c8 = fcmp une double %r8, 4422.0
  %e8 = zext i1 %c8 to i32
  %r9 = call double @lanes.old(ptr @d, i64 3)
  %c9 = fcmp une double %r9, -8.0
  %e9 = zext i1 %c9 to i32
  %r10 = call <4 x float> @order(ptr @f)
  %x10 = extractelement <4 x float> %r10, i64 0
  %y10 = extractelement <4 x float> %r10, i64 3
  %z10 = fsub float %x10, %y10
  %c10 = fcmp une float %z10, 4.0
  %e10 = zext i1 %c10 to i32
  %f1 = getelementptr float, ptr @f, i64 1
  %r11 = call <4 x float> @order.unaligned(ptr %f1)
  %x11 = extractelement <4 x float> %r11, i64 0
  %y11 = extractelement <4 x float> %r11, i64 2
  %z11 = fsub float %x11, %y11
  %c11 = fcmp une float %z11, 3.0
  %e11 = zext i1 %c11 to i32
  %r12 = call <4 x i32> @ints(ptr @n, <4 x i32> <i32 2, i32 4, i32 6, i32 8>)
  %x12 = extractelement <4 x i32> %r12, i64 0
  %y12 = extractelement <4 x i32> %r12, i64 3
  %z12 = add i32 %x12, %y12
  %c12 = icmp ne i32 %z12, 375
  %e12 = zext i1 %c12 to i32
  %r13 = call i32 @extracts(ptr @s)
  %c13 = icmp ne i32 %r13, 193
  %e13 = zext i1 %c13 to i32
  %s1 = shl i32 %e1, 0
  %s2 = shl i32 %e2, 1
  %s3 = shl i32 %e3, 2
  %s4 = shl i32 %e4, 3
  %s5 = shl i32 %e5, 4
  %s6 = shl i32 %e6, 5
  %s7 = shl i32 %e7, 6
  %s8 = shl i32 %e8, 7
  %s9 = shl i32 %e9, 8
  %s10 = shl i32 %e10, 9
  %s11 = shl i32 %e11, 10
  %s12 = shl i32 %e12, 11
  %s13 = shl i32 %e13, 12
  %o1 = or i32 %s1, %s2
  %o2 = or i32 %o1, %s3
  %o3 = or i32 %o2, %s4
  %o4 = or i32 %o3, %s5
  %o5 = or i32 %o4, %s6
  %o6 = or i32 %o5, %s7
  %o7 = or i32 %o6, %s8
  %o8 = or i32 %o7, %s9
  %o9 = or i32 %o8, %s10
  %o10 = or i32 %o9, %s11
  %o11 = or i32 %o10, %s12
  %o12 = or i32 %o11, %s13
  %bad = icmp ne i32 %o12, 0
  %r = select i1 %bad, i32 %o12, i32 0
  call void @check(i32 %r)
  ret i32 0
}
declare i32 @printf(ptr, ...)
declare void @exit(i32)
@text = private constant [19 x i8] c"wrong answers %x\0A\00\00"
define void @check(i32 %bits) noinline {
  %bad = icmp ne i32 %bits, 0
  br i1 %bad, label %say, label %end
say:
  %u = call i32 (ptr, ...) @printf(ptr @text, i32 %bits)
  call void @exit(i32 1)
  unreachable
end:
  ret void
}
attributes #0 = { "target-features"="+sse3,+ssse3,+sse4.1,+cx8,+x87" }
