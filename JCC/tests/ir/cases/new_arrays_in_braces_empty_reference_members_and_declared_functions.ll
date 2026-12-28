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
  %t3 = sext i32 2 to i64
  call void @llvm.memset.p0.i64(ptr align 4 %v30, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v30, i8 0, i64 8, i1 false)
  store i32 1, ptr %v30, align 4
  %t4 = getelementptr inbounds i8, ptr %v30, i64 4
  store i32 2, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %v30, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t5, i8 0, i64 8, i1 false)
  store i32 3, ptr %t5, align 4
  %t6 = sext i32 0 to i64
  %t7 = mul i64 %t6, 8
  %t8 = getelementptr inbounds i8, ptr %v30, i64 %t7
  %t9 = sext i32 0 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %t8, i64 %t10
  %t12 = load i32, ptr %t11, align 4
  %t13 = mul nsw i32 %t12, 1000
  %t14 = sext i32 0 to i64
  %t15 = mul i64 %t14, 8
  %t16 = getelementptr inbounds i8, ptr %v30, i64 %t15
  %t17 = sext i32 1 to i64
  %t18 = mul i64 %t17, 4
  %t19 = getelementptr inbounds i8, ptr %t16, i64 %t18
  %t20 = load i32, ptr %t19, align 4
  %t21 = mul nsw i32 %t20, 100
  %t22 = add nsw i32 %t13, %t21
  %t23 = sext i32 1 to i64
  %t24 = mul i64 %t23, 8
  %t25 = getelementptr inbounds i8, ptr %v30, i64 %t24
  %t26 = sext i32 0 to i64
  %t27 = mul i64 %t26, 4
  %t28 = getelementptr inbounds i8, ptr %t25, i64 %t27
  %t29 = load i32, ptr %t28, align 4
  %t30 = mul nsw i32 %t29, 10
  %t31 = add nsw i32 %t22, %t30
  %t32 = sext i32 1 to i64
  %t33 = mul i64 %t32, 8
  %t34 = getelementptr inbounds i8, ptr %v30, i64 %t33
  %t35 = sext i32 1 to i64
  %t36 = mul i64 %t35, 4
  %t37 = getelementptr inbounds i8, ptr %t34, i64 %t36
  %t38 = load i32, ptr %t37, align 4
  %t39 = add nsw i32 %t31, %t38
  store i32 %t39, ptr %v31, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v32, i8 0, i64 16, i1 false)
  store i32 9, ptr %v32, align 4
  %t40 = getelementptr inbounds i8, ptr %v32, i64 4
  store i32 9, ptr %t40, align 4
  %t41 = getelementptr inbounds i8, ptr %v32, i64 8
  store i32 9, ptr %t41, align 4
  %t42 = getelementptr inbounds i8, ptr %v32, i64 12
  store i32 9, ptr %t42, align 4
  %t43 = sext i32 4 to i64
  call void @llvm.memset.p0.i64(ptr align 4 %v32, i8 0, i64 16, i1 false)
  store i32 5, ptr %v32, align 4
  %t44 = getelementptr inbounds i8, ptr %v32, i64 4
  store i32 6, ptr %t44, align 4
  %t45 = load i32, ptr %v31, align 4
  %t46 = mul nsw i32 %t45, 100
  %t47 = sext i32 0 to i64
  %t48 = mul i64 %t47, 4
  %t49 = getelementptr inbounds i8, ptr %v32, i64 %t48
  %t50 = load i32, ptr %t49, align 4
  %t51 = add nsw i32 %t46, %t50
  %t52 = sext i32 1 to i64
  %t53 = mul i64 %t52, 4
  %t54 = getelementptr inbounds i8, ptr %v32, i64 %t53
  %t55 = load i32, ptr %t54, align 4
  %t56 = add nsw i32 %t51, %t55
  %t57 = sext i32 2 to i64
  %t58 = mul i64 %t57, 4
  %t59 = getelementptr inbounds i8, ptr %v32, i64 %t58
  %t60 = load i32, ptr %t59, align 4
  %t61 = add nsw i32 %t56, %t60
  %t62 = sext i32 3 to i64
  %t63 = mul i64 %t62, 4
  %t64 = getelementptr inbounds i8, ptr %v32, i64 %t63
  %t65 = load i32, ptr %t64, align 4
  %t66 = add nsw i32 %t61, %t65
  store i32 %t66, ptr %v31, align 4
  %t67 = sext i32 2 to i64
  %t68 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 24)
  call void @llvm.memset.p0.i64(ptr align 4 %t68, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t68, i8 0, i64 12, i1 false)
  store i32 1, ptr %t68, align 4
  %t69 = getelementptr inbounds i8, ptr %t68, i64 12
  call void @llvm.memset.p0.i64(ptr align 4 %t69, i8 0, i64 12, i1 false)
  store i32 4, ptr %t69, align 4
  %t70 = getelementptr inbounds i8, ptr %t69, i64 4
  store i32 5, ptr %t70, align 4
  %t71 = getelementptr inbounds i8, ptr %t69, i64 8
  store i32 6, ptr %t71, align 4
  store ptr %t68, ptr %v33, align 8
  %t72 = load i32, ptr %v31, align 4
  %t73 = mul nsw i32 %t72, 100
  %t74 = load ptr, ptr %v33, align 8
  %t75 = sext i32 0 to i64
  %t76 = mul i64 %t75, 12
  %t77 = getelementptr inbounds i8, ptr %t74, i64 %t76
  %t78 = sext i32 0 to i64
  %t79 = mul i64 %t78, 4
  %t80 = getelementptr inbounds i8, ptr %t77, i64 %t79
  %t81 = load i32, ptr %t80, align 4
  %t82 = add nsw i32 %t73, %t81
  %t83 = load ptr, ptr %v33, align 8
  %t84 = sext i32 0 to i64
  %t85 = mul i64 %t84, 12
  %t86 = getelementptr inbounds i8, ptr %t83, i64 %t85
  %t87 = sext i32 2 to i64
  %t88 = mul i64 %t87, 4
  %t89 = getelementptr inbounds i8, ptr %t86, i64 %t88
  %t90 = load i32, ptr %t89, align 4
  %t91 = add nsw i32 %t82, %t90
  %t92 = load ptr, ptr %v33, align 8
  %t93 = sext i32 1 to i64
  %t94 = mul i64 %t93, 12
  %t95 = getelementptr inbounds i8, ptr %t92, i64 %t94
  %t96 = sext i32 0 to i64
  %t97 = mul i64 %t96, 4
  %t98 = getelementptr inbounds i8, ptr %t95, i64 %t97
  %t99 = load i32, ptr %t98, align 4
  %t100 = add nsw i32 %t91, %t99
  %t101 = load ptr, ptr %v33, align 8
  %t102 = sext i32 1 to i64
  %t103 = mul i64 %t102, 12
  %t104 = getelementptr inbounds i8, ptr %t101, i64 %t103
  %t105 = sext i32 2 to i64
  %t106 = mul i64 %t105, 4
  %t107 = getelementptr inbounds i8, ptr %t104, i64 %t106
  %t108 = load i32, ptr %t107, align 4
  %t109 = add nsw i32 %t100, %t108
  store i32 %t109, ptr %v31, align 4
  %t110 = load ptr, ptr %v33, align 8
  %t111 = icmp ne ptr %t110, null
  br i1 %t111, label %L1, label %L2
L1:
  call void @"??_V@YAXPEAX@Z"(ptr %t110)
  br label %L2
L2:
  %t112 = load i32, ptr %v31, align 4
  %t113 = mul nsw i32 %t112, 100
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store ptr %m1, ptr %m0, align 8
  %t114 = getelementptr inbounds i8, ptr %m0, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 4, i1 false)
  store ptr %m2, ptr %t114, align 8
  %t115 = call i32 @"?sum@@YAHAEBURefs@@@Z"(ptr %m0)
  %t116 = add nsw i32 %t113, %t115
  call void @llvm.memset.p0.i64(ptr align 8 %m3, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m4, i8 0, i64 4, i1 false)
  store ptr %m4, ptr %m3, align 8
  %t117 = getelementptr inbounds i8, ptr %m3, i64 8
  store i32 7, ptr %m5, align 4
  store ptr %m5, ptr %t117, align 8
  %t118 = call i32 @"?sum@@YAHAEBURefs@@@Z"(ptr %m3)
  %t119 = add nsw i32 %t116, %t118
  store i32 %t119, ptr %v31, align 4
  %t120 = load i32, ptr %v31, align 4
  %t121 = mul nsw i32 %t120, 10
  %t122 = call i32 @"?twice@@YAHH@Z"(i32 3)
  %t123 = add nsw i32 %t121, %t122
  ret i32 %t123
}

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)

declare dso_local void @"??_V@YAXPEAX@Z"(ptr)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

