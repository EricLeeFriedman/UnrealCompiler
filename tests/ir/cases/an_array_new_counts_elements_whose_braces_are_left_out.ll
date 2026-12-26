target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?room@@3PADA" = internal global [4096 x i8] zeroinitializer, align 64

@"?same@@3HC" = internal global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v24 = alloca i32, align 4
  %v25 = alloca ptr, align 8
  %v26 = alloca i32, align 4
  %v27 = alloca ptr, align 8
  %t0 = load atomic volatile i32, ptr @"?same@@3HC" acquire, align 4
  store i32 %t0, ptr %v24, align 4
  %t1 = load i32, ptr %v24, align 4
  %t2 = add nsw i32 %t1, 4
  %t3 = sext i32 %t2 to i64
  %t4 = mul i64 %t3, 28
  call void @llvm.memset.p0.i64(ptr align 4 @"?room@@3PADA", i8 0, i64 28, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 @"?room@@3PADA", i8 0, i64 28, i1 false)
  %t5 = icmp ne i32 1, 0
  %t6 = zext i1 %t5 to i8
  store i8 %t6, ptr @"?room@@3PADA", align 1
  %t7 = getelementptr inbounds i8, ptr @"?room@@3PADA", i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t7, i8 0, i64 8, i1 false)
  store i32 1, ptr %t7, align 4
  %t8 = getelementptr inbounds i8, ptr %t7, i64 4
  store i32 5, ptr %t8, align 4
  %t9 = getelementptr inbounds i8, ptr @"?room@@3PADA", i64 12
  call void @llvm.memset.p0.i64(ptr align 1 %t9, i8 0, i64 4, i1 false)
  %t10 = getelementptr inbounds i8, ptr @"?room@@3PADA", i64 16
  call void @llvm.memset.p0.i64(ptr align 4 %t10, i8 0, i64 12, i1 false)
  %t11 = sitofp i32 5 to float
  store float %t11, ptr %t10, align 4
  %t12 = sub i64 %t4, 28
  %t13 = getelementptr inbounds i8, ptr @"?room@@3PADA", i64 28
  call void @llvm.memset.p0.i64(ptr align 1 %t13, i8 0, i64 %t12, i1 false)
  store ptr @"?room@@3PADA", ptr %v25, align 8
  %t14 = load ptr, ptr %v25, align 8
  %t15 = sext i32 0 to i64
  %t16 = mul i64 %t15, 28
  %t17 = getelementptr inbounds i8, ptr %t14, i64 %t16
  %t18 = getelementptr inbounds i8, ptr %t17, i64 4
  %t19 = sext i32 1 to i64
  %t20 = mul i64 %t19, 4
  %t21 = getelementptr inbounds i8, ptr %t18, i64 %t20
  %t22 = load i32, ptr %t21, align 4
  %t23 = mul nsw i32 %t22, 1000
  %t24 = load ptr, ptr %v25, align 8
  %t25 = sext i32 0 to i64
  %t26 = mul i64 %t25, 28
  %t27 = getelementptr inbounds i8, ptr %t24, i64 %t26
  %t28 = getelementptr inbounds i8, ptr %t27, i64 16
  %t29 = sext i32 0 to i64
  %t30 = mul i64 %t29, 4
  %t31 = getelementptr inbounds i8, ptr %t28, i64 %t30
  %t32 = load float, ptr %t31, align 4
  %t33 = fptosi float %t32 to i32
  %t34 = mul nsw i32 %t33, 100
  %t35 = add nsw i32 %t23, %t34
  %t36 = load ptr, ptr %v25, align 8
  %t37 = sext i32 1 to i64
  %t38 = mul i64 %t37, 28
  %t39 = getelementptr inbounds i8, ptr %t36, i64 %t38
  %t40 = getelementptr inbounds i8, ptr %t39, i64 4
  %t41 = sext i32 0 to i64
  %t42 = mul i64 %t41, 4
  %t43 = getelementptr inbounds i8, ptr %t40, i64 %t42
  %t44 = load i32, ptr %t43, align 4
  %t45 = add nsw i32 %t35, %t44
  store i32 %t45, ptr %v26, align 4
  %t46 = load i32, ptr %v24, align 4
  %t47 = add nsw i32 %t46, 4
  %t48 = sext i32 %t47 to i64
  %t49 = mul i64 %t48, 28
  call void @llvm.memset.p0.i64(ptr align 4 @"?room@@3PADA", i8 0, i64 84, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 @"?room@@3PADA", i8 0, i64 28, i1 false)
  %t50 = zext i1 true to i8
  store i8 %t50, ptr @"?room@@3PADA", align 1
  %t51 = getelementptr inbounds i8, ptr @"?room@@3PADA", i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t51, i8 0, i64 8, i1 false)
  store i32 2, ptr %t51, align 4
  %t52 = getelementptr inbounds i8, ptr %t51, i64 4
  store i32 3, ptr %t52, align 4
  %t53 = getelementptr inbounds i8, ptr @"?room@@3PADA", i64 12
  call void @llvm.memset.p0.i64(ptr align 1 %t53, i8 0, i64 4, i1 false)
  %t54 = getelementptr inbounds i8, ptr @"?room@@3PADA", i64 16
  call void @llvm.memset.p0.i64(ptr align 4 %t54, i8 0, i64 12, i1 false)
  %t55 = getelementptr inbounds i8, ptr @"?room@@3PADA", i64 28
  call void @llvm.memset.p0.i64(ptr align 4 %t55, i8 0, i64 28, i1 false)
  %t56 = zext i1 false to i8
  store i8 %t56, ptr %t55, align 1
  %t57 = getelementptr inbounds i8, ptr %t55, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t57, i8 0, i64 8, i1 false)
  store i32 4, ptr %t57, align 4
  %t58 = getelementptr inbounds i8, ptr %t55, i64 12
  call void @llvm.memset.p0.i64(ptr align 1 %t58, i8 0, i64 4, i1 false)
  %t59 = getelementptr inbounds i8, ptr %t55, i64 16
  call void @llvm.memset.p0.i64(ptr align 4 %t59, i8 0, i64 12, i1 false)
  %t60 = getelementptr inbounds i8, ptr @"?room@@3PADA", i64 56
  call void @llvm.memset.p0.i64(ptr align 4 %t60, i8 0, i64 28, i1 false)
  %t61 = zext i1 true to i8
  store i8 %t61, ptr %t60, align 1
  %t62 = sub i64 %t49, 84
  %t63 = getelementptr inbounds i8, ptr @"?room@@3PADA", i64 84
  call void @llvm.memset.p0.i64(ptr align 1 %t63, i8 0, i64 %t62, i1 false)
  store ptr @"?room@@3PADA", ptr %v27, align 8
  %t64 = load i32, ptr %v26, align 4
  %t65 = mul nsw i32 %t64, 31
  %t66 = load ptr, ptr %v27, align 8
  %t67 = sext i32 0 to i64
  %t68 = mul i64 %t67, 28
  %t69 = getelementptr inbounds i8, ptr %t66, i64 %t68
  %t70 = getelementptr inbounds i8, ptr %t69, i64 4
  %t71 = sext i32 0 to i64
  %t72 = mul i64 %t71, 4
  %t73 = getelementptr inbounds i8, ptr %t70, i64 %t72
  %t74 = load i32, ptr %t73, align 4
  %t75 = mul nsw i32 %t74, 100
  %t76 = add nsw i32 %t65, %t75
  %t77 = load ptr, ptr %v27, align 8
  %t78 = sext i32 1 to i64
  %t79 = mul i64 %t78, 28
  %t80 = getelementptr inbounds i8, ptr %t77, i64 %t79
  %t81 = getelementptr inbounds i8, ptr %t80, i64 4
  %t82 = sext i32 0 to i64
  %t83 = mul i64 %t82, 4
  %t84 = getelementptr inbounds i8, ptr %t81, i64 %t83
  %t85 = load i32, ptr %t84, align 4
  %t86 = mul nsw i32 %t85, 10
  %t87 = add nsw i32 %t76, %t86
  %t88 = load ptr, ptr %v27, align 8
  %t89 = sext i32 2 to i64
  %t90 = mul i64 %t89, 28
  %t91 = getelementptr inbounds i8, ptr %t88, i64 %t90
  %t92 = load i8, ptr %t91, align 1
  %t93 = trunc i8 %t92 to i1
  %t94 = zext i1 %t93 to i32
  %t95 = add nsw i32 %t87, %t94
  store i32 %t95, ptr %v26, align 4
  %t96 = load i32, ptr %v26, align 4
  ret i32 %t96
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

