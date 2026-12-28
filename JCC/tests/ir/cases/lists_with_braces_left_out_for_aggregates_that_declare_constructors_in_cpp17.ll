target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?kept@@3UC@@B" = internal constant [12 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00", align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v49 = alloca [12 x i8], align 4
  %v50 = alloca [12 x i8], align 4
  %v51 = alloca [12 x i8], align 4
  %v52 = alloca [16 x i8], align 4
  %v53 = alloca [4 x i8], align 4
  %v54 = alloca [2 x [8 x i8]], align 4
  %v55 = alloca ptr, align 8
  %v56 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v49, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v49, i8 0, i64 8, i1 false)
  store i32 1, ptr %v49, align 4
  %t0 = getelementptr inbounds i8, ptr %v49, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v49, i64 8
  store i32 3, ptr %t1, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v50, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v50, i8 0, i64 8, i1 false)
  store i32 4, ptr %v50, align 4
  %t2 = getelementptr inbounds i8, ptr %v50, i64 8
  store i32 5, ptr %t2, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v51, i8 0, i64 12, i1 false)
  call void @"??BX@@QEBA?AUA@@XZ"(ptr %m0, ptr sret([8 x i8]) align 4 %v51)
  %t3 = getelementptr inbounds i8, ptr %v51, i64 8
  store i32 9, ptr %t3, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v52, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v52, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v52, i8 0, i64 8, i1 false)
  store i32 1, ptr %v52, align 4
  %t4 = getelementptr inbounds i8, ptr %v52, i64 4
  store i32 2, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %v52, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t5, i8 0, i64 8, i1 false)
  store i32 3, ptr %t5, align 4
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  store i32 4, ptr %t6, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v53, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v54, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v54, i8 0, i64 8, i1 false)
  store i32 5, ptr %v54, align 4
  %t7 = getelementptr inbounds i8, ptr %v54, i64 4
  store i32 6, ptr %t7, align 4
  %t8 = getelementptr inbounds i8, ptr %v54, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t8, i8 0, i64 8, i1 false)
  store i32 7, ptr %t8, align 4
  %t9 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 12)
  call void @llvm.memset.p0.i64(ptr align 4 %t9, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t9, i8 0, i64 4, i1 false)
  %t10 = getelementptr inbounds i8, ptr %t9, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t10, i8 0, i64 8, i1 false)
  store i32 3, ptr %t10, align 4
  store ptr %t9, ptr %v55, align 8
  %t11 = load i32, ptr %v49, align 4
  %t12 = getelementptr inbounds i8, ptr %v49, i64 4
  %t13 = load i32, ptr %t12, align 4
  %t14 = mul nsw i32 %t13, 2
  %t15 = add nsw i32 %t11, %t14
  %t16 = getelementptr inbounds i8, ptr %v49, i64 8
  %t17 = load i32, ptr %t16, align 4
  %t18 = mul nsw i32 %t17, 3
  %t19 = add nsw i32 %t15, %t18
  %t20 = load i32, ptr %v50, align 4
  %t21 = mul nsw i32 %t20, 5
  %t22 = add nsw i32 %t19, %t21
  %t23 = getelementptr inbounds i8, ptr %v50, i64 4
  %t24 = load i32, ptr %t23, align 4
  %t25 = add nsw i32 %t22, %t24
  %t26 = getelementptr inbounds i8, ptr %v50, i64 8
  %t27 = load i32, ptr %t26, align 4
  %t28 = mul nsw i32 %t27, 7
  %t29 = add nsw i32 %t25, %t28
  %t30 = getelementptr inbounds i8, ptr %v51, i64 4
  %t31 = load i32, ptr %t30, align 4
  %t32 = mul nsw i32 %t31, 11
  %t33 = add nsw i32 %t29, %t32
  %t34 = getelementptr inbounds i8, ptr %v51, i64 8
  %t35 = load i32, ptr %t34, align 4
  %t36 = mul nsw i32 %t35, 13
  %t37 = add nsw i32 %t33, %t36
  %t38 = sext i32 1 to i64
  %t39 = mul i64 %t38, 8
  %t40 = getelementptr inbounds i8, ptr %v52, i64 %t39
  %t41 = load i32, ptr %t40, align 4
  %t42 = mul nsw i32 %t41, 17
  %t43 = add nsw i32 %t37, %t42
  %t44 = sext i32 0 to i64
  %t45 = mul i64 %t44, 8
  %t46 = getelementptr inbounds i8, ptr %v52, i64 %t45
  %t47 = getelementptr inbounds i8, ptr %t46, i64 4
  %t48 = load i32, ptr %t47, align 4
  %t49 = mul nsw i32 %t48, 19
  %t50 = add nsw i32 %t43, %t49
  %t51 = load i32, ptr %v53, align 4
  %t52 = add nsw i32 %t50, %t51
  %t53 = sext i32 0 to i64
  %t54 = mul i64 %t53, 8
  %t55 = getelementptr inbounds i8, ptr %v54, i64 %t54
  %t56 = getelementptr inbounds i8, ptr %t55, i64 4
  %t57 = load i32, ptr %t56, align 4
  %t58 = mul nsw i32 %t57, 23
  %t59 = add nsw i32 %t52, %t58
  %t60 = sext i32 1 to i64
  %t61 = mul i64 %t60, 8
  %t62 = getelementptr inbounds i8, ptr %v54, i64 %t61
  %t63 = load i32, ptr %t62, align 4
  %t64 = mul nsw i32 %t63, 29
  %t65 = add nsw i32 %t59, %t64
  %t66 = sext i32 1 to i64
  %t67 = mul i64 %t66, 8
  %t68 = getelementptr inbounds i8, ptr %v54, i64 %t67
  %t69 = getelementptr inbounds i8, ptr %t68, i64 4
  %t70 = load i32, ptr %t69, align 4
  %t71 = add nsw i32 %t65, %t70
  %t72 = load ptr, ptr %v55, align 8
  %t73 = load i32, ptr %t72, align 4
  %t74 = add nsw i32 %t71, %t73
  %t75 = load ptr, ptr %v55, align 8
  %t76 = getelementptr inbounds i8, ptr %t75, i64 4
  %t77 = load i32, ptr %t76, align 4
  %t78 = mul nsw i32 %t77, 31
  %t79 = add nsw i32 %t74, %t78
  %t80 = load ptr, ptr %v55, align 8
  %t81 = getelementptr inbounds i8, ptr %t80, i64 4
  %t82 = getelementptr inbounds i8, ptr %t81, i64 4
  %t83 = load i32, ptr %t82, align 4
  %t84 = add nsw i32 %t79, %t83
  store i32 %t84, ptr %v56, align 4
  %t85 = load ptr, ptr %v55, align 8
  %t86 = icmp ne ptr %t85, null
  br i1 %t86, label %L1, label %L2
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %t85, i64 12)
  br label %L2
L2:
  %t87 = load i32, ptr %v56, align 4
  ret i32 %t87
}

define linkonce_odr dso_local void @"??BX@@QEBA?AUA@@XZ"(ptr %this, ptr sret([8 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 8, i1 false)
  store i32 7, ptr %ret, align 4
  %t0 = getelementptr inbounds i8, ptr %ret, i64 4
  store i32 8, ptr %t0, align 4
  ret void
}

$"??BX@@QEBA?AUA@@XZ" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

