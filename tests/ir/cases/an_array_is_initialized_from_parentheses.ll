target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v26 = alloca [3 x i32], align 4
  %v27 = alloca [3 x i32], align 4
  %v28 = alloca [4 x i8], align 1
  %v29 = alloca [2 x [8 x i8]], align 4
  %v30 = alloca ptr, align 8
  %v31 = alloca [2 x [4 x i8]], align 4
  %v32 = alloca double, align 8
  %v33 = alloca [2 x i32], align 4
  %v34 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v26, i8 0, i64 12, i1 false)
  store i32 1, ptr %v26, align 4
  %t0 = getelementptr inbounds i8, ptr %v26, i64 4
  store i32 2, ptr %t0, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v27, i8 0, i64 12, i1 false)
  store i32 4, ptr %v27, align 4
  %t1 = getelementptr inbounds i8, ptr %v27, i64 4
  store i32 5, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v27, i64 8
  store i32 6, ptr %t2, align 4
  call void @llvm.memset.p0.i64(ptr align 1 %v28, i8 0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v28, ptr align 1 @.str.0, i64 3, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v29, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v29, i8 0, i64 8, i1 false)
  store i32 1, ptr %v29, align 4
  %t3 = getelementptr inbounds i8, ptr %v29, i64 4
  store i32 2, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %v29, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t4, i8 0, i64 8, i1 false)
  store i32 3, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  store i32 4, ptr %t5, align 4
  %t6 = sext i32 3 to i64
  %t7 = mul i64 %t6, 4
  %t8 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t7)
  call void @llvm.memset.p0.i64(ptr align 1 %t8, i8 0, i64 %t7, i1 false)
  store i32 7, ptr %t8, align 4
  %t9 = getelementptr inbounds i8, ptr %t8, i64 4
  store i32 8, ptr %t9, align 4
  store ptr %t8, ptr %v30, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v31, i8 0, i64 8, i1 false)
  %t10 = call ptr @"??0M@@QEAA@H@Z"(ptr %v31, i32 1)
  %t11 = getelementptr inbounds i8, ptr %v31, i64 4
  %t12 = call ptr @"??0M@@QEAA@H@Z"(ptr %t11, i32 2)
  store double 0x4004000000000000, ptr %v32, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v33, i8 0, i64 8, i1 false)
  %t13 = load double, ptr %v32, align 8
  %t14 = fptosi double %t13 to i32
  store i32 %t14, ptr %v33, align 4
  %t15 = getelementptr inbounds i8, ptr %v33, i64 4
  store i32 3, ptr %t15, align 4
  %t16 = sext i32 0 to i64
  %t17 = mul i64 %t16, 4
  %t18 = getelementptr inbounds i8, ptr %v26, i64 %t17
  %t19 = load i32, ptr %t18, align 4
  %t20 = sext i32 1 to i64
  %t21 = mul i64 %t20, 4
  %t22 = getelementptr inbounds i8, ptr %v26, i64 %t21
  %t23 = load i32, ptr %t22, align 4
  %t24 = mul nsw i32 %t23, 10
  %t25 = add nsw i32 %t19, %t24
  %t26 = sext i32 2 to i64
  %t27 = mul i64 %t26, 4
  %t28 = getelementptr inbounds i8, ptr %v26, i64 %t27
  %t29 = load i32, ptr %t28, align 4
  %t30 = add nsw i32 %t25, %t29
  %t31 = sext i32 2 to i64
  %t32 = mul i64 %t31, 4
  %t33 = getelementptr inbounds i8, ptr %v27, i64 %t32
  %t34 = load i32, ptr %t33, align 4
  %t35 = mul nsw i32 %t34, 100
  %t36 = add nsw i32 %t30, %t35
  %t37 = trunc i64 12 to i32
  %t38 = add nsw i32 %t36, %t37
  %t39 = sext i32 1 to i64
  %t40 = getelementptr inbounds i8, ptr %v28, i64 %t39
  %t41 = load i8, ptr %t40, align 1
  %t42 = sext i8 %t41 to i32
  %t43 = add nsw i32 %t38, %t42
  %t44 = sext i32 1 to i64
  %t45 = mul i64 %t44, 8
  %t46 = getelementptr inbounds i8, ptr %v29, i64 %t45
  %t47 = getelementptr inbounds i8, ptr %t46, i64 4
  %t48 = load i32, ptr %t47, align 4
  %t49 = add nsw i32 %t43, %t48
  %t50 = load ptr, ptr %v30, align 8
  %t51 = sext i32 1 to i64
  %t52 = mul i64 %t51, 4
  %t53 = getelementptr inbounds i8, ptr %t50, i64 %t52
  %t54 = load i32, ptr %t53, align 4
  %t55 = mul nsw i32 %t54, 1000
  %t56 = add nsw i32 %t49, %t55
  %t57 = load ptr, ptr %v30, align 8
  %t58 = sext i32 2 to i64
  %t59 = mul i64 %t58, 4
  %t60 = getelementptr inbounds i8, ptr %t57, i64 %t59
  %t61 = load i32, ptr %t60, align 4
  %t62 = add nsw i32 %t56, %t61
  %t63 = sext i32 1 to i64
  %t64 = mul i64 %t63, 4
  %t65 = getelementptr inbounds i8, ptr %v31, i64 %t64
  %t66 = load i32, ptr %t65, align 4
  %t67 = mul nsw i32 %t66, 10000
  %t68 = add nsw i32 %t62, %t67
  %t69 = sext i32 0 to i64
  %t70 = mul i64 %t69, 4
  %t71 = getelementptr inbounds i8, ptr %v33, i64 %t70
  %t72 = load i32, ptr %t71, align 4
  %t73 = mul nsw i32 %t72, 7
  %t74 = add nsw i32 %t68, %t73
  %t75 = call i32 @"??$sum@H@@YAHH@Z"(i32 1)
  %t76 = mul nsw i32 %t75, 3
  %t77 = add nsw i32 %t74, %t76
  store i32 %t77, ptr %v34, align 4
  %t78 = load ptr, ptr %v30, align 8
  %t79 = icmp ne ptr %t78, null
  br i1 %t79, label %L1, label %L2
L1:
  call void @"??_V@YAXPEAX@Z"(ptr %t78)
  br label %L2
L2:
  %t80 = load i32, ptr %v34, align 4
  ret i32 %t80
}

define linkonce_odr dso_local ptr @"??0M@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v14, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0M@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sum@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v21 = alloca i32, align 4
  %v24 = alloca [3 x i32], align 4
  store i32 %a0, ptr %v21, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v24, i8 0, i64 12, i1 false)
  %t0 = load i32, ptr %v21, align 4
  store i32 %t0, ptr %v24, align 4
  %t1 = getelementptr inbounds i8, ptr %v24, i64 4
  %t2 = load i32, ptr %v21, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %t1, align 4
  %t4 = getelementptr inbounds i8, ptr %v24, i64 8
  %t5 = load i32, ptr %v21, align 4
  %t6 = add nsw i32 %t5, 2
  store i32 %t6, ptr %t4, align 4
  %t7 = sext i32 0 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %v24, i64 %t8
  %t10 = load i32, ptr %t9, align 4
  %t11 = sext i32 1 to i64
  %t12 = mul i64 %t11, 4
  %t13 = getelementptr inbounds i8, ptr %v24, i64 %t12
  %t14 = load i32, ptr %t13, align 4
  %t15 = mul nsw i32 %t14, 10
  %t16 = add nsw i32 %t10, %t15
  %t17 = sext i32 2 to i64
  %t18 = mul i64 %t17, 4
  %t19 = getelementptr inbounds i8, ptr %v24, i64 %t18
  %t20 = load i32, ptr %t19, align 4
  %t21 = mul nsw i32 %t20, 100
  %t22 = add nsw i32 %t16, %t21
  ret i32 %t22
}

$"??$sum@H@@YAHH@Z" = comdat any

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)

declare dso_local void @"??_V@YAXPEAX@Z"(ptr)

@.str.0 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

