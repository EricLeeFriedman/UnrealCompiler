target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?constant@@3UTwo@@B" = internal constant [8 x i8] c"\06\00\00\00\07\00\00\00", align 4

define dso_local i32 @"?one@@YAHUDeleted@@@Z"(i64 %a0) {
L0:
  %v38 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v38, align 4
  %t0 = load i32, ptr %v38, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = getelementptr inbounds i8, ptr %v38, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define dso_local i32 @"?two@@YAHAEBUTwo@@@Z"(ptr %a0) {
L0:
  %v40 = alloca ptr, align 8
  store ptr %a0, ptr %v40, align 8
  %t0 = load ptr, ptr %v40, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %v40, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

define dso_local i32 @"?which@@YAHUTwo@@@Z"(i64 %a0) {
L0:
  %v42 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v42, align 4
  %t0 = load i32, ptr %v42, align 4
  ret i32 %t0
}

define dso_local i32 @"?which@@YAHPEBDH@Z"(ptr %a0, i32 %a1) {
L0:
  %v44 = alloca ptr, align 8
  %v45 = alloca i32, align 4
  store ptr %a0, ptr %v44, align 8
  store i32 %a1, ptr %v45, align 4
  ret i32 1000
}

define dso_local i64 @"?made@@YA?AUDeleted@@H@Z"(i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v47 = alloca i32, align 4
  store i32 %a0, ptr %v47, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  %t0 = load i32, ptr %v47, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t1, align 4
  %t2 = load i64, ptr %m0, align 4
  ret i64 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [8 x i8], align 4
  %m4 = alloca [8 x i8], align 4
  %m5 = alloca [8 x i8], align 4
  %v51 = alloca i32, align 4
  %v52 = alloca [12 x i8], align 4
  %v53 = alloca [2 x [8 x i8]], align 4
  %v54 = alloca [8 x i8], align 4
  %v55 = alloca ptr, align 8
  %v56 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 6, ptr %m0, align 4
  %t0 = load i64, ptr %m0, align 4
  %t1 = call i32 @"?one@@YAHUDeleted@@@Z"(i64 %t0)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  store i32 3, ptr %m1, align 4
  %t2 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 4, ptr %t2, align 4
  %t3 = load i64, ptr %m1, align 4
  %t4 = call i32 @"?one@@YAHUDeleted@@@Z"(i64 %t3)
  %t5 = add nsw i32 %t1, %t4
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 8, i1 false)
  store i32 1, ptr %m2, align 4
  %t6 = getelementptr inbounds i8, ptr %m2, i64 4
  store i32 2, ptr %t6, align 4
  %t7 = call i32 @"?two@@YAHAEBUTwo@@@Z"(ptr %m2)
  %t8 = add nsw i32 %t5, %t7
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 8, i1 false)
  store i32 5, ptr %m3, align 4
  %t9 = call i32 @"?two@@YAHAEBUTwo@@@Z"(ptr %m3)
  %t10 = add nsw i32 %t8, %t9
  call void @llvm.memset.p0.i64(ptr align 4 %m4, i8 0, i64 8, i1 false)
  store i32 8, ptr %m4, align 4
  %t11 = getelementptr inbounds i8, ptr %m4, i64 4
  store i32 9, ptr %t11, align 4
  %t12 = load i64, ptr %m4, align 4
  %t13 = call i32 @"?which@@YAHUTwo@@@Z"(i64 %t12)
  %t14 = add nsw i32 %t10, %t13
  %t15 = call i64 @"?made@@YA?AUDeleted@@H@Z"(i32 7)
  store i64 %t15, ptr %m5, align 4
  %t16 = load i64, ptr %m5, align 4
  %t17 = call i32 @"?one@@YAHUDeleted@@@Z"(i64 %t16)
  %t18 = add nsw i32 %t14, %t17
  store i32 %t18, ptr %v51, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v52, i8 0, i64 12, i1 false)
  store i32 1, ptr %v52, align 4
  %t19 = getelementptr inbounds i8, ptr %v52, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t19, i8 0, i64 8, i1 false)
  store i32 2, ptr %t19, align 4
  %t20 = getelementptr inbounds i8, ptr %t19, i64 4
  store i32 3, ptr %t20, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v53, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v53, i8 0, i64 8, i1 false)
  store i32 1, ptr %v53, align 4
  %t21 = getelementptr inbounds i8, ptr %v53, i64 4
  store i32 2, ptr %t21, align 4
  %t22 = getelementptr inbounds i8, ptr %v53, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t22, i8 0, i64 8, i1 false)
  store i32 3, ptr %t22, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v54, i8 0, i64 8, i1 false)
  store i32 5, ptr %v54, align 4
  %t23 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 8)
  call void @llvm.memset.p0.i64(ptr align 4 %t23, i8 0, i64 8, i1 false)
  store i32 4, ptr %t23, align 4
  %t24 = getelementptr inbounds i8, ptr %t23, i64 4
  store i32 4, ptr %t24, align 4
  store ptr %t23, ptr %v55, align 8
  %t25 = load i32, ptr %v52, align 4
  %t26 = mul nsw i32 %t25, 100
  %t27 = getelementptr inbounds i8, ptr %v52, i64 4
  %t28 = getelementptr inbounds i8, ptr %t27, i64 4
  %t29 = load i32, ptr %t28, align 4
  %t30 = add nsw i32 %t26, %t29
  %t31 = sext i32 0 to i64
  %t32 = mul i64 %t31, 8
  %t33 = getelementptr inbounds i8, ptr %v53, i64 %t32
  %t34 = getelementptr inbounds i8, ptr %t33, i64 4
  %t35 = load i32, ptr %t34, align 4
  %t36 = add nsw i32 %t30, %t35
  %t37 = sext i32 1 to i64
  %t38 = mul i64 %t37, 8
  %t39 = getelementptr inbounds i8, ptr %v53, i64 %t38
  %t40 = load i32, ptr %t39, align 4
  %t41 = add nsw i32 %t36, %t40
  %t42 = load i32, ptr %v54, align 4
  %t43 = add nsw i32 %t41, %t42
  %t44 = load ptr, ptr %v55, align 8
  %t45 = load i32, ptr %t44, align 4
  %t46 = add nsw i32 %t43, %t45
  %t47 = getelementptr inbounds i8, ptr @"?constant@@3UTwo@@B", i64 4
  %t48 = load i32, ptr %t47, align 4
  %t49 = add nsw i32 %t46, %t48
  %t50 = load i32, ptr %v51, align 4
  %t51 = add nsw i32 %t50, %t49
  store i32 %t51, ptr %v51, align 4
  %t52 = load ptr, ptr %v55, align 8
  %t53 = icmp ne ptr %t52, null
  br i1 %t53, label %L1, label %L2
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %t52, i64 8)
  br label %L2
L2:
  call void @llvm.memset.p0.i64(ptr align 4 %v56, i8 0, i64 8, i1 false)
  store i32 1, ptr %v56, align 4
  %t54 = getelementptr inbounds i8, ptr %v56, i64 4
  store i32 1, ptr %t54, align 4
  %t55 = load i32, ptr %v51, align 4
  %t56 = mul nsw i32 %t55, 10
  %t57 = getelementptr inbounds i8, ptr %v56, i64 4
  %t58 = load i32, ptr %t57, align 4
  %t59 = add nsw i32 %t56, %t58
  ret i32 %t59
}

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

