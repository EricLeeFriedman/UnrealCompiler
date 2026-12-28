target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?seen@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [4 x i8], align 4
  %m8 = alloca [12 x i8], align 4
  %v24 = alloca [12 x i8], align 4
  %v25 = alloca [12 x i8], align 4
  %v26 = alloca [12 x i8], align 4
  %v27 = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v24, i8 0, i64 12, i1 false)
  %t0 = call ptr @"??0D@@QEAA@H@Z"(ptr %m0, i32 2)
  %t1 = load i32, ptr %m0, align 4
  store i32 %t1, ptr %v24, align 4
  call void @"??1D@@QEAA@XZ"(ptr %m0)
  %t2 = getelementptr inbounds i8, ptr %v24, i64 4
  %t3 = call ptr @"??0D@@QEAA@H@Z"(ptr %m1, i32 3)
  %t4 = load i32, ptr %m1, align 4
  store i32 %t4, ptr %t2, align 4
  call void @"??1D@@QEAA@XZ"(ptr %m1)
  %t5 = getelementptr inbounds i8, ptr %v24, i64 8
  %t6 = call ptr @"??0D@@QEAA@H@Z"(ptr %t5, i32 4)
  %t7 = call ptr @"??0D@@QEAA@H@Z"(ptr %m2, i32 2)
  %t8 = load i32, ptr %m2, align 4
  store i32 %t8, ptr %v25, align 4
  call void @"??1D@@QEAA@XZ"(ptr %m2)
  %t9 = getelementptr inbounds i8, ptr %v25, i64 4
  %t10 = call ptr @"??0D@@QEAA@H@Z"(ptr %m3, i32 3)
  %t11 = load i32, ptr %m3, align 4
  store i32 %t11, ptr %t9, align 4
  call void @"??1D@@QEAA@XZ"(ptr %m3)
  %t12 = getelementptr inbounds i8, ptr %v25, i64 8
  %t13 = call ptr @"??0D@@QEAA@H@Z"(ptr %t12, i32 4)
  call void @llvm.memset.p0.i64(ptr align 4 %v26, i8 0, i64 12, i1 false)
  %t14 = call ptr @"??0D@@QEAA@H@Z"(ptr %m4, i32 5)
  %t15 = load i32, ptr %m4, align 4
  store i32 %t15, ptr %v26, align 4
  %t16 = getelementptr inbounds i8, ptr %v26, i64 4
  %t17 = call ptr @"??0D@@QEAA@H@Z"(ptr %m5, i32 3)
  %t18 = load i32, ptr %m5, align 4
  store i32 %t18, ptr %t16, align 4
  call void @"??1D@@QEAA@XZ"(ptr %m5)
  %t19 = getelementptr inbounds i8, ptr %v26, i64 8
  %t20 = call ptr @"??0D@@QEAA@H@Z"(ptr %t19, i32 4)
  call void @"??1D@@QEAA@XZ"(ptr %m4)
  %t21 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 12)
  call void @llvm.memset.p0.i64(ptr align 4 %t21, i8 0, i64 12, i1 false)
  %t22 = call ptr @"??0D@@QEAA@H@Z"(ptr %m6, i32 2)
  %t23 = load i32, ptr %m6, align 4
  store i32 %t23, ptr %t21, align 4
  call void @"??1D@@QEAA@XZ"(ptr %m6)
  %t24 = getelementptr inbounds i8, ptr %t21, i64 4
  %t25 = call ptr @"??0D@@QEAA@H@Z"(ptr %m7, i32 3)
  %t26 = load i32, ptr %m7, align 4
  store i32 %t26, ptr %t24, align 4
  call void @"??1D@@QEAA@XZ"(ptr %m7)
  %t27 = getelementptr inbounds i8, ptr %t21, i64 8
  %t28 = call ptr @"??0D@@QEAA@H@Z"(ptr %t27, i32 4)
  store ptr %t21, ptr %v27, align 8
  %t29 = load ptr, ptr %v27, align 8
  %t30 = icmp ne ptr %t29, null
  br i1 %t30, label %L1, label %L2
L1:
  %t31 = getelementptr inbounds i8, ptr %t29, i64 8
  call void @"??1D@@QEAA@XZ"(ptr %t31)
  call void @"??3@YAXPEAX_K@Z"(ptr %t29, i64 12)
  br label %L2
L2:
  %t32 = getelementptr inbounds i8, ptr %v26, i64 8
  call void @"??1D@@QEAA@XZ"(ptr %t32)
  %t33 = getelementptr inbounds i8, ptr %v25, i64 8
  call void @"??1D@@QEAA@XZ"(ptr %t33)
  %t34 = getelementptr inbounds i8, ptr %v24, i64 8
  call void @"??1D@@QEAA@XZ"(ptr %t34)
  call void @llvm.memset.p0.i64(ptr align 4 %m8, i8 0, i64 12, i1 false)
  store i32 1, ptr %m8, align 4
  %t35 = getelementptr inbounds i8, ptr %m8, i64 4
  store i32 2, ptr %t35, align 4
  store ptr %m8, ptr %v28, align 8
  %t36 = load i32, ptr @"?seen@@3HA", align 4
  %t37 = load ptr, ptr %v28, align 8
  %t38 = sext i32 0 to i64
  %t39 = mul i64 %t38, 4
  %t40 = getelementptr inbounds i8, ptr %t37, i64 %t39
  %t41 = load i32, ptr %t40, align 4
  %t42 = mul nsw i32 %t41, 100
  %t43 = add nsw i32 %t36, %t42
  %t44 = load ptr, ptr %v28, align 8
  %t45 = sext i32 1 to i64
  %t46 = mul i64 %t45, 4
  %t47 = getelementptr inbounds i8, ptr %t44, i64 %t46
  %t48 = load i32, ptr %t47, align 4
  %t49 = mul nsw i32 %t48, 10
  %t50 = add nsw i32 %t43, %t49
  %t51 = load ptr, ptr %v28, align 8
  %t52 = sext i32 2 to i64
  %t53 = mul i64 %t52, 4
  %t54 = getelementptr inbounds i8, ptr %t51, i64 %t53
  %t55 = load i32, ptr %t54, align 4
  %t56 = add nsw i32 %t50, %t55
  ret i32 %t56
}

define linkonce_odr dso_local ptr @"??0D@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v15, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr @"?seen@@3HA", align 4
  %t4 = mul nsw i32 %t3, 7
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t4, %t6
  store i32 %t7, ptr @"?seen@@3HA", align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0D@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??1D@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?seen@@3HA", align 4
  %t1 = mul nsw i32 %t0, 7
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr @"?seen@@3HA", align 4
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1D@@QEAA@XZ" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

