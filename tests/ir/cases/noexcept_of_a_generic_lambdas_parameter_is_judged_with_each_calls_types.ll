target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?f@@YAXH@Z"(i32 %a0) {
L0:
  %v11 = alloca i32, align 4
  store i32 %a0, ptr %v11, align 4
  ret void
}

define dso_local void @"?f@@YAXN@Z"(double %a0) {
L0:
  %v13 = alloca double, align 8
  store double %a0, ptr %v13, align 8
  ret void
}

define dso_local void @"?f@@YAXUS@@@Z"(i32 %a0) {
L0:
  %v23 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v23, align 4
  ret void
}

define dso_local void @"?h@@YAXHH@Z"(i32 %a0, i32 %a1) {
L0:
  %v25 = alloca i32, align 4
  %v26 = alloca i32, align 4
  store i32 %a0, ptr %v25, align 4
  store i32 %a1, ptr %v26, align 4
  ret void
}

define dso_local void @"?h@@YAXNN@Z"(double %a0, double %a1) {
L0:
  %v28 = alloca double, align 8
  %v29 = alloca double, align 8
  store double %a0, ptr %v28, align 8
  store double %a1, ptr %v29, align 8
  ret void
}

define internal i32 @"lambda.11"(ptr %closure, i32 %a0) {
L0:
  %v37 = alloca i32, align 4
  store i32 %a0, ptr %v37, align 4
  ret i32 2
}

define internal i32 @"lambda.12"(ptr %closure, double %a0) {
L0:
  %v37 = alloca double, align 8
  store double %a0, ptr %v37, align 8
  ret i32 1
}

define internal i32 @"lambda.13"(ptr %closure, i32 %a0) {
L0:
  %v48 = alloca i32, align 4
  store i32 %a0, ptr %v48, align 4
  ret i32 1
}

define internal i32 @"lambda.14"(ptr %closure, double %a0) {
L0:
  %v48 = alloca double, align 8
  store double %a0, ptr %v48, align 8
  ret i32 2
}

define internal i32 @"lambda.15"(ptr %closure, i32 %a0) {
L0:
  %v50 = alloca i32, align 4
  store i32 %a0, ptr %v50, align 4
  ret i32 4
}

define internal i32 @"lambda.16"(ptr %closure, i32 %a0) {
L0:
  %v50 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v50, align 4
  ret i32 3
}

define internal i32 @"lambda.17"(ptr %closure, i32 %a0) {
L0:
  %v40 = alloca i32, align 4
  store i32 %a0, ptr %v40, align 4
  %t0 = xor i1 false, true
  br i1 %t0, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t1
}

define internal i32 @"lambda.18"(ptr %closure, double %a0) {
L0:
  %v40 = alloca double, align 8
  store double %a0, ptr %v40, align 8
  %t0 = xor i1 true, true
  br i1 %t0, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t1
}

define internal i32 @"lambda.19"(ptr %closure, i32 %a0) {
L0:
  %v42 = alloca i32, align 4
  store i32 %a0, ptr %v42, align 4
  ret i32 4
}

define internal i32 @"lambda.20"(ptr %closure, double %a0) {
L0:
  %v42 = alloca double, align 8
  store double %a0, ptr %v42, align 8
  ret i32 3
}

define internal i32 @"lambda.21"(ptr %closure, i32 %a0) {
L0:
  %v44 = alloca i32, align 4
  store i32 %a0, ptr %v44, align 4
  ret i32 8
}

define internal i32 @"lambda.22"(ptr %closure, double %a0) {
L0:
  %v44 = alloca double, align 8
  store double %a0, ptr %v44, align 8
  ret i32 7
}

define internal i32 @"lambda.23"(ptr %closure, i32 %a0) {
L0:
  %v46 = alloca i32, align 4
  store i32 %a0, ptr %v46, align 4
  ret i32 6
}

define internal i32 @"lambda.24"(ptr %closure, double %a0) {
L0:
  %v46 = alloca double, align 8
  store double %a0, ptr %v46, align 8
  ret i32 5
}

define internal i32 @"lambda.25"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v64 = alloca i32, align 4
  %v65 = alloca i32, align 4
  store i32 %a0, ptr %v64, align 4
  store i32 %a1, ptr %v65, align 4
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t0
}

define internal i32 @"lambda.26"(ptr %closure, double %a0, double %a1) {
L0:
  %v64 = alloca double, align 8
  %v65 = alloca double, align 8
  store double %a0, ptr %v64, align 8
  store double %a1, ptr %v65, align 8
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t0
}

define internal i32 @"lambda.27"(ptr %closure, i32 %a0) {
L0:
  %v57 = alloca i32, align 4
  store i32 %a0, ptr %v57, align 4
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t0
}

define internal i32 @"lambda.28"(ptr %closure, double %a0) {
L0:
  %v57 = alloca double, align 8
  store double %a0, ptr %v57, align 8
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t0
}

define internal i32 @"lambda.29"(ptr %closure, i32 %a0) {
L0:
  %v59 = alloca i32, align 4
  store i32 %a0, ptr %v59, align 4
  ret i32 4
}

define internal i32 @"lambda.30"(ptr %closure, double %a0) {
L0:
  %v59 = alloca double, align 8
  store double %a0, ptr %v59, align 8
  ret i32 3
}

define internal i32 @"lambda.31"(ptr %closure, i32 %a0) {
L0:
  %v61 = alloca i32, align 4
  %v62 = alloca i8, align 1
  store i32 %a0, ptr %v61, align 4
  %t0 = zext i1 false to i8
  store i8 %t0, ptr %v62, align 1
  %t1 = load i8, ptr %v62, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 5, %L1 ], [ 6, %L2 ]
  ret i32 %t3
}

define internal i32 @"lambda.32"(ptr %closure, double %a0) {
L0:
  %v61 = alloca double, align 8
  %v62 = alloca i8, align 1
  store double %a0, ptr %v61, align 8
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v62, align 1
  %t1 = load i8, ptr %v62, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 5, %L1 ], [ 6, %L2 ]
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [1 x i8], align 1
  %m7 = alloca [4 x i8], align 4
  %m8 = alloca [1 x i8], align 1
  %m9 = alloca [1 x i8], align 1
  %m10 = alloca [1 x i8], align 1
  %m11 = alloca [1 x i8], align 1
  %v36 = alloca [1 x i8], align 1
  %v38 = alloca i32, align 4
  %v39 = alloca [1 x i8], align 1
  %v41 = alloca [1 x i8], align 1
  %v43 = alloca [1 x i8], align 1
  %v45 = alloca [1 x i8], align 1
  %v47 = alloca [1 x i8], align 1
  %v49 = alloca [1 x i8], align 1
  %v51 = alloca i32, align 4
  %v52 = alloca [1 x i8], align 1
  %v54 = alloca i32, align 4
  %v55 = alloca i32, align 4
  %v56 = alloca [1 x i8], align 1
  %v58 = alloca [1 x i8], align 1
  %v60 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v36, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i32 @"lambda.11"(ptr %v36, i32 1)
  %t1 = call i32 @"lambda.12"(ptr %v36, double 0x3FF0000000000000)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$in_template@H@@YAHH@Z"(i32 1)
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$in_template@N@@YAHN@Z"(double 0x3FF0000000000000)
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  store i32 %t9, ptr %v38, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v39, ptr align 1 %m1, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v41, ptr align 1 %m2, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v43, ptr align 1 %m3, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v45, ptr align 1 %m4, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v47, ptr align 1 %m5, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v49, ptr align 1 %m6, i64 1, i1 false)
  %t10 = call i32 @"lambda.13"(ptr %v47, i32 1)
  %t11 = call i32 @"lambda.14"(ptr %v47, double 0x3FF0000000000000)
  %t12 = mul nsw i32 %t11, 10
  %t13 = add nsw i32 %t10, %t12
  %t14 = call i32 @"lambda.15"(ptr %v49, i32 1)
  %t15 = mul nsw i32 %t14, 100
  %t16 = add nsw i32 %t13, %t15
  call void @llvm.memset.p0.i64(ptr align 4 %m7, i8 0, i64 4, i1 false)
  store i32 2, ptr %m7, align 4
  %t17 = load i32, ptr %m7, align 4
  %t18 = call i32 @"lambda.16"(ptr %v49, i32 %t17)
  %t19 = mul nsw i32 %t18, 1000
  %t20 = add nsw i32 %t16, %t19
  store i32 %t20, ptr %v51, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v52, ptr align 1 %m8, i64 1, i1 false)
  %t21 = call i32 @"lambda.17"(ptr %v39, i32 1)
  %t22 = call i32 @"lambda.18"(ptr %v39, double 0x3FF0000000000000)
  %t23 = mul nsw i32 %t22, 10
  %t24 = add nsw i32 %t21, %t23
  %t25 = call i32 @"lambda.19"(ptr %v41, i32 1)
  %t26 = mul nsw i32 %t25, 100
  %t27 = add nsw i32 %t24, %t26
  %t28 = call i32 @"lambda.20"(ptr %v41, double 0x3FF0000000000000)
  %t29 = mul nsw i32 %t28, 1000
  %t30 = add nsw i32 %t27, %t29
  %t31 = call i32 @"lambda.21"(ptr %v43, i32 1)
  %t32 = mul nsw i32 %t31, 10000
  %t33 = add nsw i32 %t30, %t32
  %t34 = call i32 @"lambda.22"(ptr %v43, double 0x3FF0000000000000)
  %t35 = mul nsw i32 %t34, 100000
  %t36 = add nsw i32 %t33, %t35
  store i32 %t36, ptr %v54, align 4
  %t37 = call i32 @"lambda.23"(ptr %v45, i32 1)
  %t38 = call i32 @"lambda.24"(ptr %v45, double 0x3FF0000000000000)
  %t39 = mul nsw i32 %t38, 10
  %t40 = add nsw i32 %t37, %t39
  %t41 = call i32 @"lambda.25"(ptr %v52, i32 1, i32 2)
  %t42 = mul nsw i32 %t41, 100
  %t43 = add nsw i32 %t40, %t42
  %t44 = call i32 @"lambda.26"(ptr %v52, double 0x3FF0000000000000, double 0x4000000000000000)
  %t45 = mul nsw i32 %t44, 1000
  %t46 = add nsw i32 %t43, %t45
  store i32 %t46, ptr %v55, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v56, ptr align 1 %m9, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v58, ptr align 1 %m10, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v60, ptr align 1 %m11, i64 1, i1 false)
  %t47 = load i32, ptr %v38, align 4
  %t48 = mul nsw i32 %t47, 7
  %t49 = load i32, ptr %v51, align 4
  %t50 = add nsw i32 %t48, %t49
  %t51 = load i32, ptr %v54, align 4
  %t52 = add nsw i32 %t50, %t51
  %t53 = load i32, ptr %v55, align 4
  %t54 = mul nsw i32 %t53, 3
  %t55 = add nsw i32 %t52, %t54
  %t56 = call i32 @"lambda.27"(ptr %v56, i32 1)
  %t57 = add nsw i32 %t55, %t56
  %t58 = call i32 @"lambda.28"(ptr %v56, double 0x3FF0000000000000)
  %t59 = mul nsw i32 %t58, 10
  %t60 = add nsw i32 %t57, %t59
  %t61 = call i32 @"lambda.29"(ptr %v58, i32 1)
  %t62 = mul nsw i32 %t61, 100
  %t63 = add nsw i32 %t60, %t62
  %t64 = call i32 @"lambda.30"(ptr %v58, double 0x3FF0000000000000)
  %t65 = mul nsw i32 %t64, 1000
  %t66 = add nsw i32 %t63, %t65
  %t67 = call i32 @"lambda.31"(ptr %v60, i32 1)
  %t68 = mul nsw i32 %t67, 10000
  %t69 = add nsw i32 %t66, %t68
  %t70 = call i32 @"lambda.32"(ptr %v60, double 0x3FF0000000000000)
  %t71 = mul nsw i32 %t70, 100000
  %t72 = add nsw i32 %t69, %t71
  ret i32 %t72
}

define linkonce_odr dso_local i32 @"??$in_template@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v32 = alloca i32, align 4
  store i32 %a0, ptr %v32, align 4
  ret i32 2
}

$"??$in_template@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$in_template@N@@YAHN@Z"(double %a0) comdat {
L0:
  %v32 = alloca double, align 8
  store double %a0, ptr %v32, align 8
  ret i32 1
}

$"??$in_template@N@@YAHN@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

