target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?c_n@@3HA" = dso_local global i32 0, align 4

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v22 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v22, align 8
  %t0 = load ptr, ptr %v22, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v23 = alloca ptr, align 8
  %v26 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v23, align 8
  store i32 %a0, ptr %v26, align 4
  %t0 = load i32, ptr %v26, align 4
  %t1 = load ptr, ptr %v23, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %v21 = alloca i32, align 4
  %v22 = alloca [4 x i8], align 4
  %v23 = alloca i32, align 4
  %v24 = alloca [4 x i8], align 4
  %v25 = alloca [4 x i8], align 4
  %v29 = alloca [12 x i8], align 4
  %v30 = alloca [8 x i8], align 4
  %v31 = alloca ptr, align 8
  store i32 0, ptr %v21, align 4
  %t0 = call ptr @"??0C@@QEAA@H@Z"(ptr %v22, i32 4)
  store i32 3, ptr %v23, align 4
  %t1 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %v24, ptr %v22)
  %t2 = load i32, ptr %v23, align 4
  store i32 %t2, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v25, ptr align 4 %m0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v29, i8 0, i64 12, i1 false)
  %t3 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %v29, ptr %v24)
  %t4 = getelementptr inbounds i8, ptr %v29, i64 4
  %t5 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %t4, ptr %v24)
  %t6 = getelementptr inbounds i8, ptr %v29, i64 8
  %t7 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %t6, ptr %v24)
  call void @llvm.memset.p0.i64(ptr align 4 %v30, i8 0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v30, ptr align 1 %v25, i64 4, i1 false)
  %t8 = getelementptr inbounds i8, ptr %v30, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v25, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t8, ptr align 1 %m1, i64 4, i1 false)
  store ptr %v29, ptr %m2, align 8
  %t9 = getelementptr inbounds i8, ptr %v29, i64 12
  store ptr %t9, ptr %m3, align 8
  br label %L1
L1:
  %t10 = load ptr, ptr %m2, align 8
  %t11 = load ptr, ptr %m3, align 8
  %t12 = icmp ne ptr %t10, %t11
  br i1 %t12, label %L2, label %L4
L2:
  %t13 = load ptr, ptr %m2, align 8
  store ptr %t13, ptr %v31, align 8
  %t14 = load i32, ptr %v21, align 4
  %t15 = mul nsw i32 %t14, 10
  %t16 = load ptr, ptr %v31, align 8
  %t17 = call i32 @"lambda.0"(ptr %t16)
  %t18 = add nsw i32 %t15, %t17
  store i32 %t18, ptr %v21, align 4
  br label %L3
L3:
  %t19 = load ptr, ptr %m2, align 8
  %t20 = getelementptr inbounds i8, ptr %t19, i64 4
  store ptr %t20, ptr %m2, align 8
  br label %L1
L4:
  %t21 = load i32, ptr %v21, align 4
  %t22 = mul nsw i32 %t21, 10
  %t23 = sext i32 0 to i64
  %t24 = mul i64 %t23, 4
  %t25 = getelementptr inbounds i8, ptr %v30, i64 %t24
  %t26 = call i32 @"lambda.1"(ptr %t25, i32 1)
  %t27 = add nsw i32 %t22, %t26
  %t28 = sext i32 1 to i64
  %t29 = mul i64 %t28, 4
  %t30 = getelementptr inbounds i8, ptr %v30, i64 %t29
  %t31 = call i32 @"lambda.1"(ptr %t30, i32 2)
  %t32 = add nsw i32 %t27, %t31
  %t33 = trunc i64 8 to i32
  %t34 = add nsw i32 %t32, %t33
  %t35 = trunc i64 4 to i32
  %t36 = add nsw i32 %t34, %t35
  store i32 %t36, ptr %v21, align 4
  %t37 = load i32, ptr %v21, align 4
  %t38 = mul nsw i32 %t37, 10
  %t39 = zext i1 false to i32
  %t40 = add nsw i32 %t38, %t39
  %t41 = zext i1 true to i32
  %t42 = mul nsw i32 %t41, 2
  %t43 = add nsw i32 %t40, %t42
  %t44 = zext i1 true to i32
  %t45 = mul nsw i32 %t44, 4
  %t46 = add nsw i32 %t43, %t45
  store i32 %t46, ptr %v21, align 4
  %t47 = getelementptr inbounds i8, ptr %v29, i64 8
  call void @"??1C@@QEAA@XZ"(ptr %t47)
  %t48 = getelementptr inbounds i8, ptr %v29, i64 4
  call void @"??1C@@QEAA@XZ"(ptr %t48)
  call void @"??1C@@QEAA@XZ"(ptr %v29)
  call void @"??1C@@QEAA@XZ"(ptr %v24)
  call void @"??1C@@QEAA@XZ"(ptr %v22)
  %t49 = load i32, ptr %v21, align 4
  %t50 = mul nsw i32 %t49, 1000
  %t51 = load i32, ptr @"?c_n@@3HA", align 4
  %t52 = add nsw i32 %t50, %t51
  ret i32 %t52
}

define linkonce_odr dso_local ptr @"??0C@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v15, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0C@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v17, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t1, align 4
  %t5 = load i32, ptr @"?c_n@@3HA", align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr @"?c_n@@3HA", align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0C@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??1C@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?c_n@@3HA", align 4
  %t1 = mul nsw i32 %t0, 3
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr @"?c_n@@3HA", align 4
  br label %L1
L1:
  %t5 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1C@@QEAA@XZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

