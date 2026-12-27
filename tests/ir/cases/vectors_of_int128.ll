target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local <2 x i128> @"?sum@@YA?AT?$__vector@_L$01@__clang@@T12@0@Z"(<2 x i128> %a0, <2 x i128> %a1) "target-features"="+cmov,+crc32,+cx16,+cx8,+fxsr,+mmx,+popcnt,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+avx" {
L0:
  %v13 = alloca <2 x i128>, align 32
  %v14 = alloca <2 x i128>, align 32
  store <2 x i128> %a0, ptr %v13, align 1
  store <2 x i128> %a1, ptr %v14, align 1
  %t0 = load <2 x i128>, ptr %v13, align 1
  %t1 = load <2 x i128>, ptr %v14, align 1
  %t2 = sext i32 3 to i128
  %t3 = insertelement <2 x i128> poison, i128 %t2, i64 0
  %t4 = shufflevector <2 x i128> %t3, <2 x i128> poison, <2 x i32> zeroinitializer
  %t5 = mul <2 x i128> %t1, %t4
  %t6 = add <2 x i128> %t0, %t5
  %t7 = load <2 x i128>, ptr %v13, align 1
  %t8 = sext i32 1 to i128
  %t9 = insertelement <2 x i128> poison, i128 %t8, i64 0
  %t10 = shufflevector <2 x i128> %t9, <2 x i128> poison, <2 x i32> zeroinitializer
  %t11 = shl <2 x i128> %t7, %t10
  %t12 = sub <2 x i128> %t6, %t11
  %t13 = load <2 x i128>, ptr %v14, align 1
  %t14 = sext i32 1 to i128
  %t15 = insertelement <2 x i128> poison, i128 %t14, i64 0
  %t16 = shufflevector <2 x i128> %t15, <2 x i128> poison, <2 x i32> zeroinitializer
  %t17 = ashr <2 x i128> %t13, %t16
  %t18 = add <2 x i128> %t12, %t17
  ret <2 x i128> %t18
}

define dso_local i32 @"?run@@YAHXZ"() "target-features"="+cmov,+crc32,+cx16,+cx8,+fxsr,+mmx,+popcnt,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+avx" {
L0:
  %v17 = alloca <2 x i128>, align 32
  %v18 = alloca <2 x i128>, align 32
  %v19 = alloca <2 x i128>, align 32
  %v20 = alloca <2 x i128>, align 32
  %v21 = alloca <2 x i128>, align 32
  %v22 = alloca <2 x i128>, align 32
  store <2 x i128> zeroinitializer, ptr %v17, align 1
  %t0 = sext i32 5 to i128
  store i128 %t0, ptr %v17, align 16
  %t1 = sub nsw i32 0, 9
  %t2 = sext i32 %t1 to i128
  %t3 = getelementptr inbounds i8, ptr %v17, i64 16
  store i128 %t2, ptr %t3, align 16
  %t4 = sext i32 7 to i128
  %t5 = insertelement <2 x i128> zeroinitializer, i128 %t4, i32 0
  %t6 = sext i32 11 to i128
  %t7 = insertelement <2 x i128> %t5, i128 %t6, i32 1
  %t8 = load <2 x i128>, ptr %v17, align 1
  %t9 = call <2 x i128> @"?sum@@YA?AT?$__vector@_L$01@__clang@@T12@0@Z"(<2 x i128> %t8, <2 x i128> %t7)
  store <2 x i128> %t9, ptr %v18, align 1
  %t10 = load <2 x i128>, ptr %v17, align 1
  %t11 = load <2 x i128>, ptr %v18, align 1
  %t12 = add <2 x i128> %t11, %t10
  store <2 x i128> %t12, ptr %v18, align 1
  %t13 = load <2 x i128>, ptr %v18, align 1
  %t14 = load <2 x i128>, ptr %v17, align 1
  %t15 = icmp sgt <2 x i128> %t13, %t14
  %t16 = sext <2 x i1> %t15 to <2 x i128>
  store <2 x i128> %t16, ptr %v19, align 1
  store <2 x i128> zeroinitializer, ptr %v20, align 1
  %t17 = sext i32 0 to i128
  store i128 %t17, ptr %v20, align 16
  %t18 = sext i32 3 to i128
  %t19 = getelementptr inbounds i8, ptr %v20, i64 16
  store i128 %t18, ptr %t19, align 16
  %t20 = load <2 x i128>, ptr %v20, align 1
  %t21 = icmp eq <2 x i128> %t20, zeroinitializer
  %t22 = sext <2 x i1> %t21 to <2 x i128>
  store <2 x i128> %t22, ptr %v21, align 1
  %t23 = load <2 x i128>, ptr %v17, align 1
  %t24 = xor <2 x i128> %t23, splat (i128 -1)
  store <2 x i128> %t24, ptr %v22, align 1
  %t25 = sext i32 0 to i64
  %t26 = mul i64 %t25, 16
  %t27 = getelementptr inbounds i8, ptr %v18, i64 %t26
  %t28 = load i128, ptr %t27, align 16
  %t29 = sext i32 100 to i128
  %t30 = mul nsw i128 %t28, %t29
  %t31 = sext i32 1 to i64
  %t32 = mul i64 %t31, 16
  %t33 = getelementptr inbounds i8, ptr %v18, i64 %t32
  %t34 = load i128, ptr %t33, align 16
  %t35 = sext i32 10 to i128
  %t36 = mul nsw i128 %t34, %t35
  %t37 = add nsw i128 %t30, %t36
  %t38 = sext i32 0 to i64
  %t39 = mul i64 %t38, 16
  %t40 = getelementptr inbounds i8, ptr %v19, i64 %t39
  %t41 = load i128, ptr %t40, align 16
  %t42 = add nsw i128 %t37, %t41
  %t43 = sext i32 1 to i64
  %t44 = mul i64 %t43, 16
  %t45 = getelementptr inbounds i8, ptr %v19, i64 %t44
  %t46 = load i128, ptr %t45, align 16
  %t47 = add nsw i128 %t42, %t46
  %t48 = sext i32 0 to i64
  %t49 = mul i64 %t48, 16
  %t50 = getelementptr inbounds i8, ptr %v21, i64 %t49
  %t51 = load i128, ptr %t50, align 16
  %t52 = sext i32 1000 to i128
  %t53 = mul nsw i128 %t51, %t52
  %t54 = add nsw i128 %t47, %t53
  %t55 = sext i32 1 to i64
  %t56 = mul i64 %t55, 16
  %t57 = getelementptr inbounds i8, ptr %v21, i64 %t56
  %t58 = load i128, ptr %t57, align 16
  %t59 = add nsw i128 %t54, %t58
  %t60 = sext i32 0 to i64
  %t61 = mul i64 %t60, 16
  %t62 = getelementptr inbounds i8, ptr %v22, i64 %t61
  %t63 = load i128, ptr %t62, align 16
  %t64 = add nsw i128 %t59, %t63
  %t65 = zext i64 32 to i128
  %t66 = add nsw i128 %t64, %t65
  %t67 = trunc i128 %t66 to i32
  ret i32 %t67
}

