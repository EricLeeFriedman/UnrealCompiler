target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [12 x i8], align 4
  %m1 = alloca [16 x i8], align 16
  %v43 = alloca [48 x i8], align 16
  %v44 = alloca i32, align 4
  %v45 = alloca [48 x i8], align 16
  %v46 = alloca [8 x i16], align 2
  %v47 = alloca i32, align 4
  %v48 = alloca i32, align 4
  %v49 = alloca i32, align 4
  %v50 = alloca [16 x i8], align 16
  call void @llvm.memset.p0.i64(ptr align 16 %v43, i8 0, i64 48, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v43, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 12, i1 false)
  %t1 = sitofp i32 1 to float
  store float %t1, ptr %m0, align 4
  %t2 = getelementptr inbounds i8, ptr %m0, i64 4
  %t3 = sitofp i32 2 to float
  store float %t3, ptr %t2, align 4
  %t4 = getelementptr inbounds i8, ptr %m0, i64 8
  %t5 = sitofp i32 3 to float
  store float %t5, ptr %t4, align 4
  %t6 = getelementptr inbounds i8, ptr %v43, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t6, ptr align 4 %m0, i64 12, i1 false)
  store i32 0, ptr %v44, align 4
  br label %L1
L1:
  %t7 = load i32, ptr %v44, align 4
  %t8 = icmp slt i32 %t7, 4
  br i1 %t8, label %L2, label %L4
L2:
  %t9 = load i32, ptr %v44, align 4
  %t10 = add nsw i32 %t9, 1
  %t11 = trunc i32 %t10 to i16
  %t12 = getelementptr inbounds i8, ptr %v43, i64 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 12
  %t14 = load i32, ptr %v44, align 4
  %t15 = sext i32 %t14 to i64
  %t16 = mul i64 %t15, 2
  %t17 = getelementptr inbounds i8, ptr %t13, i64 %t16
  store i16 %t11, ptr %t17, align 2
  %t18 = load i32, ptr %v44, align 4
  %t19 = mul nsw i32 10, %t18
  %t20 = trunc i32 %t19 to i16
  %t21 = getelementptr inbounds i8, ptr %v43, i64 8
  %t22 = getelementptr inbounds i8, ptr %t21, i64 20
  %t23 = load i32, ptr %v44, align 4
  %t24 = sext i32 %t23 to i64
  %t25 = mul i64 %t24, 2
  %t26 = getelementptr inbounds i8, ptr %t22, i64 %t25
  store i16 %t20, ptr %t26, align 2
  br label %L3
L3:
  %t27 = load i32, ptr %v44, align 4
  %t28 = add nsw i32 %t27, 1
  store i32 %t28, ptr %v44, align 4
  br label %L1
L4:
  call void @llvm.memset.p0.i64(ptr align 16 %v45, i8 0, i64 48, i1 false)
  %t29 = getelementptr inbounds i8, ptr %v43, i64 8
  call void @"?build@@YAXAEAUD@@AEBUCT@@@Z"(ptr %v45, ptr %t29)
  %t30 = sext i32 1 to i64
  %t31 = mul i64 %t30, 16
  %t32 = getelementptr inbounds i8, ptr %v45, i64 %t31
  %t33 = sext i32 16 to i64
  call void @llvm.memcpy.p0.p0.i64(ptr %v46, ptr %t32, i64 %t33, i1 false)
  store i32 0, ptr %v47, align 4
  store i32 0, ptr %v48, align 4
  br label %L5
L5:
  %t34 = load i32, ptr %v48, align 4
  %t35 = icmp slt i32 %t34, 8
  br i1 %t35, label %L6, label %L8
L6:
  %t36 = load i32, ptr %v47, align 4
  %t37 = mul nsw i32 %t36, 3
  %t38 = load i32, ptr %v48, align 4
  %t39 = sext i32 %t38 to i64
  %t40 = mul i64 %t39, 2
  %t41 = getelementptr inbounds i8, ptr %v46, i64 %t40
  %t42 = load i16, ptr %t41, align 2
  %t43 = zext i16 %t42 to i32
  %t44 = add nsw i32 %t37, %t43
  store i32 %t44, ptr %v47, align 4
  br label %L7
L7:
  %t45 = load i32, ptr %v48, align 4
  %t46 = add nsw i32 %t45, 1
  store i32 %t46, ptr %v48, align 4
  br label %L5
L8:
  %t47 = sext i32 2 to i64
  %t48 = mul i64 %t47, 16
  %t49 = getelementptr inbounds i8, ptr %v45, i64 %t48
  %t50 = sext i32 16 to i64
  call void @llvm.memcpy.p0.p0.i64(ptr %v46, ptr %t49, i64 %t50, i1 false)
  store i32 0, ptr %v49, align 4
  br label %L9
L9:
  %t51 = load i32, ptr %v49, align 4
  %t52 = icmp slt i32 %t51, 8
  br i1 %t52, label %L10, label %L12
L10:
  %t53 = load i32, ptr %v47, align 4
  %t54 = mul nsw i32 %t53, 3
  %t55 = load i32, ptr %v49, align 4
  %t56 = sext i32 %t55 to i64
  %t57 = mul i64 %t56, 2
  %t58 = getelementptr inbounds i8, ptr %v46, i64 %t57
  %t59 = load i16, ptr %t58, align 2
  %t60 = zext i16 %t59 to i32
  %t61 = add nsw i32 %t54, %t60
  store i32 %t61, ptr %v47, align 4
  br label %L11
L11:
  %t62 = load i32, ptr %v49, align 4
  %t63 = add nsw i32 %t62, 1
  store i32 %t63, ptr %v49, align 4
  br label %L9
L12:
  call void @llvm.memset.p0.i64(ptr align 16 %v50, i8 0, i64 16, i1 false)
  %t64 = sitofp i32 5 to float
  store float %t64, ptr %v50, align 4
  %t65 = getelementptr inbounds i8, ptr %v50, i64 4
  %t66 = sitofp i32 6 to float
  store float %t66, ptr %t65, align 4
  %t67 = getelementptr inbounds i8, ptr %v50, i64 8
  %t68 = sitofp i32 7 to float
  store float %t68, ptr %t67, align 4
  %t69 = getelementptr inbounds i8, ptr %v50, i64 12
  %t70 = sitofp i32 8 to float
  store float %t70, ptr %t69, align 4
  %t71 = getelementptr inbounds i8, ptr %v43, i64 8
  call void @"?put@@YAXAEAUCT@@AEBUV4@@@Z"(ptr %t71, ptr %v50)
  %t72 = load i32, ptr %v47, align 4
  %t73 = getelementptr inbounds i8, ptr %v43, i64 8
  %t74 = getelementptr inbounds i8, ptr %t73, i64 12
  %t75 = sext i32 0 to i64
  %t76 = mul i64 %t75, 2
  %t77 = getelementptr inbounds i8, ptr %t74, i64 %t76
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %m1, ptr align 2 %t77, i64 16, i1 false)
  %t78 = call i32 @"?take@@YAHUV4@@@Z"(ptr %m1)
  %t79 = add nsw i32 %t72, %t78
  %t80 = getelementptr inbounds i8, ptr %v43, i64 8
  %t81 = getelementptr inbounds i8, ptr %t80, i64 8
  %t82 = load float, ptr %t81, align 4
  %t83 = fptosi float %t82 to i32
  %t84 = add nsw i32 %t79, %t83
  ret i32 %t84
}

define internal void @"?build@@YAXAEAUD@@AEBUCT@@@Z"(ptr %a0, ptr %a1) {
L0:
  %v34 = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  store ptr %a1, ptr %v35, align 8
  %t0 = load ptr, ptr %v35, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 12
  %t2 = sext i32 0 to i64
  %t3 = mul i64 %t2, 2
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  %t5 = load ptr, ptr %v34, align 8
  %t6 = sext i32 1 to i64
  %t7 = mul i64 %t6, 16
  %t8 = getelementptr inbounds i8, ptr %t5, i64 %t7
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %t8, ptr align 2 %t4, i64 16, i1 false)
  %t9 = load ptr, ptr %v35, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 12
  %t11 = load ptr, ptr %v34, align 8
  %t12 = sext i32 2 to i64
  %t13 = mul i64 %t12, 16
  %t14 = getelementptr inbounds i8, ptr %t11, i64 %t13
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %t14, ptr align 2 %t10, i64 16, i1 false)
  ret void
}

define internal void @"?put@@YAXAEAUCT@@AEBUV4@@@Z"(ptr %a0, ptr %a1) {
L0:
  %v39 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  store ptr %a1, ptr %v40, align 8
  %t0 = load ptr, ptr %v40, align 8
  %t1 = load ptr, ptr %v39, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 12
  %t3 = sext i32 0 to i64
  %t4 = mul i64 %t3, 2
  %t5 = getelementptr inbounds i8, ptr %t2, i64 %t4
  call void @llvm.memcpy.p0.p0.i64(ptr align 2 %t5, ptr align 16 %t0, i64 16, i1 false)
  ret void
}

define internal i32 @"?take@@YAHUV4@@@Z"(ptr %a0) {
L0:
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  %t1 = load float, ptr %t0, align 4
  %t2 = load ptr, ptr %v37, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 12
  %t4 = load float, ptr %t3, align 4
  %t5 = fadd float %t1, %t4
  %t6 = fptosi float %t5 to i32
  ret i32 %t6
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

