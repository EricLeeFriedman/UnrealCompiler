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
  %t3 = getelementptr inbounds i8, ptr %v29, i64 0
  %t4 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %t3, ptr %v24)
  %t5 = getelementptr inbounds i8, ptr %v29, i64 4
  %t6 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %t5, ptr %v24)
  %t7 = getelementptr inbounds i8, ptr %v29, i64 8
  %t8 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %t7, ptr %v24)
  %t9 = getelementptr inbounds i8, ptr %v30, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t9, ptr align 1 %v25, i64 4, i1 false)
  %t10 = getelementptr inbounds i8, ptr %v30, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v25, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t10, ptr align 1 %m1, i64 4, i1 false)
  store ptr %v29, ptr %m2, align 8
  %t11 = getelementptr inbounds i8, ptr %v29, i64 12
  store ptr %t11, ptr %m3, align 8
  br label %L1
L1:
  %t12 = load ptr, ptr %m2, align 8
  %t13 = load ptr, ptr %m3, align 8
  %t14 = icmp ne ptr %t12, %t13
  br i1 %t14, label %L2, label %L4
L2:
  %t15 = load ptr, ptr %m2, align 8
  store ptr %t15, ptr %v31, align 8
  %t16 = load i32, ptr %v21, align 4
  %t17 = mul nsw i32 %t16, 10
  %t18 = load ptr, ptr %v31, align 8
  %t19 = call i32 @"lambda.0"(ptr %t18)
  %t20 = add nsw i32 %t17, %t19
  store i32 %t20, ptr %v21, align 4
  br label %L3
L3:
  %t21 = load ptr, ptr %m2, align 8
  %t22 = getelementptr inbounds i8, ptr %t21, i64 4
  store ptr %t22, ptr %m2, align 8
  br label %L1
L4:
  %t23 = load i32, ptr %v21, align 4
  %t24 = mul nsw i32 %t23, 10
  %t25 = sext i32 0 to i64
  %t26 = mul i64 %t25, 4
  %t27 = getelementptr inbounds i8, ptr %v30, i64 %t26
  %t28 = call i32 @"lambda.1"(ptr %t27, i32 1)
  %t29 = add nsw i32 %t24, %t28
  %t30 = sext i32 1 to i64
  %t31 = mul i64 %t30, 4
  %t32 = getelementptr inbounds i8, ptr %v30, i64 %t31
  %t33 = call i32 @"lambda.1"(ptr %t32, i32 2)
  %t34 = add nsw i32 %t29, %t33
  %t35 = trunc i64 8 to i32
  %t36 = add nsw i32 %t34, %t35
  %t37 = trunc i64 4 to i32
  %t38 = add nsw i32 %t36, %t37
  store i32 %t38, ptr %v21, align 4
  %t39 = load i32, ptr %v21, align 4
  %t40 = mul nsw i32 %t39, 10
  %t41 = zext i1 false to i32
  %t42 = add nsw i32 %t40, %t41
  %t43 = zext i1 true to i32
  %t44 = mul nsw i32 %t43, 2
  %t45 = add nsw i32 %t42, %t44
  %t46 = zext i1 true to i32
  %t47 = mul nsw i32 %t46, 4
  %t48 = add nsw i32 %t45, %t47
  store i32 %t48, ptr %v21, align 4
  call void @"??1C@@QEAA@XZ"(ptr %t7)
  call void @"??1C@@QEAA@XZ"(ptr %t5)
  call void @"??1C@@QEAA@XZ"(ptr %t3)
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

