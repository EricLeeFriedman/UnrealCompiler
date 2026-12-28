; Operations on vectors of i1. Each function gives 0, or its number when a lane is wrong; main gives the largest.
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.33.0"

define i32 @m2_smax(<2 x i64> %a, <2 x i64> %b) noinline {
  %x = icmp slt <2 x i64> %a, zeroinitializer
  %y = icmp slt <2 x i64> %b, zeroinitializer
  %r = call <2 x i1> @llvm.smax.v2i1(<2 x i1> %x, <2 x i1> %y)
  %s = select <2 x i1> %r, <2 x i64> <i64 1, i64 2>, <2 x i64> zeroinitializer
  %d = icmp ne <2 x i64> %s, <i64 0, i64 0>
  %n = bitcast <2 x i1> %d to i2
  %z = icmp ne i2 %n, 0
  %e = select i1 %z, i32 1, i32 0
  ret i32 %e
}

define i32 @m2_smin(<2 x i64> %a, <2 x i64> %b) noinline {
  %x = icmp slt <2 x i64> %a, zeroinitializer
  %y = icmp slt <2 x i64> %b, zeroinitializer
  %r = call <2 x i1> @llvm.smin.v2i1(<2 x i1> %x, <2 x i1> %y)
  %s = select <2 x i1> %r, <2 x i64> <i64 1, i64 2>, <2 x i64> zeroinitializer
  %d = icmp ne <2 x i64> %s, <i64 0, i64 2>
  %n = bitcast <2 x i1> %d to i2
  %z = icmp ne i2 %n, 0
  %e = select i1 %z, i32 2, i32 0
  ret i32 %e
}

define i32 @m2_umax(<2 x i64> %a, <2 x i64> %b) noinline {
  %x = icmp slt <2 x i64> %a, zeroinitializer
  %y = icmp slt <2 x i64> %b, zeroinitializer
  %r = call <2 x i1> @llvm.umax.v2i1(<2 x i1> %x, <2 x i1> %y)
  %s = select <2 x i1> %r, <2 x i64> <i64 1, i64 2>, <2 x i64> zeroinitializer
  %d = icmp ne <2 x i64> %s, <i64 0, i64 2>
  %n = bitcast <2 x i1> %d to i2
  %z = icmp ne i2 %n, 0
  %e = select i1 %z, i32 3, i32 0
  ret i32 %e
}

define i32 @m2_umin(<2 x i64> %a, <2 x i64> %b) noinline {
  %x = icmp slt <2 x i64> %a, zeroinitializer
  %y = icmp slt <2 x i64> %b, zeroinitializer
  %r = call <2 x i1> @llvm.umin.v2i1(<2 x i1> %x, <2 x i1> %y)
  %s = select <2 x i1> %r, <2 x i64> <i64 1, i64 2>, <2 x i64> zeroinitializer
  %d = icmp ne <2 x i64> %s, <i64 0, i64 0>
  %n = bitcast <2 x i1> %d to i2
  %z = icmp ne i2 %n, 0
  %e = select i1 %z, i32 4, i32 0
  ret i32 %e
}

define i32 @m2_uadd_sat(<2 x i64> %a, <2 x i64> %b) noinline {
  %x = icmp slt <2 x i64> %a, zeroinitializer
  %y = icmp slt <2 x i64> %b, zeroinitializer
  %r = call <2 x i1> @llvm.uadd.sat.v2i1(<2 x i1> %x, <2 x i1> %y)
  %s = select <2 x i1> %r, <2 x i64> <i64 1, i64 2>, <2 x i64> zeroinitializer
  %d = icmp ne <2 x i64> %s, <i64 0, i64 2>
  %n = bitcast <2 x i1> %d to i2
  %z = icmp ne i2 %n, 0
  %e = select i1 %z, i32 5, i32 0
  ret i32 %e
}

define i32 @m2_usub_sat(<2 x i64> %a, <2 x i64> %b) noinline {
  %x = icmp slt <2 x i64> %a, zeroinitializer
  %y = icmp slt <2 x i64> %b, zeroinitializer
  %r = call <2 x i1> @llvm.usub.sat.v2i1(<2 x i1> %x, <2 x i1> %y)
  %s = select <2 x i1> %r, <2 x i64> <i64 1, i64 2>, <2 x i64> zeroinitializer
  %d = icmp ne <2 x i64> %s, <i64 0, i64 2>
  %n = bitcast <2 x i1> %d to i2
  %z = icmp ne i2 %n, 0
  %e = select i1 %z, i32 6, i32 0
  ret i32 %e
}

define i32 @m2_sadd_sat(<2 x i64> %a, <2 x i64> %b) noinline {
  %x = icmp slt <2 x i64> %a, zeroinitializer
  %y = icmp slt <2 x i64> %b, zeroinitializer
  %r = call <2 x i1> @llvm.sadd.sat.v2i1(<2 x i1> %x, <2 x i1> %y)
  %s = select <2 x i1> %r, <2 x i64> <i64 1, i64 2>, <2 x i64> zeroinitializer
  %d = icmp ne <2 x i64> %s, <i64 0, i64 2>
  %n = bitcast <2 x i1> %d to i2
  %z = icmp ne i2 %n, 0
  %e = select i1 %z, i32 7, i32 0
  ret i32 %e
}

define i32 @m2_ssub_sat(<2 x i64> %a, <2 x i64> %b) noinline {
  %x = icmp slt <2 x i64> %a, zeroinitializer
  %y = icmp slt <2 x i64> %b, zeroinitializer
  %r = call <2 x i1> @llvm.ssub.sat.v2i1(<2 x i1> %x, <2 x i1> %y)
  %s = select <2 x i1> %r, <2 x i64> <i64 1, i64 2>, <2 x i64> zeroinitializer
  %d = icmp ne <2 x i64> %s, <i64 0, i64 2>
  %n = bitcast <2 x i1> %d to i2
  %z = icmp ne i2 %n, 0
  %e = select i1 %z, i32 8, i32 0
  ret i32 %e
}

define i32 @m2_abs(<2 x i64> %a, <2 x i64> %b) noinline {
  %x = icmp slt <2 x i64> %a, zeroinitializer
  %y = icmp slt <2 x i64> %b, zeroinitializer
  %r = call <2 x i1> @llvm.abs.v2i1(<2 x i1> %x, i1 false)
  %s = select <2 x i1> %r, <2 x i64> <i64 1, i64 2>, <2 x i64> zeroinitializer
  %d = icmp ne <2 x i64> %s, <i64 0, i64 2>
  %n = bitcast <2 x i1> %d to i2
  %z = icmp ne i2 %n, 0
  %e = select i1 %z, i32 9, i32 0
  ret i32 %e
}

define i32 @m2_add(<2 x i64> %a, <2 x i64> %b) noinline {
  %x = icmp slt <2 x i64> %a, zeroinitializer
  %y = icmp slt <2 x i64> %b, zeroinitializer
  %r = add <2 x i1> %x, %y
  %s = select <2 x i1> %r, <2 x i64> <i64 1, i64 2>, <2 x i64> zeroinitializer
  %d = icmp ne <2 x i64> %s, <i64 0, i64 2>
  %n = bitcast <2 x i1> %d to i2
  %z = icmp ne i2 %n, 0
  %e = select i1 %z, i32 10, i32 0
  ret i32 %e
}

define i32 @m2_sub(<2 x i64> %a, <2 x i64> %b) noinline {
  %x = icmp slt <2 x i64> %a, zeroinitializer
  %y = icmp slt <2 x i64> %b, zeroinitializer
  %r = sub <2 x i1> %x, %y
  %s = select <2 x i1> %r, <2 x i64> <i64 1, i64 2>, <2 x i64> zeroinitializer
  %d = icmp ne <2 x i64> %s, <i64 0, i64 2>
  %n = bitcast <2 x i1> %d to i2
  %z = icmp ne i2 %n, 0
  %e = select i1 %z, i32 11, i32 0
  ret i32 %e
}

define i32 @m2_mul(<2 x i64> %a, <2 x i64> %b) noinline {
  %x = icmp slt <2 x i64> %a, zeroinitializer
  %y = icmp slt <2 x i64> %b, zeroinitializer
  %r = mul <2 x i1> %x, %y
  %s = select <2 x i1> %r, <2 x i64> <i64 1, i64 2>, <2 x i64> zeroinitializer
  %d = icmp ne <2 x i64> %s, <i64 0, i64 0>
  %n = bitcast <2 x i1> %d to i2
  %z = icmp ne i2 %n, 0
  %e = select i1 %z, i32 12, i32 0
  ret i32 %e
}

define i32 @m2_and(<2 x i64> %a, <2 x i64> %b) noinline {
  %x = icmp slt <2 x i64> %a, zeroinitializer
  %y = icmp slt <2 x i64> %b, zeroinitializer
  %r = and <2 x i1> %x, %y
  %s = select <2 x i1> %r, <2 x i64> <i64 1, i64 2>, <2 x i64> zeroinitializer
  %d = icmp ne <2 x i64> %s, <i64 0, i64 0>
  %n = bitcast <2 x i1> %d to i2
  %z = icmp ne i2 %n, 0
  %e = select i1 %z, i32 13, i32 0
  ret i32 %e
}

define i32 @m2_or(<2 x i64> %a, <2 x i64> %b) noinline {
  %x = icmp slt <2 x i64> %a, zeroinitializer
  %y = icmp slt <2 x i64> %b, zeroinitializer
  %r = or <2 x i1> %x, %y
  %s = select <2 x i1> %r, <2 x i64> <i64 1, i64 2>, <2 x i64> zeroinitializer
  %d = icmp ne <2 x i64> %s, <i64 0, i64 2>
  %n = bitcast <2 x i1> %d to i2
  %z = icmp ne i2 %n, 0
  %e = select i1 %z, i32 14, i32 0
  ret i32 %e
}

define i32 @m2_xor(<2 x i64> %a, <2 x i64> %b) noinline {
  %x = icmp slt <2 x i64> %a, zeroinitializer
  %y = icmp slt <2 x i64> %b, zeroinitializer
  %r = xor <2 x i1> %x, %y
  %s = select <2 x i1> %r, <2 x i64> <i64 1, i64 2>, <2 x i64> zeroinitializer
  %d = icmp ne <2 x i64> %s, <i64 0, i64 2>
  %n = bitcast <2 x i1> %d to i2
  %z = icmp ne i2 %n, 0
  %e = select i1 %z, i32 15, i32 0
  ret i32 %e
}

define i32 @m4_smax(<4 x i32> %a, <4 x i32> %b) noinline {
  %x = icmp slt <4 x i32> %a, zeroinitializer
  %y = icmp slt <4 x i32> %b, zeroinitializer
  %r = call <4 x i1> @llvm.smax.v4i1(<4 x i1> %x, <4 x i1> %y)
  %s = select <4 x i1> %r, <4 x i32> <i32 1, i32 2, i32 3, i32 4>, <4 x i32> zeroinitializer
  %d = icmp ne <4 x i32> %s, <i32 0, i32 0, i32 0, i32 4>
  %n = bitcast <4 x i1> %d to i4
  %z = icmp ne i4 %n, 0
  %e = select i1 %z, i32 16, i32 0
  ret i32 %e
}

define i32 @m4_smin(<4 x i32> %a, <4 x i32> %b) noinline {
  %x = icmp slt <4 x i32> %a, zeroinitializer
  %y = icmp slt <4 x i32> %b, zeroinitializer
  %r = call <4 x i1> @llvm.smin.v4i1(<4 x i1> %x, <4 x i1> %y)
  %s = select <4 x i1> %r, <4 x i32> <i32 1, i32 2, i32 3, i32 4>, <4 x i32> zeroinitializer
  %d = icmp ne <4 x i32> %s, <i32 0, i32 2, i32 3, i32 4>
  %n = bitcast <4 x i1> %d to i4
  %z = icmp ne i4 %n, 0
  %e = select i1 %z, i32 17, i32 0
  ret i32 %e
}

define i32 @m4_umax(<4 x i32> %a, <4 x i32> %b) noinline {
  %x = icmp slt <4 x i32> %a, zeroinitializer
  %y = icmp slt <4 x i32> %b, zeroinitializer
  %r = call <4 x i1> @llvm.umax.v4i1(<4 x i1> %x, <4 x i1> %y)
  %s = select <4 x i1> %r, <4 x i32> <i32 1, i32 2, i32 3, i32 4>, <4 x i32> zeroinitializer
  %d = icmp ne <4 x i32> %s, <i32 0, i32 2, i32 3, i32 4>
  %n = bitcast <4 x i1> %d to i4
  %z = icmp ne i4 %n, 0
  %e = select i1 %z, i32 18, i32 0
  ret i32 %e
}

define i32 @m4_umin(<4 x i32> %a, <4 x i32> %b) noinline {
  %x = icmp slt <4 x i32> %a, zeroinitializer
  %y = icmp slt <4 x i32> %b, zeroinitializer
  %r = call <4 x i1> @llvm.umin.v4i1(<4 x i1> %x, <4 x i1> %y)
  %s = select <4 x i1> %r, <4 x i32> <i32 1, i32 2, i32 3, i32 4>, <4 x i32> zeroinitializer
  %d = icmp ne <4 x i32> %s, <i32 0, i32 0, i32 0, i32 4>
  %n = bitcast <4 x i1> %d to i4
  %z = icmp ne i4 %n, 0
  %e = select i1 %z, i32 19, i32 0
  ret i32 %e
}

define i32 @m4_uadd_sat(<4 x i32> %a, <4 x i32> %b) noinline {
  %x = icmp slt <4 x i32> %a, zeroinitializer
  %y = icmp slt <4 x i32> %b, zeroinitializer
  %r = call <4 x i1> @llvm.uadd.sat.v4i1(<4 x i1> %x, <4 x i1> %y)
  %s = select <4 x i1> %r, <4 x i32> <i32 1, i32 2, i32 3, i32 4>, <4 x i32> zeroinitializer
  %d = icmp ne <4 x i32> %s, <i32 0, i32 2, i32 3, i32 4>
  %n = bitcast <4 x i1> %d to i4
  %z = icmp ne i4 %n, 0
  %e = select i1 %z, i32 20, i32 0
  ret i32 %e
}

define i32 @m4_usub_sat(<4 x i32> %a, <4 x i32> %b) noinline {
  %x = icmp slt <4 x i32> %a, zeroinitializer
  %y = icmp slt <4 x i32> %b, zeroinitializer
  %r = call <4 x i1> @llvm.usub.sat.v4i1(<4 x i1> %x, <4 x i1> %y)
  %s = select <4 x i1> %r, <4 x i32> <i32 1, i32 2, i32 3, i32 4>, <4 x i32> zeroinitializer
  %d = icmp ne <4 x i32> %s, <i32 0, i32 2, i32 0, i32 0>
  %n = bitcast <4 x i1> %d to i4
  %z = icmp ne i4 %n, 0
  %e = select i1 %z, i32 21, i32 0
  ret i32 %e
}

define i32 @m4_sadd_sat(<4 x i32> %a, <4 x i32> %b) noinline {
  %x = icmp slt <4 x i32> %a, zeroinitializer
  %y = icmp slt <4 x i32> %b, zeroinitializer
  %r = call <4 x i1> @llvm.sadd.sat.v4i1(<4 x i1> %x, <4 x i1> %y)
  %s = select <4 x i1> %r, <4 x i32> <i32 1, i32 2, i32 3, i32 4>, <4 x i32> zeroinitializer
  %d = icmp ne <4 x i32> %s, <i32 0, i32 2, i32 3, i32 4>
  %n = bitcast <4 x i1> %d to i4
  %z = icmp ne i4 %n, 0
  %e = select i1 %z, i32 22, i32 0
  ret i32 %e
}

define i32 @m4_ssub_sat(<4 x i32> %a, <4 x i32> %b) noinline {
  %x = icmp slt <4 x i32> %a, zeroinitializer
  %y = icmp slt <4 x i32> %b, zeroinitializer
  %r = call <4 x i1> @llvm.ssub.sat.v4i1(<4 x i1> %x, <4 x i1> %y)
  %s = select <4 x i1> %r, <4 x i32> <i32 1, i32 2, i32 3, i32 4>, <4 x i32> zeroinitializer
  %d = icmp ne <4 x i32> %s, <i32 0, i32 2, i32 0, i32 0>
  %n = bitcast <4 x i1> %d to i4
  %z = icmp ne i4 %n, 0
  %e = select i1 %z, i32 23, i32 0
  ret i32 %e
}

define i32 @m4_abs(<4 x i32> %a, <4 x i32> %b) noinline {
  %x = icmp slt <4 x i32> %a, zeroinitializer
  %y = icmp slt <4 x i32> %b, zeroinitializer
  %r = call <4 x i1> @llvm.abs.v4i1(<4 x i1> %x, i1 false)
  %s = select <4 x i1> %r, <4 x i32> <i32 1, i32 2, i32 3, i32 4>, <4 x i32> zeroinitializer
  %d = icmp ne <4 x i32> %s, <i32 0, i32 2, i32 0, i32 4>
  %n = bitcast <4 x i1> %d to i4
  %z = icmp ne i4 %n, 0
  %e = select i1 %z, i32 24, i32 0
  ret i32 %e
}

define i32 @m4_add(<4 x i32> %a, <4 x i32> %b) noinline {
  %x = icmp slt <4 x i32> %a, zeroinitializer
  %y = icmp slt <4 x i32> %b, zeroinitializer
  %r = add <4 x i1> %x, %y
  %s = select <4 x i1> %r, <4 x i32> <i32 1, i32 2, i32 3, i32 4>, <4 x i32> zeroinitializer
  %d = icmp ne <4 x i32> %s, <i32 0, i32 2, i32 3, i32 0>
  %n = bitcast <4 x i1> %d to i4
  %z = icmp ne i4 %n, 0
  %e = select i1 %z, i32 25, i32 0
  ret i32 %e
}

define i32 @m4_sub(<4 x i32> %a, <4 x i32> %b) noinline {
  %x = icmp slt <4 x i32> %a, zeroinitializer
  %y = icmp slt <4 x i32> %b, zeroinitializer
  %r = sub <4 x i1> %x, %y
  %s = select <4 x i1> %r, <4 x i32> <i32 1, i32 2, i32 3, i32 4>, <4 x i32> zeroinitializer
  %d = icmp ne <4 x i32> %s, <i32 0, i32 2, i32 3, i32 0>
  %n = bitcast <4 x i1> %d to i4
  %z = icmp ne i4 %n, 0
  %e = select i1 %z, i32 26, i32 0
  ret i32 %e
}

define i32 @m4_mul(<4 x i32> %a, <4 x i32> %b) noinline {
  %x = icmp slt <4 x i32> %a, zeroinitializer
  %y = icmp slt <4 x i32> %b, zeroinitializer
  %r = mul <4 x i1> %x, %y
  %s = select <4 x i1> %r, <4 x i32> <i32 1, i32 2, i32 3, i32 4>, <4 x i32> zeroinitializer
  %d = icmp ne <4 x i32> %s, <i32 0, i32 0, i32 0, i32 4>
  %n = bitcast <4 x i1> %d to i4
  %z = icmp ne i4 %n, 0
  %e = select i1 %z, i32 27, i32 0
  ret i32 %e
}

define i32 @m4_and(<4 x i32> %a, <4 x i32> %b) noinline {
  %x = icmp slt <4 x i32> %a, zeroinitializer
  %y = icmp slt <4 x i32> %b, zeroinitializer
  %r = and <4 x i1> %x, %y
  %s = select <4 x i1> %r, <4 x i32> <i32 1, i32 2, i32 3, i32 4>, <4 x i32> zeroinitializer
  %d = icmp ne <4 x i32> %s, <i32 0, i32 0, i32 0, i32 4>
  %n = bitcast <4 x i1> %d to i4
  %z = icmp ne i4 %n, 0
  %e = select i1 %z, i32 28, i32 0
  ret i32 %e
}

define i32 @m4_or(<4 x i32> %a, <4 x i32> %b) noinline {
  %x = icmp slt <4 x i32> %a, zeroinitializer
  %y = icmp slt <4 x i32> %b, zeroinitializer
  %r = or <4 x i1> %x, %y
  %s = select <4 x i1> %r, <4 x i32> <i32 1, i32 2, i32 3, i32 4>, <4 x i32> zeroinitializer
  %d = icmp ne <4 x i32> %s, <i32 0, i32 2, i32 3, i32 4>
  %n = bitcast <4 x i1> %d to i4
  %z = icmp ne i4 %n, 0
  %e = select i1 %z, i32 29, i32 0
  ret i32 %e
}

define i32 @m4_xor(<4 x i32> %a, <4 x i32> %b) noinline {
  %x = icmp slt <4 x i32> %a, zeroinitializer
  %y = icmp slt <4 x i32> %b, zeroinitializer
  %r = xor <4 x i1> %x, %y
  %s = select <4 x i1> %r, <4 x i32> <i32 1, i32 2, i32 3, i32 4>, <4 x i32> zeroinitializer
  %d = icmp ne <4 x i32> %s, <i32 0, i32 2, i32 3, i32 0>
  %n = bitcast <4 x i1> %d to i4
  %z = icmp ne i4 %n, 0
  %e = select i1 %z, i32 30, i32 0
  ret i32 %e
}

define i32 @m8_smax(<8 x i16> %a, <8 x i16> %b) noinline {
  %x = icmp slt <8 x i16> %a, zeroinitializer
  %y = icmp slt <8 x i16> %b, zeroinitializer
  %r = call <8 x i1> @llvm.smax.v8i1(<8 x i1> %x, <8 x i1> %y)
  %s = select <8 x i1> %r, <8 x i16> <i16 1, i16 2, i16 3, i16 4, i16 5, i16 6, i16 7, i16 8>, <8 x i16> zeroinitializer
  %d = icmp ne <8 x i16> %s, <i16 0, i16 0, i16 0, i16 4, i16 0, i16 0, i16 0, i16 8>
  %n = bitcast <8 x i1> %d to i8
  %z = icmp ne i8 %n, 0
  %e = select i1 %z, i32 31, i32 0
  ret i32 %e
}

define i32 @m8_smin(<8 x i16> %a, <8 x i16> %b) noinline {
  %x = icmp slt <8 x i16> %a, zeroinitializer
  %y = icmp slt <8 x i16> %b, zeroinitializer
  %r = call <8 x i1> @llvm.smin.v8i1(<8 x i1> %x, <8 x i1> %y)
  %s = select <8 x i1> %r, <8 x i16> <i16 1, i16 2, i16 3, i16 4, i16 5, i16 6, i16 7, i16 8>, <8 x i16> zeroinitializer
  %d = icmp ne <8 x i16> %s, <i16 0, i16 2, i16 3, i16 4, i16 0, i16 6, i16 7, i16 8>
  %n = bitcast <8 x i1> %d to i8
  %z = icmp ne i8 %n, 0
  %e = select i1 %z, i32 32, i32 0
  ret i32 %e
}

define i32 @m8_umax(<8 x i16> %a, <8 x i16> %b) noinline {
  %x = icmp slt <8 x i16> %a, zeroinitializer
  %y = icmp slt <8 x i16> %b, zeroinitializer
  %r = call <8 x i1> @llvm.umax.v8i1(<8 x i1> %x, <8 x i1> %y)
  %s = select <8 x i1> %r, <8 x i16> <i16 1, i16 2, i16 3, i16 4, i16 5, i16 6, i16 7, i16 8>, <8 x i16> zeroinitializer
  %d = icmp ne <8 x i16> %s, <i16 0, i16 2, i16 3, i16 4, i16 0, i16 6, i16 7, i16 8>
  %n = bitcast <8 x i1> %d to i8
  %z = icmp ne i8 %n, 0
  %e = select i1 %z, i32 33, i32 0
  ret i32 %e
}

define i32 @m8_umin(<8 x i16> %a, <8 x i16> %b) noinline {
  %x = icmp slt <8 x i16> %a, zeroinitializer
  %y = icmp slt <8 x i16> %b, zeroinitializer
  %r = call <8 x i1> @llvm.umin.v8i1(<8 x i1> %x, <8 x i1> %y)
  %s = select <8 x i1> %r, <8 x i16> <i16 1, i16 2, i16 3, i16 4, i16 5, i16 6, i16 7, i16 8>, <8 x i16> zeroinitializer
  %d = icmp ne <8 x i16> %s, <i16 0, i16 0, i16 0, i16 4, i16 0, i16 0, i16 0, i16 8>
  %n = bitcast <8 x i1> %d to i8
  %z = icmp ne i8 %n, 0
  %e = select i1 %z, i32 34, i32 0
  ret i32 %e
}

define i32 @m8_uadd_sat(<8 x i16> %a, <8 x i16> %b) noinline {
  %x = icmp slt <8 x i16> %a, zeroinitializer
  %y = icmp slt <8 x i16> %b, zeroinitializer
  %r = call <8 x i1> @llvm.uadd.sat.v8i1(<8 x i1> %x, <8 x i1> %y)
  %s = select <8 x i1> %r, <8 x i16> <i16 1, i16 2, i16 3, i16 4, i16 5, i16 6, i16 7, i16 8>, <8 x i16> zeroinitializer
  %d = icmp ne <8 x i16> %s, <i16 0, i16 2, i16 3, i16 4, i16 0, i16 6, i16 7, i16 8>
  %n = bitcast <8 x i1> %d to i8
  %z = icmp ne i8 %n, 0
  %e = select i1 %z, i32 35, i32 0
  ret i32 %e
}

define i32 @m8_usub_sat(<8 x i16> %a, <8 x i16> %b) noinline {
  %x = icmp slt <8 x i16> %a, zeroinitializer
  %y = icmp slt <8 x i16> %b, zeroinitializer
  %r = call <8 x i1> @llvm.usub.sat.v8i1(<8 x i1> %x, <8 x i1> %y)
  %s = select <8 x i1> %r, <8 x i16> <i16 1, i16 2, i16 3, i16 4, i16 5, i16 6, i16 7, i16 8>, <8 x i16> zeroinitializer
  %d = icmp ne <8 x i16> %s, <i16 0, i16 2, i16 0, i16 0, i16 0, i16 6, i16 0, i16 0>
  %n = bitcast <8 x i1> %d to i8
  %z = icmp ne i8 %n, 0
  %e = select i1 %z, i32 36, i32 0
  ret i32 %e
}

define i32 @m8_sadd_sat(<8 x i16> %a, <8 x i16> %b) noinline {
  %x = icmp slt <8 x i16> %a, zeroinitializer
  %y = icmp slt <8 x i16> %b, zeroinitializer
  %r = call <8 x i1> @llvm.sadd.sat.v8i1(<8 x i1> %x, <8 x i1> %y)
  %s = select <8 x i1> %r, <8 x i16> <i16 1, i16 2, i16 3, i16 4, i16 5, i16 6, i16 7, i16 8>, <8 x i16> zeroinitializer
  %d = icmp ne <8 x i16> %s, <i16 0, i16 2, i16 3, i16 4, i16 0, i16 6, i16 7, i16 8>
  %n = bitcast <8 x i1> %d to i8
  %z = icmp ne i8 %n, 0
  %e = select i1 %z, i32 37, i32 0
  ret i32 %e
}

define i32 @m8_ssub_sat(<8 x i16> %a, <8 x i16> %b) noinline {
  %x = icmp slt <8 x i16> %a, zeroinitializer
  %y = icmp slt <8 x i16> %b, zeroinitializer
  %r = call <8 x i1> @llvm.ssub.sat.v8i1(<8 x i1> %x, <8 x i1> %y)
  %s = select <8 x i1> %r, <8 x i16> <i16 1, i16 2, i16 3, i16 4, i16 5, i16 6, i16 7, i16 8>, <8 x i16> zeroinitializer
  %d = icmp ne <8 x i16> %s, <i16 0, i16 2, i16 0, i16 0, i16 0, i16 6, i16 0, i16 0>
  %n = bitcast <8 x i1> %d to i8
  %z = icmp ne i8 %n, 0
  %e = select i1 %z, i32 38, i32 0
  ret i32 %e
}

define i32 @m8_abs(<8 x i16> %a, <8 x i16> %b) noinline {
  %x = icmp slt <8 x i16> %a, zeroinitializer
  %y = icmp slt <8 x i16> %b, zeroinitializer
  %r = call <8 x i1> @llvm.abs.v8i1(<8 x i1> %x, i1 false)
  %s = select <8 x i1> %r, <8 x i16> <i16 1, i16 2, i16 3, i16 4, i16 5, i16 6, i16 7, i16 8>, <8 x i16> zeroinitializer
  %d = icmp ne <8 x i16> %s, <i16 0, i16 2, i16 0, i16 4, i16 0, i16 6, i16 0, i16 8>
  %n = bitcast <8 x i1> %d to i8
  %z = icmp ne i8 %n, 0
  %e = select i1 %z, i32 39, i32 0
  ret i32 %e
}

define i32 @m8_add(<8 x i16> %a, <8 x i16> %b) noinline {
  %x = icmp slt <8 x i16> %a, zeroinitializer
  %y = icmp slt <8 x i16> %b, zeroinitializer
  %r = add <8 x i1> %x, %y
  %s = select <8 x i1> %r, <8 x i16> <i16 1, i16 2, i16 3, i16 4, i16 5, i16 6, i16 7, i16 8>, <8 x i16> zeroinitializer
  %d = icmp ne <8 x i16> %s, <i16 0, i16 2, i16 3, i16 0, i16 0, i16 6, i16 7, i16 0>
  %n = bitcast <8 x i1> %d to i8
  %z = icmp ne i8 %n, 0
  %e = select i1 %z, i32 40, i32 0
  ret i32 %e
}

define i32 @m8_sub(<8 x i16> %a, <8 x i16> %b) noinline {
  %x = icmp slt <8 x i16> %a, zeroinitializer
  %y = icmp slt <8 x i16> %b, zeroinitializer
  %r = sub <8 x i1> %x, %y
  %s = select <8 x i1> %r, <8 x i16> <i16 1, i16 2, i16 3, i16 4, i16 5, i16 6, i16 7, i16 8>, <8 x i16> zeroinitializer
  %d = icmp ne <8 x i16> %s, <i16 0, i16 2, i16 3, i16 0, i16 0, i16 6, i16 7, i16 0>
  %n = bitcast <8 x i1> %d to i8
  %z = icmp ne i8 %n, 0
  %e = select i1 %z, i32 41, i32 0
  ret i32 %e
}

define i32 @m8_mul(<8 x i16> %a, <8 x i16> %b) noinline {
  %x = icmp slt <8 x i16> %a, zeroinitializer
  %y = icmp slt <8 x i16> %b, zeroinitializer
  %r = mul <8 x i1> %x, %y
  %s = select <8 x i1> %r, <8 x i16> <i16 1, i16 2, i16 3, i16 4, i16 5, i16 6, i16 7, i16 8>, <8 x i16> zeroinitializer
  %d = icmp ne <8 x i16> %s, <i16 0, i16 0, i16 0, i16 4, i16 0, i16 0, i16 0, i16 8>
  %n = bitcast <8 x i1> %d to i8
  %z = icmp ne i8 %n, 0
  %e = select i1 %z, i32 42, i32 0
  ret i32 %e
}

define i32 @m8_and(<8 x i16> %a, <8 x i16> %b) noinline {
  %x = icmp slt <8 x i16> %a, zeroinitializer
  %y = icmp slt <8 x i16> %b, zeroinitializer
  %r = and <8 x i1> %x, %y
  %s = select <8 x i1> %r, <8 x i16> <i16 1, i16 2, i16 3, i16 4, i16 5, i16 6, i16 7, i16 8>, <8 x i16> zeroinitializer
  %d = icmp ne <8 x i16> %s, <i16 0, i16 0, i16 0, i16 4, i16 0, i16 0, i16 0, i16 8>
  %n = bitcast <8 x i1> %d to i8
  %z = icmp ne i8 %n, 0
  %e = select i1 %z, i32 43, i32 0
  ret i32 %e
}

define i32 @m8_or(<8 x i16> %a, <8 x i16> %b) noinline {
  %x = icmp slt <8 x i16> %a, zeroinitializer
  %y = icmp slt <8 x i16> %b, zeroinitializer
  %r = or <8 x i1> %x, %y
  %s = select <8 x i1> %r, <8 x i16> <i16 1, i16 2, i16 3, i16 4, i16 5, i16 6, i16 7, i16 8>, <8 x i16> zeroinitializer
  %d = icmp ne <8 x i16> %s, <i16 0, i16 2, i16 3, i16 4, i16 0, i16 6, i16 7, i16 8>
  %n = bitcast <8 x i1> %d to i8
  %z = icmp ne i8 %n, 0
  %e = select i1 %z, i32 44, i32 0
  ret i32 %e
}

define i32 @m8_xor(<8 x i16> %a, <8 x i16> %b) noinline {
  %x = icmp slt <8 x i16> %a, zeroinitializer
  %y = icmp slt <8 x i16> %b, zeroinitializer
  %r = xor <8 x i1> %x, %y
  %s = select <8 x i1> %r, <8 x i16> <i16 1, i16 2, i16 3, i16 4, i16 5, i16 6, i16 7, i16 8>, <8 x i16> zeroinitializer
  %d = icmp ne <8 x i16> %s, <i16 0, i16 2, i16 3, i16 0, i16 0, i16 6, i16 7, i16 0>
  %n = bitcast <8 x i1> %d to i8
  %z = icmp ne i8 %n, 0
  %e = select i1 %z, i32 45, i32 0
  ret i32 %e
}

define i32 @m16_smax(<16 x i8> %a, <16 x i8> %b) noinline {
  %x = icmp slt <16 x i8> %a, zeroinitializer
  %y = icmp slt <16 x i8> %b, zeroinitializer
  %r = call <16 x i1> @llvm.smax.v16i1(<16 x i1> %x, <16 x i1> %y)
  %s = select <16 x i1> %r, <16 x i8> <i8 1, i8 2, i8 3, i8 4, i8 5, i8 6, i8 7, i8 8, i8 9, i8 10, i8 11, i8 12, i8 13, i8 14, i8 15, i8 16>, <16 x i8> zeroinitializer
  %d = icmp ne <16 x i8> %s, <i8 0, i8 0, i8 0, i8 4, i8 0, i8 0, i8 0, i8 8, i8 0, i8 0, i8 0, i8 12, i8 0, i8 0, i8 0, i8 16>
  %n = bitcast <16 x i1> %d to i16
  %z = icmp ne i16 %n, 0
  %e = select i1 %z, i32 46, i32 0
  ret i32 %e
}

define i32 @m16_smin(<16 x i8> %a, <16 x i8> %b) noinline {
  %x = icmp slt <16 x i8> %a, zeroinitializer
  %y = icmp slt <16 x i8> %b, zeroinitializer
  %r = call <16 x i1> @llvm.smin.v16i1(<16 x i1> %x, <16 x i1> %y)
  %s = select <16 x i1> %r, <16 x i8> <i8 1, i8 2, i8 3, i8 4, i8 5, i8 6, i8 7, i8 8, i8 9, i8 10, i8 11, i8 12, i8 13, i8 14, i8 15, i8 16>, <16 x i8> zeroinitializer
  %d = icmp ne <16 x i8> %s, <i8 0, i8 2, i8 3, i8 4, i8 0, i8 6, i8 7, i8 8, i8 0, i8 10, i8 11, i8 12, i8 0, i8 14, i8 15, i8 16>
  %n = bitcast <16 x i1> %d to i16
  %z = icmp ne i16 %n, 0
  %e = select i1 %z, i32 47, i32 0
  ret i32 %e
}

define i32 @m16_umax(<16 x i8> %a, <16 x i8> %b) noinline {
  %x = icmp slt <16 x i8> %a, zeroinitializer
  %y = icmp slt <16 x i8> %b, zeroinitializer
  %r = call <16 x i1> @llvm.umax.v16i1(<16 x i1> %x, <16 x i1> %y)
  %s = select <16 x i1> %r, <16 x i8> <i8 1, i8 2, i8 3, i8 4, i8 5, i8 6, i8 7, i8 8, i8 9, i8 10, i8 11, i8 12, i8 13, i8 14, i8 15, i8 16>, <16 x i8> zeroinitializer
  %d = icmp ne <16 x i8> %s, <i8 0, i8 2, i8 3, i8 4, i8 0, i8 6, i8 7, i8 8, i8 0, i8 10, i8 11, i8 12, i8 0, i8 14, i8 15, i8 16>
  %n = bitcast <16 x i1> %d to i16
  %z = icmp ne i16 %n, 0
  %e = select i1 %z, i32 48, i32 0
  ret i32 %e
}

define i32 @m16_umin(<16 x i8> %a, <16 x i8> %b) noinline {
  %x = icmp slt <16 x i8> %a, zeroinitializer
  %y = icmp slt <16 x i8> %b, zeroinitializer
  %r = call <16 x i1> @llvm.umin.v16i1(<16 x i1> %x, <16 x i1> %y)
  %s = select <16 x i1> %r, <16 x i8> <i8 1, i8 2, i8 3, i8 4, i8 5, i8 6, i8 7, i8 8, i8 9, i8 10, i8 11, i8 12, i8 13, i8 14, i8 15, i8 16>, <16 x i8> zeroinitializer
  %d = icmp ne <16 x i8> %s, <i8 0, i8 0, i8 0, i8 4, i8 0, i8 0, i8 0, i8 8, i8 0, i8 0, i8 0, i8 12, i8 0, i8 0, i8 0, i8 16>
  %n = bitcast <16 x i1> %d to i16
  %z = icmp ne i16 %n, 0
  %e = select i1 %z, i32 49, i32 0
  ret i32 %e
}

define i32 @m16_uadd_sat(<16 x i8> %a, <16 x i8> %b) noinline {
  %x = icmp slt <16 x i8> %a, zeroinitializer
  %y = icmp slt <16 x i8> %b, zeroinitializer
  %r = call <16 x i1> @llvm.uadd.sat.v16i1(<16 x i1> %x, <16 x i1> %y)
  %s = select <16 x i1> %r, <16 x i8> <i8 1, i8 2, i8 3, i8 4, i8 5, i8 6, i8 7, i8 8, i8 9, i8 10, i8 11, i8 12, i8 13, i8 14, i8 15, i8 16>, <16 x i8> zeroinitializer
  %d = icmp ne <16 x i8> %s, <i8 0, i8 2, i8 3, i8 4, i8 0, i8 6, i8 7, i8 8, i8 0, i8 10, i8 11, i8 12, i8 0, i8 14, i8 15, i8 16>
  %n = bitcast <16 x i1> %d to i16
  %z = icmp ne i16 %n, 0
  %e = select i1 %z, i32 50, i32 0
  ret i32 %e
}

define i32 @m16_usub_sat(<16 x i8> %a, <16 x i8> %b) noinline {
  %x = icmp slt <16 x i8> %a, zeroinitializer
  %y = icmp slt <16 x i8> %b, zeroinitializer
  %r = call <16 x i1> @llvm.usub.sat.v16i1(<16 x i1> %x, <16 x i1> %y)
  %s = select <16 x i1> %r, <16 x i8> <i8 1, i8 2, i8 3, i8 4, i8 5, i8 6, i8 7, i8 8, i8 9, i8 10, i8 11, i8 12, i8 13, i8 14, i8 15, i8 16>, <16 x i8> zeroinitializer
  %d = icmp ne <16 x i8> %s, <i8 0, i8 2, i8 0, i8 0, i8 0, i8 6, i8 0, i8 0, i8 0, i8 10, i8 0, i8 0, i8 0, i8 14, i8 0, i8 0>
  %n = bitcast <16 x i1> %d to i16
  %z = icmp ne i16 %n, 0
  %e = select i1 %z, i32 51, i32 0
  ret i32 %e
}

define i32 @m16_sadd_sat(<16 x i8> %a, <16 x i8> %b) noinline {
  %x = icmp slt <16 x i8> %a, zeroinitializer
  %y = icmp slt <16 x i8> %b, zeroinitializer
  %r = call <16 x i1> @llvm.sadd.sat.v16i1(<16 x i1> %x, <16 x i1> %y)
  %s = select <16 x i1> %r, <16 x i8> <i8 1, i8 2, i8 3, i8 4, i8 5, i8 6, i8 7, i8 8, i8 9, i8 10, i8 11, i8 12, i8 13, i8 14, i8 15, i8 16>, <16 x i8> zeroinitializer
  %d = icmp ne <16 x i8> %s, <i8 0, i8 2, i8 3, i8 4, i8 0, i8 6, i8 7, i8 8, i8 0, i8 10, i8 11, i8 12, i8 0, i8 14, i8 15, i8 16>
  %n = bitcast <16 x i1> %d to i16
  %z = icmp ne i16 %n, 0
  %e = select i1 %z, i32 52, i32 0
  ret i32 %e
}

define i32 @m16_ssub_sat(<16 x i8> %a, <16 x i8> %b) noinline {
  %x = icmp slt <16 x i8> %a, zeroinitializer
  %y = icmp slt <16 x i8> %b, zeroinitializer
  %r = call <16 x i1> @llvm.ssub.sat.v16i1(<16 x i1> %x, <16 x i1> %y)
  %s = select <16 x i1> %r, <16 x i8> <i8 1, i8 2, i8 3, i8 4, i8 5, i8 6, i8 7, i8 8, i8 9, i8 10, i8 11, i8 12, i8 13, i8 14, i8 15, i8 16>, <16 x i8> zeroinitializer
  %d = icmp ne <16 x i8> %s, <i8 0, i8 2, i8 0, i8 0, i8 0, i8 6, i8 0, i8 0, i8 0, i8 10, i8 0, i8 0, i8 0, i8 14, i8 0, i8 0>
  %n = bitcast <16 x i1> %d to i16
  %z = icmp ne i16 %n, 0
  %e = select i1 %z, i32 53, i32 0
  ret i32 %e
}

define i32 @m16_abs(<16 x i8> %a, <16 x i8> %b) noinline {
  %x = icmp slt <16 x i8> %a, zeroinitializer
  %y = icmp slt <16 x i8> %b, zeroinitializer
  %r = call <16 x i1> @llvm.abs.v16i1(<16 x i1> %x, i1 false)
  %s = select <16 x i1> %r, <16 x i8> <i8 1, i8 2, i8 3, i8 4, i8 5, i8 6, i8 7, i8 8, i8 9, i8 10, i8 11, i8 12, i8 13, i8 14, i8 15, i8 16>, <16 x i8> zeroinitializer
  %d = icmp ne <16 x i8> %s, <i8 0, i8 2, i8 0, i8 4, i8 0, i8 6, i8 0, i8 8, i8 0, i8 10, i8 0, i8 12, i8 0, i8 14, i8 0, i8 16>
  %n = bitcast <16 x i1> %d to i16
  %z = icmp ne i16 %n, 0
  %e = select i1 %z, i32 54, i32 0
  ret i32 %e
}

define i32 @m16_add(<16 x i8> %a, <16 x i8> %b) noinline {
  %x = icmp slt <16 x i8> %a, zeroinitializer
  %y = icmp slt <16 x i8> %b, zeroinitializer
  %r = add <16 x i1> %x, %y
  %s = select <16 x i1> %r, <16 x i8> <i8 1, i8 2, i8 3, i8 4, i8 5, i8 6, i8 7, i8 8, i8 9, i8 10, i8 11, i8 12, i8 13, i8 14, i8 15, i8 16>, <16 x i8> zeroinitializer
  %d = icmp ne <16 x i8> %s, <i8 0, i8 2, i8 3, i8 0, i8 0, i8 6, i8 7, i8 0, i8 0, i8 10, i8 11, i8 0, i8 0, i8 14, i8 15, i8 0>
  %n = bitcast <16 x i1> %d to i16
  %z = icmp ne i16 %n, 0
  %e = select i1 %z, i32 55, i32 0
  ret i32 %e
}

define i32 @m16_sub(<16 x i8> %a, <16 x i8> %b) noinline {
  %x = icmp slt <16 x i8> %a, zeroinitializer
  %y = icmp slt <16 x i8> %b, zeroinitializer
  %r = sub <16 x i1> %x, %y
  %s = select <16 x i1> %r, <16 x i8> <i8 1, i8 2, i8 3, i8 4, i8 5, i8 6, i8 7, i8 8, i8 9, i8 10, i8 11, i8 12, i8 13, i8 14, i8 15, i8 16>, <16 x i8> zeroinitializer
  %d = icmp ne <16 x i8> %s, <i8 0, i8 2, i8 3, i8 0, i8 0, i8 6, i8 7, i8 0, i8 0, i8 10, i8 11, i8 0, i8 0, i8 14, i8 15, i8 0>
  %n = bitcast <16 x i1> %d to i16
  %z = icmp ne i16 %n, 0
  %e = select i1 %z, i32 56, i32 0
  ret i32 %e
}

define i32 @m16_mul(<16 x i8> %a, <16 x i8> %b) noinline {
  %x = icmp slt <16 x i8> %a, zeroinitializer
  %y = icmp slt <16 x i8> %b, zeroinitializer
  %r = mul <16 x i1> %x, %y
  %s = select <16 x i1> %r, <16 x i8> <i8 1, i8 2, i8 3, i8 4, i8 5, i8 6, i8 7, i8 8, i8 9, i8 10, i8 11, i8 12, i8 13, i8 14, i8 15, i8 16>, <16 x i8> zeroinitializer
  %d = icmp ne <16 x i8> %s, <i8 0, i8 0, i8 0, i8 4, i8 0, i8 0, i8 0, i8 8, i8 0, i8 0, i8 0, i8 12, i8 0, i8 0, i8 0, i8 16>
  %n = bitcast <16 x i1> %d to i16
  %z = icmp ne i16 %n, 0
  %e = select i1 %z, i32 57, i32 0
  ret i32 %e
}

define i32 @m16_and(<16 x i8> %a, <16 x i8> %b) noinline {
  %x = icmp slt <16 x i8> %a, zeroinitializer
  %y = icmp slt <16 x i8> %b, zeroinitializer
  %r = and <16 x i1> %x, %y
  %s = select <16 x i1> %r, <16 x i8> <i8 1, i8 2, i8 3, i8 4, i8 5, i8 6, i8 7, i8 8, i8 9, i8 10, i8 11, i8 12, i8 13, i8 14, i8 15, i8 16>, <16 x i8> zeroinitializer
  %d = icmp ne <16 x i8> %s, <i8 0, i8 0, i8 0, i8 4, i8 0, i8 0, i8 0, i8 8, i8 0, i8 0, i8 0, i8 12, i8 0, i8 0, i8 0, i8 16>
  %n = bitcast <16 x i1> %d to i16
  %z = icmp ne i16 %n, 0
  %e = select i1 %z, i32 58, i32 0
  ret i32 %e
}

define i32 @m16_or(<16 x i8> %a, <16 x i8> %b) noinline {
  %x = icmp slt <16 x i8> %a, zeroinitializer
  %y = icmp slt <16 x i8> %b, zeroinitializer
  %r = or <16 x i1> %x, %y
  %s = select <16 x i1> %r, <16 x i8> <i8 1, i8 2, i8 3, i8 4, i8 5, i8 6, i8 7, i8 8, i8 9, i8 10, i8 11, i8 12, i8 13, i8 14, i8 15, i8 16>, <16 x i8> zeroinitializer
  %d = icmp ne <16 x i8> %s, <i8 0, i8 2, i8 3, i8 4, i8 0, i8 6, i8 7, i8 8, i8 0, i8 10, i8 11, i8 12, i8 0, i8 14, i8 15, i8 16>
  %n = bitcast <16 x i1> %d to i16
  %z = icmp ne i16 %n, 0
  %e = select i1 %z, i32 59, i32 0
  ret i32 %e
}

define i32 @m16_xor(<16 x i8> %a, <16 x i8> %b) noinline {
  %x = icmp slt <16 x i8> %a, zeroinitializer
  %y = icmp slt <16 x i8> %b, zeroinitializer
  %r = xor <16 x i1> %x, %y
  %s = select <16 x i1> %r, <16 x i8> <i8 1, i8 2, i8 3, i8 4, i8 5, i8 6, i8 7, i8 8, i8 9, i8 10, i8 11, i8 12, i8 13, i8 14, i8 15, i8 16>, <16 x i8> zeroinitializer
  %d = icmp ne <16 x i8> %s, <i8 0, i8 2, i8 3, i8 0, i8 0, i8 6, i8 7, i8 0, i8 0, i8 10, i8 11, i8 0, i8 0, i8 14, i8 15, i8 0>
  %n = bitcast <16 x i1> %d to i16
  %z = icmp ne i16 %n, 0
  %e = select i1 %z, i32 60, i32 0
  ret i32 %e
}

define i32 @main() {
  %c0 = call i32 @m2_smax(<2 x i64> <i64 0, i64 -5>, <2 x i64> <i64 0, i64 0>)
  %a0 = or i32 %c0, 0
  %c1 = call i32 @m2_smin(<2 x i64> <i64 0, i64 -5>, <2 x i64> <i64 0, i64 0>)
  %a1 = call i32 @llvm.umax.i32(i32 %a0, i32 %c1)
  %c2 = call i32 @m2_umax(<2 x i64> <i64 0, i64 -5>, <2 x i64> <i64 0, i64 0>)
  %a2 = call i32 @llvm.umax.i32(i32 %a1, i32 %c2)
  %c3 = call i32 @m2_umin(<2 x i64> <i64 0, i64 -5>, <2 x i64> <i64 0, i64 0>)
  %a3 = call i32 @llvm.umax.i32(i32 %a2, i32 %c3)
  %c4 = call i32 @m2_uadd_sat(<2 x i64> <i64 0, i64 -5>, <2 x i64> <i64 0, i64 0>)
  %a4 = call i32 @llvm.umax.i32(i32 %a3, i32 %c4)
  %c5 = call i32 @m2_usub_sat(<2 x i64> <i64 0, i64 -5>, <2 x i64> <i64 0, i64 0>)
  %a5 = call i32 @llvm.umax.i32(i32 %a4, i32 %c5)
  %c6 = call i32 @m2_sadd_sat(<2 x i64> <i64 0, i64 -5>, <2 x i64> <i64 0, i64 0>)
  %a6 = call i32 @llvm.umax.i32(i32 %a5, i32 %c6)
  %c7 = call i32 @m2_ssub_sat(<2 x i64> <i64 0, i64 -5>, <2 x i64> <i64 0, i64 0>)
  %a7 = call i32 @llvm.umax.i32(i32 %a6, i32 %c7)
  %c8 = call i32 @m2_abs(<2 x i64> <i64 0, i64 -5>, <2 x i64> <i64 0, i64 0>)
  %a8 = call i32 @llvm.umax.i32(i32 %a7, i32 %c8)
  %c9 = call i32 @m2_add(<2 x i64> <i64 0, i64 -5>, <2 x i64> <i64 0, i64 0>)
  %a9 = call i32 @llvm.umax.i32(i32 %a8, i32 %c9)
  %c10 = call i32 @m2_sub(<2 x i64> <i64 0, i64 -5>, <2 x i64> <i64 0, i64 0>)
  %a10 = call i32 @llvm.umax.i32(i32 %a9, i32 %c10)
  %c11 = call i32 @m2_mul(<2 x i64> <i64 0, i64 -5>, <2 x i64> <i64 0, i64 0>)
  %a11 = call i32 @llvm.umax.i32(i32 %a10, i32 %c11)
  %c12 = call i32 @m2_and(<2 x i64> <i64 0, i64 -5>, <2 x i64> <i64 0, i64 0>)
  %a12 = call i32 @llvm.umax.i32(i32 %a11, i32 %c12)
  %c13 = call i32 @m2_or(<2 x i64> <i64 0, i64 -5>, <2 x i64> <i64 0, i64 0>)
  %a13 = call i32 @llvm.umax.i32(i32 %a12, i32 %c13)
  %c14 = call i32 @m2_xor(<2 x i64> <i64 0, i64 -5>, <2 x i64> <i64 0, i64 0>)
  %a14 = call i32 @llvm.umax.i32(i32 %a13, i32 %c14)
  %c15 = call i32 @m4_smax(<4 x i32> <i32 0, i32 -5, i32 0, i32 -5>, <4 x i32> <i32 0, i32 0, i32 -5, i32 -5>)
  %a15 = call i32 @llvm.umax.i32(i32 %a14, i32 %c15)
  %c16 = call i32 @m4_smin(<4 x i32> <i32 0, i32 -5, i32 0, i32 -5>, <4 x i32> <i32 0, i32 0, i32 -5, i32 -5>)
  %a16 = call i32 @llvm.umax.i32(i32 %a15, i32 %c16)
  %c17 = call i32 @m4_umax(<4 x i32> <i32 0, i32 -5, i32 0, i32 -5>, <4 x i32> <i32 0, i32 0, i32 -5, i32 -5>)
  %a17 = call i32 @llvm.umax.i32(i32 %a16, i32 %c17)
  %c18 = call i32 @m4_umin(<4 x i32> <i32 0, i32 -5, i32 0, i32 -5>, <4 x i32> <i32 0, i32 0, i32 -5, i32 -5>)
  %a18 = call i32 @llvm.umax.i32(i32 %a17, i32 %c18)
  %c19 = call i32 @m4_uadd_sat(<4 x i32> <i32 0, i32 -5, i32 0, i32 -5>, <4 x i32> <i32 0, i32 0, i32 -5, i32 -5>)
  %a19 = call i32 @llvm.umax.i32(i32 %a18, i32 %c19)
  %c20 = call i32 @m4_usub_sat(<4 x i32> <i32 0, i32 -5, i32 0, i32 -5>, <4 x i32> <i32 0, i32 0, i32 -5, i32 -5>)
  %a20 = call i32 @llvm.umax.i32(i32 %a19, i32 %c20)
  %c21 = call i32 @m4_sadd_sat(<4 x i32> <i32 0, i32 -5, i32 0, i32 -5>, <4 x i32> <i32 0, i32 0, i32 -5, i32 -5>)
  %a21 = call i32 @llvm.umax.i32(i32 %a20, i32 %c21)
  %c22 = call i32 @m4_ssub_sat(<4 x i32> <i32 0, i32 -5, i32 0, i32 -5>, <4 x i32> <i32 0, i32 0, i32 -5, i32 -5>)
  %a22 = call i32 @llvm.umax.i32(i32 %a21, i32 %c22)
  %c23 = call i32 @m4_abs(<4 x i32> <i32 0, i32 -5, i32 0, i32 -5>, <4 x i32> <i32 0, i32 0, i32 -5, i32 -5>)
  %a23 = call i32 @llvm.umax.i32(i32 %a22, i32 %c23)
  %c24 = call i32 @m4_add(<4 x i32> <i32 0, i32 -5, i32 0, i32 -5>, <4 x i32> <i32 0, i32 0, i32 -5, i32 -5>)
  %a24 = call i32 @llvm.umax.i32(i32 %a23, i32 %c24)
  %c25 = call i32 @m4_sub(<4 x i32> <i32 0, i32 -5, i32 0, i32 -5>, <4 x i32> <i32 0, i32 0, i32 -5, i32 -5>)
  %a25 = call i32 @llvm.umax.i32(i32 %a24, i32 %c25)
  %c26 = call i32 @m4_mul(<4 x i32> <i32 0, i32 -5, i32 0, i32 -5>, <4 x i32> <i32 0, i32 0, i32 -5, i32 -5>)
  %a26 = call i32 @llvm.umax.i32(i32 %a25, i32 %c26)
  %c27 = call i32 @m4_and(<4 x i32> <i32 0, i32 -5, i32 0, i32 -5>, <4 x i32> <i32 0, i32 0, i32 -5, i32 -5>)
  %a27 = call i32 @llvm.umax.i32(i32 %a26, i32 %c27)
  %c28 = call i32 @m4_or(<4 x i32> <i32 0, i32 -5, i32 0, i32 -5>, <4 x i32> <i32 0, i32 0, i32 -5, i32 -5>)
  %a28 = call i32 @llvm.umax.i32(i32 %a27, i32 %c28)
  %c29 = call i32 @m4_xor(<4 x i32> <i32 0, i32 -5, i32 0, i32 -5>, <4 x i32> <i32 0, i32 0, i32 -5, i32 -5>)
  %a29 = call i32 @llvm.umax.i32(i32 %a28, i32 %c29)
  %c30 = call i32 @m8_smax(<8 x i16> <i16 0, i16 -5, i16 0, i16 -5, i16 0, i16 -5, i16 0, i16 -5>, <8 x i16> <i16 0, i16 0, i16 -5, i16 -5, i16 0, i16 0, i16 -5, i16 -5>)
  %a30 = call i32 @llvm.umax.i32(i32 %a29, i32 %c30)
  %c31 = call i32 @m8_smin(<8 x i16> <i16 0, i16 -5, i16 0, i16 -5, i16 0, i16 -5, i16 0, i16 -5>, <8 x i16> <i16 0, i16 0, i16 -5, i16 -5, i16 0, i16 0, i16 -5, i16 -5>)
  %a31 = call i32 @llvm.umax.i32(i32 %a30, i32 %c31)
  %c32 = call i32 @m8_umax(<8 x i16> <i16 0, i16 -5, i16 0, i16 -5, i16 0, i16 -5, i16 0, i16 -5>, <8 x i16> <i16 0, i16 0, i16 -5, i16 -5, i16 0, i16 0, i16 -5, i16 -5>)
  %a32 = call i32 @llvm.umax.i32(i32 %a31, i32 %c32)
  %c33 = call i32 @m8_umin(<8 x i16> <i16 0, i16 -5, i16 0, i16 -5, i16 0, i16 -5, i16 0, i16 -5>, <8 x i16> <i16 0, i16 0, i16 -5, i16 -5, i16 0, i16 0, i16 -5, i16 -5>)
  %a33 = call i32 @llvm.umax.i32(i32 %a32, i32 %c33)
  %c34 = call i32 @m8_uadd_sat(<8 x i16> <i16 0, i16 -5, i16 0, i16 -5, i16 0, i16 -5, i16 0, i16 -5>, <8 x i16> <i16 0, i16 0, i16 -5, i16 -5, i16 0, i16 0, i16 -5, i16 -5>)
  %a34 = call i32 @llvm.umax.i32(i32 %a33, i32 %c34)
  %c35 = call i32 @m8_usub_sat(<8 x i16> <i16 0, i16 -5, i16 0, i16 -5, i16 0, i16 -5, i16 0, i16 -5>, <8 x i16> <i16 0, i16 0, i16 -5, i16 -5, i16 0, i16 0, i16 -5, i16 -5>)
  %a35 = call i32 @llvm.umax.i32(i32 %a34, i32 %c35)
  %c36 = call i32 @m8_sadd_sat(<8 x i16> <i16 0, i16 -5, i16 0, i16 -5, i16 0, i16 -5, i16 0, i16 -5>, <8 x i16> <i16 0, i16 0, i16 -5, i16 -5, i16 0, i16 0, i16 -5, i16 -5>)
  %a36 = call i32 @llvm.umax.i32(i32 %a35, i32 %c36)
  %c37 = call i32 @m8_ssub_sat(<8 x i16> <i16 0, i16 -5, i16 0, i16 -5, i16 0, i16 -5, i16 0, i16 -5>, <8 x i16> <i16 0, i16 0, i16 -5, i16 -5, i16 0, i16 0, i16 -5, i16 -5>)
  %a37 = call i32 @llvm.umax.i32(i32 %a36, i32 %c37)
  %c38 = call i32 @m8_abs(<8 x i16> <i16 0, i16 -5, i16 0, i16 -5, i16 0, i16 -5, i16 0, i16 -5>, <8 x i16> <i16 0, i16 0, i16 -5, i16 -5, i16 0, i16 0, i16 -5, i16 -5>)
  %a38 = call i32 @llvm.umax.i32(i32 %a37, i32 %c38)
  %c39 = call i32 @m8_add(<8 x i16> <i16 0, i16 -5, i16 0, i16 -5, i16 0, i16 -5, i16 0, i16 -5>, <8 x i16> <i16 0, i16 0, i16 -5, i16 -5, i16 0, i16 0, i16 -5, i16 -5>)
  %a39 = call i32 @llvm.umax.i32(i32 %a38, i32 %c39)
  %c40 = call i32 @m8_sub(<8 x i16> <i16 0, i16 -5, i16 0, i16 -5, i16 0, i16 -5, i16 0, i16 -5>, <8 x i16> <i16 0, i16 0, i16 -5, i16 -5, i16 0, i16 0, i16 -5, i16 -5>)
  %a40 = call i32 @llvm.umax.i32(i32 %a39, i32 %c40)
  %c41 = call i32 @m8_mul(<8 x i16> <i16 0, i16 -5, i16 0, i16 -5, i16 0, i16 -5, i16 0, i16 -5>, <8 x i16> <i16 0, i16 0, i16 -5, i16 -5, i16 0, i16 0, i16 -5, i16 -5>)
  %a41 = call i32 @llvm.umax.i32(i32 %a40, i32 %c41)
  %c42 = call i32 @m8_and(<8 x i16> <i16 0, i16 -5, i16 0, i16 -5, i16 0, i16 -5, i16 0, i16 -5>, <8 x i16> <i16 0, i16 0, i16 -5, i16 -5, i16 0, i16 0, i16 -5, i16 -5>)
  %a42 = call i32 @llvm.umax.i32(i32 %a41, i32 %c42)
  %c43 = call i32 @m8_or(<8 x i16> <i16 0, i16 -5, i16 0, i16 -5, i16 0, i16 -5, i16 0, i16 -5>, <8 x i16> <i16 0, i16 0, i16 -5, i16 -5, i16 0, i16 0, i16 -5, i16 -5>)
  %a43 = call i32 @llvm.umax.i32(i32 %a42, i32 %c43)
  %c44 = call i32 @m8_xor(<8 x i16> <i16 0, i16 -5, i16 0, i16 -5, i16 0, i16 -5, i16 0, i16 -5>, <8 x i16> <i16 0, i16 0, i16 -5, i16 -5, i16 0, i16 0, i16 -5, i16 -5>)
  %a44 = call i32 @llvm.umax.i32(i32 %a43, i32 %c44)
  %c45 = call i32 @m16_smax(<16 x i8> <i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5>, <16 x i8> <i8 0, i8 0, i8 -5, i8 -5, i8 0, i8 0, i8 -5, i8 -5, i8 0, i8 0, i8 -5, i8 -5, i8 0, i8 0, i8 -5, i8 -5>)
  %a45 = call i32 @llvm.umax.i32(i32 %a44, i32 %c45)
  %c46 = call i32 @m16_smin(<16 x i8> <i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5>, <16 x i8> <i8 0, i8 0, i8 -5, i8 -5, i8 0, i8 0, i8 -5, i8 -5, i8 0, i8 0, i8 -5, i8 -5, i8 0, i8 0, i8 -5, i8 -5>)
  %a46 = call i32 @llvm.umax.i32(i32 %a45, i32 %c46)
  %c47 = call i32 @m16_umax(<16 x i8> <i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5>, <16 x i8> <i8 0, i8 0, i8 -5, i8 -5, i8 0, i8 0, i8 -5, i8 -5, i8 0, i8 0, i8 -5, i8 -5, i8 0, i8 0, i8 -5, i8 -5>)
  %a47 = call i32 @llvm.umax.i32(i32 %a46, i32 %c47)
  %c48 = call i32 @m16_umin(<16 x i8> <i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5>, <16 x i8> <i8 0, i8 0, i8 -5, i8 -5, i8 0, i8 0, i8 -5, i8 -5, i8 0, i8 0, i8 -5, i8 -5, i8 0, i8 0, i8 -5, i8 -5>)
  %a48 = call i32 @llvm.umax.i32(i32 %a47, i32 %c48)
  %c49 = call i32 @m16_uadd_sat(<16 x i8> <i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5>, <16 x i8> <i8 0, i8 0, i8 -5, i8 -5, i8 0, i8 0, i8 -5, i8 -5, i8 0, i8 0, i8 -5, i8 -5, i8 0, i8 0, i8 -5, i8 -5>)
  %a49 = call i32 @llvm.umax.i32(i32 %a48, i32 %c49)
  %c50 = call i32 @m16_usub_sat(<16 x i8> <i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5>, <16 x i8> <i8 0, i8 0, i8 -5, i8 -5, i8 0, i8 0, i8 -5, i8 -5, i8 0, i8 0, i8 -5, i8 -5, i8 0, i8 0, i8 -5, i8 -5>)
  %a50 = call i32 @llvm.umax.i32(i32 %a49, i32 %c50)
  %c51 = call i32 @m16_sadd_sat(<16 x i8> <i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5>, <16 x i8> <i8 0, i8 0, i8 -5, i8 -5, i8 0, i8 0, i8 -5, i8 -5, i8 0, i8 0, i8 -5, i8 -5, i8 0, i8 0, i8 -5, i8 -5>)
  %a51 = call i32 @llvm.umax.i32(i32 %a50, i32 %c51)
  %c52 = call i32 @m16_ssub_sat(<16 x i8> <i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5>, <16 x i8> <i8 0, i8 0, i8 -5, i8 -5, i8 0, i8 0, i8 -5, i8 -5, i8 0, i8 0, i8 -5, i8 -5, i8 0, i8 0, i8 -5, i8 -5>)
  %a52 = call i32 @llvm.umax.i32(i32 %a51, i32 %c52)
  %c53 = call i32 @m16_abs(<16 x i8> <i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5>, <16 x i8> <i8 0, i8 0, i8 -5, i8 -5, i8 0, i8 0, i8 -5, i8 -5, i8 0, i8 0, i8 -5, i8 -5, i8 0, i8 0, i8 -5, i8 -5>)
  %a53 = call i32 @llvm.umax.i32(i32 %a52, i32 %c53)
  %c54 = call i32 @m16_add(<16 x i8> <i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5>, <16 x i8> <i8 0, i8 0, i8 -5, i8 -5, i8 0, i8 0, i8 -5, i8 -5, i8 0, i8 0, i8 -5, i8 -5, i8 0, i8 0, i8 -5, i8 -5>)
  %a54 = call i32 @llvm.umax.i32(i32 %a53, i32 %c54)
  %c55 = call i32 @m16_sub(<16 x i8> <i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5>, <16 x i8> <i8 0, i8 0, i8 -5, i8 -5, i8 0, i8 0, i8 -5, i8 -5, i8 0, i8 0, i8 -5, i8 -5, i8 0, i8 0, i8 -5, i8 -5>)
  %a55 = call i32 @llvm.umax.i32(i32 %a54, i32 %c55)
  %c56 = call i32 @m16_mul(<16 x i8> <i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5>, <16 x i8> <i8 0, i8 0, i8 -5, i8 -5, i8 0, i8 0, i8 -5, i8 -5, i8 0, i8 0, i8 -5, i8 -5, i8 0, i8 0, i8 -5, i8 -5>)
  %a56 = call i32 @llvm.umax.i32(i32 %a55, i32 %c56)
  %c57 = call i32 @m16_and(<16 x i8> <i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5>, <16 x i8> <i8 0, i8 0, i8 -5, i8 -5, i8 0, i8 0, i8 -5, i8 -5, i8 0, i8 0, i8 -5, i8 -5, i8 0, i8 0, i8 -5, i8 -5>)
  %a57 = call i32 @llvm.umax.i32(i32 %a56, i32 %c57)
  %c58 = call i32 @m16_or(<16 x i8> <i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5>, <16 x i8> <i8 0, i8 0, i8 -5, i8 -5, i8 0, i8 0, i8 -5, i8 -5, i8 0, i8 0, i8 -5, i8 -5, i8 0, i8 0, i8 -5, i8 -5>)
  %a58 = call i32 @llvm.umax.i32(i32 %a57, i32 %c58)
  %c59 = call i32 @m16_xor(<16 x i8> <i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5, i8 0, i8 -5>, <16 x i8> <i8 0, i8 0, i8 -5, i8 -5, i8 0, i8 0, i8 -5, i8 -5, i8 0, i8 0, i8 -5, i8 -5, i8 0, i8 0, i8 -5, i8 -5>)
  %a59 = call i32 @llvm.umax.i32(i32 %a58, i32 %c59)
  ret i32 %a59
}

declare <16 x i1> @llvm.abs.v16i1(<16 x i1>, i1)
declare <16 x i1> @llvm.sadd.sat.v16i1(<16 x i1>, <16 x i1>)
declare <16 x i1> @llvm.smax.v16i1(<16 x i1>, <16 x i1>)
declare <16 x i1> @llvm.smin.v16i1(<16 x i1>, <16 x i1>)
declare <16 x i1> @llvm.ssub.sat.v16i1(<16 x i1>, <16 x i1>)
declare <16 x i1> @llvm.uadd.sat.v16i1(<16 x i1>, <16 x i1>)
declare <16 x i1> @llvm.umax.v16i1(<16 x i1>, <16 x i1>)
declare <16 x i1> @llvm.umin.v16i1(<16 x i1>, <16 x i1>)
declare <16 x i1> @llvm.usub.sat.v16i1(<16 x i1>, <16 x i1>)
declare <2 x i1> @llvm.abs.v2i1(<2 x i1>, i1)
declare <2 x i1> @llvm.sadd.sat.v2i1(<2 x i1>, <2 x i1>)
declare <2 x i1> @llvm.smax.v2i1(<2 x i1>, <2 x i1>)
declare <2 x i1> @llvm.smin.v2i1(<2 x i1>, <2 x i1>)
declare <2 x i1> @llvm.ssub.sat.v2i1(<2 x i1>, <2 x i1>)
declare <2 x i1> @llvm.uadd.sat.v2i1(<2 x i1>, <2 x i1>)
declare <2 x i1> @llvm.umax.v2i1(<2 x i1>, <2 x i1>)
declare <2 x i1> @llvm.umin.v2i1(<2 x i1>, <2 x i1>)
declare <2 x i1> @llvm.usub.sat.v2i1(<2 x i1>, <2 x i1>)
declare <4 x i1> @llvm.abs.v4i1(<4 x i1>, i1)
declare <4 x i1> @llvm.sadd.sat.v4i1(<4 x i1>, <4 x i1>)
declare <4 x i1> @llvm.smax.v4i1(<4 x i1>, <4 x i1>)
declare <4 x i1> @llvm.smin.v4i1(<4 x i1>, <4 x i1>)
declare <4 x i1> @llvm.ssub.sat.v4i1(<4 x i1>, <4 x i1>)
declare <4 x i1> @llvm.uadd.sat.v4i1(<4 x i1>, <4 x i1>)
declare <4 x i1> @llvm.umax.v4i1(<4 x i1>, <4 x i1>)
declare <4 x i1> @llvm.umin.v4i1(<4 x i1>, <4 x i1>)
declare <4 x i1> @llvm.usub.sat.v4i1(<4 x i1>, <4 x i1>)
declare <8 x i1> @llvm.abs.v8i1(<8 x i1>, i1)
declare <8 x i1> @llvm.sadd.sat.v8i1(<8 x i1>, <8 x i1>)
declare <8 x i1> @llvm.smax.v8i1(<8 x i1>, <8 x i1>)
declare <8 x i1> @llvm.smin.v8i1(<8 x i1>, <8 x i1>)
declare <8 x i1> @llvm.ssub.sat.v8i1(<8 x i1>, <8 x i1>)
declare <8 x i1> @llvm.uadd.sat.v8i1(<8 x i1>, <8 x i1>)
declare <8 x i1> @llvm.umax.v8i1(<8 x i1>, <8 x i1>)
declare <8 x i1> @llvm.umin.v8i1(<8 x i1>, <8 x i1>)
declare <8 x i1> @llvm.usub.sat.v8i1(<8 x i1>, <8 x i1>)
declare i32 @llvm.umax.i32(i32, i32)
