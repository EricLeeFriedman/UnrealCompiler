target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i64 @"?wide@@YA_J_J@Z"(i64 %a0) noinline "target-features"="+cmov,+crc32,+cx16,+cx8,+fxsr,+mmx,+popcnt,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+pclmul,+avx2,+vpclmulqdq" {
L0:
  %v12 = alloca i64, align 8
  %v14 = alloca <4 x i64>, align 32
  %v15 = alloca <4 x i64>, align 32
  %v16 = alloca <4 x i64>, align 32
  store i64 %a0, ptr %v12, align 8
  store <4 x i64> zeroinitializer, ptr %v14, align 1
  %t0 = load i64, ptr %v12, align 8
  store i64 %t0, ptr %v14, align 8
  %t1 = sext i32 0 to i64
  %t2 = getelementptr inbounds i8, ptr %v14, i64 8
  store i64 %t1, ptr %t2, align 8
  %t3 = load i64, ptr %v12, align 8
  %t4 = sext i32 1 to i64
  %t5 = add nsw i64 %t3, %t4
  %t6 = getelementptr inbounds i8, ptr %v14, i64 16
  store i64 %t5, ptr %t6, align 8
  %t7 = sext i32 0 to i64
  %t8 = getelementptr inbounds i8, ptr %v14, i64 24
  store i64 %t7, ptr %t8, align 8
  store <4 x i64> zeroinitializer, ptr %v15, align 1
  %t9 = sext i32 3 to i64
  store i64 %t9, ptr %v15, align 8
  %t10 = sext i32 0 to i64
  %t11 = getelementptr inbounds i8, ptr %v15, i64 8
  store i64 %t10, ptr %t11, align 8
  %t12 = sext i32 3 to i64
  %t13 = getelementptr inbounds i8, ptr %v15, i64 16
  store i64 %t12, ptr %t13, align 8
  %t14 = sext i32 0 to i64
  %t15 = getelementptr inbounds i8, ptr %v15, i64 24
  store i64 %t14, ptr %t15, align 8
  %t16 = load <4 x i64>, ptr %v14, align 1
  %t17 = load <4 x i64>, ptr %v15, align 1
  %t18 = call <4 x i64> @llvm.x86.pclmulqdq.256(<4 x i64> %t16, <4 x i64> %t17, i8 0)
  store <4 x i64> %t18, ptr %v16, align 1
  %t19 = sext i32 0 to i64
  %t20 = mul i64 %t19, 8
  %t21 = getelementptr inbounds i8, ptr %v16, i64 %t20
  %t22 = load i64, ptr %t21, align 8
  %t23 = sext i32 100 to i64
  %t24 = mul nsw i64 %t22, %t23
  %t25 = sext i32 2 to i64
  %t26 = mul i64 %t25, 8
  %t27 = getelementptr inbounds i8, ptr %v16, i64 %t26
  %t28 = load i64, ptr %t27, align 8
  %t29 = add nsw i64 %t24, %t28
  ret i64 %t29
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = sext i32 4 to i64
  %t1 = call i64 @"?wide@@YA_J_J@Z"(i64 %t0)
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

declare <4 x i64> @llvm.x86.pclmulqdq.256(<4 x i64>, <4 x i64>, i8)

