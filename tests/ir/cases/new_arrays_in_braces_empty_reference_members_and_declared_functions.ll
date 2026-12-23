target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"??_U@YAPEAX_KPEAX@Z"(i64 %a0, ptr %a1) {
L0:
  %v12 = alloca i64, align 8
  %v13 = alloca ptr, align 8
  store i64 %a0, ptr %v12, align 8
  store ptr %a1, ptr %v13, align 8
  %t0 = load ptr, ptr %v13, align 8
  ret ptr %t0
}

define dso_local i32 @"?sum@@YAHAEBURefs@@@Z"(ptr %a0) {
L0:
  %v19 = alloca ptr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %v19, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = load ptr, ptr %v19, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = load ptr, ptr %t5, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t3, %t7
  ret i32 %t8
}

define dso_local i32 @"?twice@@YAHH@Z"(i32 %a0) {
L0:
  %v23 = alloca i32, align 4
  store i32 %a0, ptr %v23, align 4
  %t0 = load i32, ptr %v23, align 4
  %t1 = mul nsw i32 2, %t0
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %v30 = alloca [2 x [2 x i32]], align 4
  %v31 = alloca i32, align 4
  %v32 = alloca [4 x i32], align 4
  %v33 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v30, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v30, i8 0, i64 8, i1 false)
  store i32 9, ptr %v30, align 4
  %t0 = getelementptr inbounds i8, ptr %v30, i64 4
  store i32 9, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v30, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  store i32 9, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 9, ptr %t2, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v30, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v30, i8 0, i64 8, i1 false)
  store i32 1, ptr %v30, align 4
  %t3 = getelementptr inbounds i8, ptr %v30, i64 4
  store i32 2, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %v30, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t4, i8 0, i64 8, i1 false)
  store i32 3, ptr %t4, align 4
  %t5 = sext i32 0 to i64
  %t6 = mul i64 %t5, 8
  %t7 = getelementptr inbounds i8, ptr %v30, i64 %t6
  %t8 = sext i32 0 to i64
  %t9 = mul i64 %t8, 4
  %t10 = getelementptr inbounds i8, ptr %t7, i64 %t9
  %t11 = load i32, ptr %t10, align 4
  %t12 = mul nsw i32 %t11, 1000
  %t13 = sext i32 0 to i64
  %t14 = mul i64 %t13, 8
  %t15 = getelementptr inbounds i8, ptr %v30, i64 %t14
  %t16 = sext i32 1 to i64
  %t17 = mul i64 %t16, 4
  %t18 = getelementptr inbounds i8, ptr %t15, i64 %t17
  %t19 = load i32, ptr %t18, align 4
  %t20 = mul nsw i32 %t19, 100
  %t21 = add nsw i32 %t12, %t20
  %t22 = sext i32 1 to i64
  %t23 = mul i64 %t22, 8
  %t24 = getelementptr inbounds i8, ptr %v30, i64 %t23
  %t25 = sext i32 0 to i64
  %t26 = mul i64 %t25, 4
  %t27 = getelementptr inbounds i8, ptr %t24, i64 %t26
  %t28 = load i32, ptr %t27, align 4
  %t29 = mul nsw i32 %t28, 10
  %t30 = add nsw i32 %t21, %t29
  %t31 = sext i32 1 to i64
  %t32 = mul i64 %t31, 8
  %t33 = getelementptr inbounds i8, ptr %v30, i64 %t32
  %t34 = sext i32 1 to i64
  %t35 = mul i64 %t34, 4
  %t36 = getelementptr inbounds i8, ptr %t33, i64 %t35
  %t37 = load i32, ptr %t36, align 4
  %t38 = add nsw i32 %t30, %t37
  store i32 %t38, ptr %v31, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v32, i8 0, i64 16, i1 false)
  store i32 9, ptr %v32, align 4
  %t39 = getelementptr inbounds i8, ptr %v32, i64 4
  store i32 9, ptr %t39, align 4
  %t40 = getelementptr inbounds i8, ptr %v32, i64 8
  store i32 9, ptr %t40, align 4
  %t41 = getelementptr inbounds i8, ptr %v32, i64 12
  store i32 9, ptr %t41, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v32, i8 0, i64 16, i1 false)
  store i32 5, ptr %v32, align 4
  %t42 = getelementptr inbounds i8, ptr %v32, i64 4
  store i32 6, ptr %t42, align 4
  %t43 = load i32, ptr %v31, align 4
  %t44 = mul nsw i32 %t43, 100
  %t45 = sext i32 0 to i64
  %t46 = mul i64 %t45, 4
  %t47 = getelementptr inbounds i8, ptr %v32, i64 %t46
  %t48 = load i32, ptr %t47, align 4
  %t49 = add nsw i32 %t44, %t48
  %t50 = sext i32 1 to i64
  %t51 = mul i64 %t50, 4
  %t52 = getelementptr inbounds i8, ptr %v32, i64 %t51
  %t53 = load i32, ptr %t52, align 4
  %t54 = add nsw i32 %t49, %t53
  %t55 = sext i32 2 to i64
  %t56 = mul i64 %t55, 4
  %t57 = getelementptr inbounds i8, ptr %v32, i64 %t56
  %t58 = load i32, ptr %t57, align 4
  %t59 = add nsw i32 %t54, %t58
  %t60 = sext i32 3 to i64
  %t61 = mul i64 %t60, 4
  %t62 = getelementptr inbounds i8, ptr %v32, i64 %t61
  %t63 = load i32, ptr %t62, align 4
  %t64 = add nsw i32 %t59, %t63
  store i32 %t64, ptr %v31, align 4
  %t65 = sext i32 2 to i64
  %t66 = mul i64 %t65, 12
  %t67 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t66)
  call void @llvm.memset.p0.i64(ptr align 4 %t67, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t67, i8 0, i64 12, i1 false)
  store i32 1, ptr %t67, align 4
  %t68 = getelementptr inbounds i8, ptr %t67, i64 12
  call void @llvm.memset.p0.i64(ptr align 4 %t68, i8 0, i64 12, i1 false)
  store i32 4, ptr %t68, align 4
  %t69 = getelementptr inbounds i8, ptr %t68, i64 4
  store i32 5, ptr %t69, align 4
  %t70 = getelementptr inbounds i8, ptr %t68, i64 8
  store i32 6, ptr %t70, align 4
  store ptr %t67, ptr %v33, align 8
  %t71 = load i32, ptr %v31, align 4
  %t72 = mul nsw i32 %t71, 100
  %t73 = load ptr, ptr %v33, align 8
  %t74 = sext i32 0 to i64
  %t75 = mul i64 %t74, 12
  %t76 = getelementptr inbounds i8, ptr %t73, i64 %t75
  %t77 = sext i32 0 to i64
  %t78 = mul i64 %t77, 4
  %t79 = getelementptr inbounds i8, ptr %t76, i64 %t78
  %t80 = load i32, ptr %t79, align 4
  %t81 = add nsw i32 %t72, %t80
  %t82 = load ptr, ptr %v33, align 8
  %t83 = sext i32 0 to i64
  %t84 = mul i64 %t83, 12
  %t85 = getelementptr inbounds i8, ptr %t82, i64 %t84
  %t86 = sext i32 2 to i64
  %t87 = mul i64 %t86, 4
  %t88 = getelementptr inbounds i8, ptr %t85, i64 %t87
  %t89 = load i32, ptr %t88, align 4
  %t90 = add nsw i32 %t81, %t89
  %t91 = load ptr, ptr %v33, align 8
  %t92 = sext i32 1 to i64
  %t93 = mul i64 %t92, 12
  %t94 = getelementptr inbounds i8, ptr %t91, i64 %t93
  %t95 = sext i32 0 to i64
  %t96 = mul i64 %t95, 4
  %t97 = getelementptr inbounds i8, ptr %t94, i64 %t96
  %t98 = load i32, ptr %t97, align 4
  %t99 = add nsw i32 %t90, %t98
  %t100 = load ptr, ptr %v33, align 8
  %t101 = sext i32 1 to i64
  %t102 = mul i64 %t101, 12
  %t103 = getelementptr inbounds i8, ptr %t100, i64 %t102
  %t104 = sext i32 2 to i64
  %t105 = mul i64 %t104, 4
  %t106 = getelementptr inbounds i8, ptr %t103, i64 %t105
  %t107 = load i32, ptr %t106, align 4
  %t108 = add nsw i32 %t99, %t107
  store i32 %t108, ptr %v31, align 4
  %t109 = load ptr, ptr %v33, align 8
  %t110 = icmp ne ptr %t109, null
  br i1 %t110, label %L1, label %L2
L1:
  call void @"??_V@YAXPEAX@Z"(ptr %t109)
  br label %L2
L2:
  %t111 = load i32, ptr %v31, align 4
  %t112 = mul nsw i32 %t111, 100
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store ptr %m1, ptr %m0, align 8
  %t113 = getelementptr inbounds i8, ptr %m0, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 4, i1 false)
  store ptr %m2, ptr %t113, align 8
  %t114 = call i32 @"?sum@@YAHAEBURefs@@@Z"(ptr %m0)
  %t115 = add nsw i32 %t112, %t114
  call void @llvm.memset.p0.i64(ptr align 8 %m3, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m4, i8 0, i64 4, i1 false)
  store ptr %m4, ptr %m3, align 8
  %t116 = getelementptr inbounds i8, ptr %m3, i64 8
  store i32 7, ptr %m5, align 4
  store ptr %m5, ptr %t116, align 8
  %t117 = call i32 @"?sum@@YAHAEBURefs@@@Z"(ptr %m3)
  %t118 = add nsw i32 %t115, %t117
  store i32 %t118, ptr %v31, align 4
  %t119 = load i32, ptr %v31, align 4
  %t120 = mul nsw i32 %t119, 10
  %t121 = call i32 @"?twice@@YAHH@Z"(i32 3)
  %t122 = add nsw i32 %t120, %t121
  ret i32 %t122
}

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)

declare dso_local void @"??_V@YAXPEAX@Z"(ptr)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

