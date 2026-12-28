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
  %t7 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 12)
  call void @llvm.memset.p0.i64(ptr align 4 %t7, i8 0, i64 12, i1 false)
  store i32 7, ptr %t7, align 4
  %t8 = getelementptr inbounds i8, ptr %t7, i64 4
  store i32 8, ptr %t8, align 4
  store ptr %t7, ptr %v30, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v31, i8 0, i64 8, i1 false)
  %t9 = call ptr @"??0M@@QEAA@H@Z"(ptr %v31, i32 1)
  %t10 = getelementptr inbounds i8, ptr %v31, i64 4
  %t11 = call ptr @"??0M@@QEAA@H@Z"(ptr %t10, i32 2)
  store double 0x4004000000000000, ptr %v32, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v33, i8 0, i64 8, i1 false)
  %t12 = load double, ptr %v32, align 8
  %t13 = fptosi double %t12 to i32
  store i32 %t13, ptr %v33, align 4
  %t14 = getelementptr inbounds i8, ptr %v33, i64 4
  store i32 3, ptr %t14, align 4
  %t15 = sext i32 0 to i64
  %t16 = mul i64 %t15, 4
  %t17 = getelementptr inbounds i8, ptr %v26, i64 %t16
  %t18 = load i32, ptr %t17, align 4
  %t19 = sext i32 1 to i64
  %t20 = mul i64 %t19, 4
  %t21 = getelementptr inbounds i8, ptr %v26, i64 %t20
  %t22 = load i32, ptr %t21, align 4
  %t23 = mul nsw i32 %t22, 10
  %t24 = add nsw i32 %t18, %t23
  %t25 = sext i32 2 to i64
  %t26 = mul i64 %t25, 4
  %t27 = getelementptr inbounds i8, ptr %v26, i64 %t26
  %t28 = load i32, ptr %t27, align 4
  %t29 = add nsw i32 %t24, %t28
  %t30 = sext i32 2 to i64
  %t31 = mul i64 %t30, 4
  %t32 = getelementptr inbounds i8, ptr %v27, i64 %t31
  %t33 = load i32, ptr %t32, align 4
  %t34 = mul nsw i32 %t33, 100
  %t35 = add nsw i32 %t29, %t34
  %t36 = trunc i64 12 to i32
  %t37 = add nsw i32 %t35, %t36
  %t38 = sext i32 1 to i64
  %t39 = getelementptr inbounds i8, ptr %v28, i64 %t38
  %t40 = load i8, ptr %t39, align 1
  %t41 = sext i8 %t40 to i32
  %t42 = add nsw i32 %t37, %t41
  %t43 = sext i32 1 to i64
  %t44 = mul i64 %t43, 8
  %t45 = getelementptr inbounds i8, ptr %v29, i64 %t44
  %t46 = getelementptr inbounds i8, ptr %t45, i64 4
  %t47 = load i32, ptr %t46, align 4
  %t48 = add nsw i32 %t42, %t47
  %t49 = load ptr, ptr %v30, align 8
  %t50 = sext i32 1 to i64
  %t51 = mul i64 %t50, 4
  %t52 = getelementptr inbounds i8, ptr %t49, i64 %t51
  %t53 = load i32, ptr %t52, align 4
  %t54 = mul nsw i32 %t53, 1000
  %t55 = add nsw i32 %t48, %t54
  %t56 = load ptr, ptr %v30, align 8
  %t57 = sext i32 2 to i64
  %t58 = mul i64 %t57, 4
  %t59 = getelementptr inbounds i8, ptr %t56, i64 %t58
  %t60 = load i32, ptr %t59, align 4
  %t61 = add nsw i32 %t55, %t60
  %t62 = sext i32 1 to i64
  %t63 = mul i64 %t62, 4
  %t64 = getelementptr inbounds i8, ptr %v31, i64 %t63
  %t65 = load i32, ptr %t64, align 4
  %t66 = mul nsw i32 %t65, 10000
  %t67 = add nsw i32 %t61, %t66
  %t68 = sext i32 0 to i64
  %t69 = mul i64 %t68, 4
  %t70 = getelementptr inbounds i8, ptr %v33, i64 %t69
  %t71 = load i32, ptr %t70, align 4
  %t72 = mul nsw i32 %t71, 7
  %t73 = add nsw i32 %t67, %t72
  %t74 = call i32 @"??$sum@H@@YAHH@Z"(i32 1)
  %t75 = mul nsw i32 %t74, 3
  %t76 = add nsw i32 %t73, %t75
  store i32 %t76, ptr %v34, align 4
  %t77 = load ptr, ptr %v30, align 8
  %t78 = icmp ne ptr %t77, null
  br i1 %t78, label %L1, label %L2
L1:
  call void @"??_V@YAXPEAX@Z"(ptr %t77)
  br label %L2
L2:
  %t79 = load i32, ptr %v34, align 4
  ret i32 %t79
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

