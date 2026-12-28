target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?bump@@YAHAEAH@Z"(ptr %a0) {
L0:
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %v28, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load i32, ptr %t0, align 4
  ret i32 %t3
}

define dso_local i32 @"?sum@@YAHAEBUA@@@Z"(ptr %a0) {
L0:
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %v30, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 3
  %t3 = load ptr, ptr %v30, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %v33 = alloca i32, align 4
  %v34 = alloca [8 x i8], align 4
  %v35 = alloca [12 x i8], align 4
  %v36 = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  %v38 = alloca [16 x i8], align 4
  %v39 = alloca ptr, align 8
  %v40 = alloca [12 x i8], align 4
  %v41 = alloca i32, align 4
  store i32 0, ptr %v33, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v34, i8 0, i64 8, i1 false)
  store i32 1, ptr %v34, align 4
  %t0 = getelementptr inbounds i8, ptr %v34, i64 4
  %t1 = load i32, ptr %v33, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %v33, align 4
  %t3 = load i32, ptr %v33, align 4
  store i32 %t3, ptr %t0, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v35, i8 0, i64 12, i1 false)
  %t4 = call i32 @"?bump@@YAHAEAH@Z"(ptr %v33)
  store i32 %t4, ptr %v35, align 4
  %t5 = getelementptr inbounds i8, ptr %v35, i64 4
  %t6 = call i32 @"?bump@@YAHAEAH@Z"(ptr %v33)
  store i32 %t6, ptr %t5, align 4
  %t7 = getelementptr inbounds i8, ptr %v35, i64 8
  store i32 42, ptr %t7, align 4
  %t8 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 8)
  call void @llvm.memset.p0.i64(ptr align 4 %t8, i8 0, i64 8, i1 false)
  store i32 1, ptr %t8, align 4
  %t9 = getelementptr inbounds i8, ptr %t8, i64 4
  %t10 = load i32, ptr %v33, align 4
  %t11 = add nsw i32 %t10, 1
  store i32 %t11, ptr %v33, align 4
  %t12 = load i32, ptr %v33, align 4
  store i32 %t12, ptr %t9, align 4
  store ptr %t8, ptr %v36, align 8
  %t13 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 12)
  call void @llvm.memset.p0.i64(ptr align 4 %t13, i8 0, i64 12, i1 false)
  store i32 1, ptr %t13, align 4
  %t14 = getelementptr inbounds i8, ptr %t13, i64 4
  %t15 = call i32 @"?bump@@YAHAEAH@Z"(ptr %v33)
  store i32 %t15, ptr %t14, align 4
  %t16 = getelementptr inbounds i8, ptr %t13, i64 8
  store i32 42, ptr %t16, align 4
  store ptr %t13, ptr %v37, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v38, i8 0, i64 16, i1 false)
  store i32 3, ptr %v38, align 4
  %t17 = getelementptr inbounds i8, ptr %v38, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t17, i8 0, i64 8, i1 false)
  store i32 4, ptr %t17, align 4
  %t18 = getelementptr inbounds i8, ptr %t17, i64 4
  store i32 5, ptr %t18, align 4
  %t19 = getelementptr inbounds i8, ptr %v38, i64 12
  store i32 7, ptr %t19, align 4
  %t20 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 16)
  call void @llvm.memset.p0.i64(ptr align 4 %t20, i8 0, i64 16, i1 false)
  store i32 3, ptr %t20, align 4
  %t21 = getelementptr inbounds i8, ptr %t20, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t21, i8 0, i64 8, i1 false)
  store i32 4, ptr %t21, align 4
  %t22 = getelementptr inbounds i8, ptr %t20, i64 12
  store i32 9, ptr %t22, align 4
  store ptr %t20, ptr %v39, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v40, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v40, i8 0, i64 8, i1 false)
  store i32 2, ptr %v40, align 4
  %t23 = getelementptr inbounds i8, ptr %v40, i64 4
  store i32 3, ptr %t23, align 4
  %t24 = getelementptr inbounds i8, ptr %v40, i64 8
  store i32 4, ptr %t24, align 4
  %t25 = load i32, ptr %v34, align 4
  %t26 = getelementptr inbounds i8, ptr %v34, i64 4
  %t27 = load i32, ptr %t26, align 4
  %t28 = mul nsw i32 %t27, 10
  %t29 = add nsw i32 %t25, %t28
  %t30 = load i32, ptr %v35, align 4
  %t31 = mul nsw i32 %t30, 100
  %t32 = add nsw i32 %t29, %t31
  %t33 = getelementptr inbounds i8, ptr %v35, i64 4
  %t34 = load i32, ptr %t33, align 4
  %t35 = mul nsw i32 %t34, 1000
  %t36 = add nsw i32 %t32, %t35
  %t37 = getelementptr inbounds i8, ptr %v35, i64 8
  %t38 = load i32, ptr %t37, align 4
  %t39 = add nsw i32 %t36, %t38
  %t40 = load ptr, ptr %v36, align 8
  %t41 = getelementptr inbounds i8, ptr %t40, i64 4
  %t42 = load i32, ptr %t41, align 4
  %t43 = mul nsw i32 %t42, 10000
  %t44 = add nsw i32 %t39, %t43
  %t45 = load ptr, ptr %v37, align 8
  %t46 = getelementptr inbounds i8, ptr %t45, i64 4
  %t47 = load i32, ptr %t46, align 4
  %t48 = add nsw i32 %t44, %t47
  %t49 = load ptr, ptr %v37, align 8
  %t50 = getelementptr inbounds i8, ptr %t49, i64 8
  %t51 = load i32, ptr %t50, align 4
  %t52 = add nsw i32 %t48, %t51
  %t53 = getelementptr inbounds i8, ptr %v38, i64 4
  %t54 = getelementptr inbounds i8, ptr %t53, i64 4
  %t55 = load i32, ptr %t54, align 4
  %t56 = mul nsw i32 %t55, 100000
  %t57 = add nsw i32 %t52, %t56
  %t58 = getelementptr inbounds i8, ptr %v38, i64 12
  %t59 = load i32, ptr %t58, align 4
  %t60 = add nsw i32 %t57, %t59
  %t61 = load ptr, ptr %v39, align 8
  %t62 = getelementptr inbounds i8, ptr %t61, i64 4
  %t63 = load i32, ptr %t62, align 4
  %t64 = add nsw i32 %t60, %t63
  %t65 = load ptr, ptr %v39, align 8
  %t66 = getelementptr inbounds i8, ptr %t65, i64 4
  %t67 = getelementptr inbounds i8, ptr %t66, i64 4
  %t68 = load i32, ptr %t67, align 4
  %t69 = add nsw i32 %t64, %t68
  %t70 = load ptr, ptr %v39, align 8
  %t71 = getelementptr inbounds i8, ptr %t70, i64 12
  %t72 = load i32, ptr %t71, align 4
  %t73 = mul nsw i32 %t72, 1000000
  %t74 = add nsw i32 %t69, %t73
  %t75 = load i32, ptr %v40, align 4
  %t76 = add nsw i32 %t74, %t75
  %t77 = getelementptr inbounds i8, ptr %v40, i64 4
  %t78 = load i32, ptr %t77, align 4
  %t79 = add nsw i32 %t76, %t78
  %t80 = getelementptr inbounds i8, ptr %v40, i64 8
  %t81 = load i32, ptr %t80, align 4
  %t82 = add nsw i32 %t79, %t81
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 5, ptr %m0, align 4
  %t83 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 6, ptr %t83, align 4
  %t84 = call i32 @"?sum@@YAHAEBUA@@@Z"(ptr %m0)
  %t85 = add nsw i32 %t82, %t84
  store i32 %t85, ptr %v41, align 4
  %t86 = load ptr, ptr %v36, align 8
  %t87 = icmp ne ptr %t86, null
  br i1 %t87, label %L1, label %L2
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %t86, i64 8)
  br label %L2
L2:
  %t88 = load ptr, ptr %v37, align 8
  %t89 = icmp ne ptr %t88, null
  br i1 %t89, label %L3, label %L4
L3:
  call void @"??3@YAXPEAX_K@Z"(ptr %t88, i64 12)
  br label %L4
L4:
  %t90 = load ptr, ptr %v39, align 8
  %t91 = icmp ne ptr %t90, null
  br i1 %t91, label %L5, label %L6
L5:
  call void @"??3@YAXPEAX_K@Z"(ptr %t90, i64 16)
  br label %L6
L6:
  %t92 = load i32, ptr %v41, align 4
  ret i32 %t92
}

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

