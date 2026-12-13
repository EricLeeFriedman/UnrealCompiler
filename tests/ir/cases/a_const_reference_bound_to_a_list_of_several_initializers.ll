target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Ended@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?f@@YAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) {
L0:
  %m0 = alloca [12 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [8 x i8], align 4
  %v26 = alloca i32, align 4
  %v27 = alloca i32, align 4
  %v28 = alloca i32, align 4
  %v30 = alloca ptr, align 8
  %v31 = alloca i32, align 4
  %v32 = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  store i32 %a0, ptr %v26, align 4
  store i32 %a1, ptr %v27, align 4
  store i32 %a2, ptr %v28, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 12, i1 false)
  %t0 = load i32, ptr %v26, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i32, ptr %v27, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  %t4 = load i32, ptr %v28, align 4
  store i32 %t4, ptr %t3, align 4
  store ptr %m0, ptr %v30, align 8
  %t5 = load ptr, ptr %v30, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = load ptr, ptr %v30, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 4
  %t9 = load i32, ptr %t8, align 4
  %t10 = mul nsw i32 %t9, 10
  %t11 = add nsw i32 %t6, %t10
  %t12 = load ptr, ptr %v30, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 8
  %t14 = load i32, ptr %t13, align 4
  %t15 = mul nsw i32 %t14, 100
  %t16 = add nsw i32 %t11, %t15
  store i32 %t16, ptr %v31, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  store i32 7, ptr %m1, align 4
  %t17 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 8, ptr %t17, align 4
  store ptr %m1, ptr %v32, align 8
  %t18 = load i32, ptr @"?Ended@@3HA", align 4
  %t19 = mul nsw i32 %t18, 1000
  %t20 = load i32, ptr %v31, align 4
  %t21 = add nsw i32 %t20, %t19
  store i32 %t21, ptr %v31, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 8, i1 false)
  store i32 5, ptr %m2, align 4
  %t22 = getelementptr inbounds i8, ptr %m2, i64 4
  store i32 6, ptr %t22, align 4
  store ptr %m2, ptr %v33, align 8
  %t23 = load ptr, ptr %v32, align 8
  %t24 = getelementptr inbounds i8, ptr %t23, i64 4
  %t25 = load i32, ptr %t24, align 4
  %t26 = load ptr, ptr %v33, align 8
  %t27 = getelementptr inbounds i8, ptr %t26, i64 4
  %t28 = load i32, ptr %t27, align 4
  %t29 = add nsw i32 %t25, %t28
  %t30 = mul nsw i32 %t29, 10000
  %t31 = load i32, ptr %v31, align 4
  %t32 = add nsw i32 %t31, %t30
  store i32 %t32, ptr %v31, align 4
  call void @"??1Held@@QEAA@XZ"(ptr %m2)
  call void @"??1Held@@QEAA@XZ"(ptr %m1)
  %t33 = load i32, ptr %v31, align 4
  %t34 = load i32, ptr @"?Ended@@3HA", align 4
  %t35 = mul nsw i32 %t34, 1000000
  %t36 = add nsw i32 %t33, %t35
  ret i32 %t36
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?f@@YAHHHH@Z"(i32 2, i32 1, i32 0)
  ret i32 %t0
}

define linkonce_odr dso_local void @"??1Held@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr @"?Ended@@3HA", align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr @"?Ended@@3HA", align 4
  br label %L1
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Held@@QEAA@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

