target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v20 = alloca [2 x <4 x i64>], align 32
  call void @llvm.memset.p0.i64(ptr align 32 %v20, i8 0, i64 64, i1 false)
  store <4 x i64> zeroinitializer, ptr %v20, align 1
  %t0 = sext i32 1 to i64
  store i64 %t0, ptr %v20, align 8
  %t1 = sext i32 2 to i64
  %t2 = getelementptr inbounds i8, ptr %v20, i64 8
  store i64 %t1, ptr %t2, align 8
  %t3 = sext i32 1 to i64
  %t4 = getelementptr inbounds i8, ptr %v20, i64 16
  store i64 %t3, ptr %t4, align 8
  %t5 = sext i32 2 to i64
  %t6 = getelementptr inbounds i8, ptr %v20, i64 24
  store i64 %t5, ptr %t6, align 8
  %t7 = getelementptr inbounds i8, ptr %v20, i64 32
  store <4 x i64> zeroinitializer, ptr %t7, align 1
  %t8 = sext i32 3 to i64
  store i64 %t8, ptr %t7, align 8
  %t9 = sext i32 4 to i64
  %t10 = getelementptr inbounds i8, ptr %t7, i64 8
  store i64 %t9, ptr %t10, align 8
  %t11 = sext i32 3 to i64
  %t12 = getelementptr inbounds i8, ptr %t7, i64 16
  store i64 %t11, ptr %t12, align 8
  %t13 = sext i32 4 to i64
  %t14 = getelementptr inbounds i8, ptr %t7, i64 24
  store i64 %t13, ptr %t14, align 8
  %t15 = call zeroext i1 @"?has_vaes@@YA_NXZ"()
  br i1 %t15, label %L1, label %L2
L1:
  call void @"?rounds@@YAXPEAT__m256i@@@Z"(ptr %v20)
  %t16 = sext i32 0 to i64
  %t17 = mul i64 %t16, 32
  %t18 = getelementptr inbounds i8, ptr %v20, i64 %t17
  %t19 = sext i32 0 to i64
  %t20 = mul i64 %t19, 8
  %t21 = getelementptr inbounds i8, ptr %t18, i64 %t20
  %t22 = load i64, ptr %t21, align 8
  %t23 = sext i32 0 to i64
  %t24 = mul i64 %t23, 32
  %t25 = getelementptr inbounds i8, ptr %v20, i64 %t24
  %t26 = sext i32 2 to i64
  %t27 = mul i64 %t26, 8
  %t28 = getelementptr inbounds i8, ptr %t25, i64 %t27
  %t29 = load i64, ptr %t28, align 8
  %t30 = icmp ne i64 %t22, %t29
  br i1 %t30, label %L4, label %L3
L3:
  %t31 = sext i32 0 to i64
  %t32 = mul i64 %t31, 32
  %t33 = getelementptr inbounds i8, ptr %v20, i64 %t32
  %t34 = sext i32 1 to i64
  %t35 = mul i64 %t34, 8
  %t36 = getelementptr inbounds i8, ptr %t33, i64 %t35
  %t37 = load i64, ptr %t36, align 8
  %t38 = sext i32 0 to i64
  %t39 = mul i64 %t38, 32
  %t40 = getelementptr inbounds i8, ptr %v20, i64 %t39
  %t41 = sext i32 3 to i64
  %t42 = mul i64 %t41, 8
  %t43 = getelementptr inbounds i8, ptr %t40, i64 %t42
  %t44 = load i64, ptr %t43, align 8
  %t45 = icmp ne i64 %t37, %t44
  br label %L4
L4:
  %t46 = phi i1 [ true, %L1 ], [ %t45, %L3 ]
  br i1 %t46, label %L6, label %L5
L5:
  %t47 = sext i32 0 to i64
  %t48 = mul i64 %t47, 32
  %t49 = getelementptr inbounds i8, ptr %v20, i64 %t48
  %t50 = sext i32 0 to i64
  %t51 = mul i64 %t50, 8
  %t52 = getelementptr inbounds i8, ptr %t49, i64 %t51
  %t53 = load i64, ptr %t52, align 8
  %t54 = sext i32 1 to i64
  %t55 = icmp eq i64 %t53, %t54
  br label %L6
L6:
  %t56 = phi i1 [ true, %L4 ], [ %t55, %L5 ]
  br i1 %t56, label %L7, label %L8
L7:
  ret i32 1
L8:
  br label %L2
L2:
  ret i32 7
}

define internal zeroext i1 @"?has_vaes@@YA_NXZ"() {
L0:
  %v15 = alloca i32, align 4
  %v16 = alloca i32, align 4
  %v17 = alloca i32, align 4
  %v18 = alloca i32, align 4
  store i32 7, ptr %v15, align 4
  store i32 0, ptr %v16, align 4
  store i32 0, ptr %v17, align 4
  store i32 0, ptr %v18, align 4
  %t0 = load i32, ptr %v15, align 4
  %t1 = load i32, ptr %v17, align 4
  %t2 = call { i32, i32, i32, i32 } asm sideeffect "cpuid", "={ax},={bx},={cx},={dx},0,2,~{dirflag},~{fpsr},~{flags}"(i32 %t0, i32 %t1)
  %t3 = extractvalue { i32, i32, i32, i32 } %t2, 0
  store i32 %t3, ptr %v15, align 4
  %t4 = extractvalue { i32, i32, i32, i32 } %t2, 1
  store i32 %t4, ptr %v16, align 4
  %t5 = extractvalue { i32, i32, i32, i32 } %t2, 2
  store i32 %t5, ptr %v17, align 4
  %t6 = extractvalue { i32, i32, i32, i32 } %t2, 3
  store i32 %t6, ptr %v18, align 4
  %t7 = load i32, ptr %v17, align 4
  %t8 = lshr i32 %t7, 9
  %t9 = and i32 %t8, 1
  %t10 = icmp ne i32 %t9, 0
  br i1 %t10, label %L1, label %L2
L1:
  %t11 = load i32, ptr %v16, align 4
  %t12 = lshr i32 %t11, 5
  %t13 = and i32 %t12, 1
  %t14 = icmp ne i32 %t13, 0
  br label %L2
L2:
  %t15 = phi i1 [ false, %L0 ], [ %t14, %L1 ]
  ret i1 %t15
}

define internal void @"?rounds@@YAXPEAT__m256i@@@Z"(ptr %a0) noinline "target-features"="+cmov,+crc32,+cx16,+cx8,+fxsr,+mmx,+popcnt,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+vaes" {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 32
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load <4 x i64>, ptr %t3, align 1
  %t5 = load ptr, ptr %v12, align 8
  %t6 = sext i32 1 to i64
  %t7 = mul i64 %t6, 32
  %t8 = getelementptr inbounds i8, ptr %t5, i64 %t7
  %t9 = load <4 x i64>, ptr %t8, align 1
  %t10 = call <4 x i64> @llvm.x86.aesni.aesenc.256(<4 x i64> %t4, <4 x i64> %t9)
  %t11 = load ptr, ptr %v12, align 8
  %t12 = sext i32 0 to i64
  %t13 = mul i64 %t12, 32
  %t14 = getelementptr inbounds i8, ptr %t11, i64 %t13
  store <4 x i64> %t10, ptr %t14, align 1
  %t15 = load ptr, ptr %v12, align 8
  %t16 = sext i32 0 to i64
  %t17 = mul i64 %t16, 32
  %t18 = getelementptr inbounds i8, ptr %t15, i64 %t17
  %t19 = load <4 x i64>, ptr %t18, align 1
  %t20 = load ptr, ptr %v12, align 8
  %t21 = sext i32 1 to i64
  %t22 = mul i64 %t21, 32
  %t23 = getelementptr inbounds i8, ptr %t20, i64 %t22
  %t24 = load <4 x i64>, ptr %t23, align 1
  %t25 = call <4 x i64> @llvm.x86.aesni.aesenclast.256(<4 x i64> %t19, <4 x i64> %t24)
  %t26 = load ptr, ptr %v12, align 8
  %t27 = sext i32 0 to i64
  %t28 = mul i64 %t27, 32
  %t29 = getelementptr inbounds i8, ptr %t26, i64 %t28
  store <4 x i64> %t25, ptr %t29, align 1
  %t30 = load ptr, ptr %v12, align 8
  %t31 = sext i32 0 to i64
  %t32 = mul i64 %t31, 32
  %t33 = getelementptr inbounds i8, ptr %t30, i64 %t32
  %t34 = load <4 x i64>, ptr %t33, align 1
  %t35 = load ptr, ptr %v12, align 8
  %t36 = sext i32 1 to i64
  %t37 = mul i64 %t36, 32
  %t38 = getelementptr inbounds i8, ptr %t35, i64 %t37
  %t39 = load <4 x i64>, ptr %t38, align 1
  %t40 = call <4 x i64> @llvm.x86.aesni.aesdec.256(<4 x i64> %t34, <4 x i64> %t39)
  %t41 = load ptr, ptr %v12, align 8
  %t42 = sext i32 0 to i64
  %t43 = mul i64 %t42, 32
  %t44 = getelementptr inbounds i8, ptr %t41, i64 %t43
  store <4 x i64> %t40, ptr %t44, align 1
  %t45 = load ptr, ptr %v12, align 8
  %t46 = sext i32 0 to i64
  %t47 = mul i64 %t46, 32
  %t48 = getelementptr inbounds i8, ptr %t45, i64 %t47
  %t49 = load <4 x i64>, ptr %t48, align 1
  %t50 = load ptr, ptr %v12, align 8
  %t51 = sext i32 1 to i64
  %t52 = mul i64 %t51, 32
  %t53 = getelementptr inbounds i8, ptr %t50, i64 %t52
  %t54 = load <4 x i64>, ptr %t53, align 1
  %t55 = call <4 x i64> @llvm.x86.aesni.aesdeclast.256(<4 x i64> %t49, <4 x i64> %t54)
  %t56 = load ptr, ptr %v12, align 8
  %t57 = sext i32 0 to i64
  %t58 = mul i64 %t57, 32
  %t59 = getelementptr inbounds i8, ptr %t56, i64 %t58
  store <4 x i64> %t55, ptr %t59, align 1
  ret void
}

declare <4 x i64> @llvm.x86.aesni.aesenc.256(<4 x i64>, <4 x i64>)

declare <4 x i64> @llvm.x86.aesni.aesenclast.256(<4 x i64>, <4 x i64>)

declare <4 x i64> @llvm.x86.aesni.aesdec.256(<4 x i64>, <4 x i64>)

declare <4 x i64> @llvm.x86.aesni.aesdeclast.256(<4 x i64>, <4 x i64>)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

