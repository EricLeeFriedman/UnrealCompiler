target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v28 = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v28, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v27, align 8
  %t0 = load ptr, ptr %v28, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %v27, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %v27 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v27, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %v32 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v32, align 8
  %t0 = load ptr, ptr %v32, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.7"(ptr %closure) {
L0:
  %v27 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v27, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.3"(ptr %closure) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v27 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v27, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = call ptr @"??0S@@QEAA@AEAU0@@Z"(ptr %m0, ptr %t0)
  %t2 = call i32 @"lambda.7"(ptr %m0)
  ret i32 %t2
}

define internal i32 @"lambda.8"(ptr %closure) {
L0:
  %v27 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v27, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.4"(ptr %closure) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v27 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v27, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = call ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %m0, ptr %t0)
  %t2 = call i32 @"lambda.8"(ptr %m0)
  ret i32 %t2
}

define internal i32 @"lambda.9"(ptr %closure) {
L0:
  %v27 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v27, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.5"(ptr %closure) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v27 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v27, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = call ptr @"??0S@@QEAA@AEAU0@@Z"(ptr %m0, ptr %t0)
  %t2 = call i32 @"lambda.9"(ptr %m0)
  ret i32 %t2
}

define internal i32 @"lambda.10"(ptr %closure) {
L0:
  %v38 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v38, align 8
  %t0 = load ptr, ptr %v38, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.6"(ptr %closure) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v38 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v38, align 8
  %t0 = load ptr, ptr %v38, align 8
  %t1 = call ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %m0, ptr %t0)
  %t2 = call i32 @"lambda.10"(ptr %m0)
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v27 = alloca [4 x i8], align 4
  %v28 = alloca [4 x i8], align 4
  %v29 = alloca [8 x i8], align 4
  %v30 = alloca [4 x i8], align 4
  %v31 = alloca [4 x i8], align 4
  %v33 = alloca [4 x i8], align 4
  %v34 = alloca [8 x i8], align 8
  %v35 = alloca [4 x i8], align 4
  %v36 = alloca [4 x i8], align 4
  %v37 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0S@@QEAA@XZ"(ptr %v27)
  %t1 = call ptr @"??0S@@QEAA@XZ"(ptr %v28)
  %t2 = call ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %v29, ptr %v28)
  %t3 = getelementptr inbounds i8, ptr %v29, i64 4
  %t4 = call ptr @"??0S@@QEAA@AEAU0@@Z"(ptr %t3, ptr %v27)
  %t5 = call i32 @"lambda.0"(ptr %v29)
  %t6 = icmp ne i32 %t5, 14
  br i1 %t6, label %L1, label %L2
L1:
  %t7 = getelementptr inbounds i8, ptr %v29, i64 4
  ret i32 1
L2:
  %t8 = call ptr @"??0S@@QEAA@AEAU0@@Z"(ptr %v30, ptr %v27)
  %t9 = call ptr @"??0S@@QEAA@AEAU0@@Z"(ptr %v31, ptr %v27)
  %t10 = call i32 @"lambda.1"(ptr %v30)
  %t11 = icmp ne i32 %t10, 4
  br i1 %t11, label %L4, label %L3
L3:
  %t12 = call i32 @"lambda.2"(ptr %v31)
  %t13 = icmp ne i32 %t12, 4
  br label %L4
L4:
  %t14 = phi i1 [ true, %L2 ], [ %t13, %L3 ]
  br i1 %t14, label %L5, label %L6
L5:
  %t15 = getelementptr inbounds i8, ptr %v29, i64 4
  ret i32 2
L6:
  %t16 = call ptr @"??0S@@QEAA@XZ"(ptr %v33)
  %t17 = call i32 @"?f@Z@@QEAAHXZ"(ptr %v33)
  %t18 = icmp ne i32 %t17, 4
  br i1 %t18, label %L8, label %L7
L7:
  %t19 = call i32 @"?g@Z@@QEBAHXZ"(ptr %v33)
  %t20 = icmp ne i32 %t19, 1
  br label %L8
L8:
  %t21 = phi i1 [ true, %L6 ], [ %t20, %L7 ]
  br i1 %t21, label %L9, label %L10
L9:
  %t22 = getelementptr inbounds i8, ptr %v29, i64 4
  ret i32 3
L10:
  store ptr %v27, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v34, ptr align 8 %m0, i64 8, i1 false)
  %t23 = call ptr @"??0S@@QEAA@AEAU0@@Z"(ptr %v35, ptr %v27)
  %t24 = call ptr @"??0S@@QEAA@AEAU0@@Z"(ptr %v36, ptr %v27)
  %t25 = call ptr @"??0S@@QEAA@AEAU0@@Z"(ptr %v37, ptr %v27)
  %t26 = call i32 @"lambda.3"(ptr %v34)
  %t27 = icmp ne i32 %t26, 4
  br i1 %t27, label %L12, label %L11
L11:
  %t28 = call i32 @"lambda.4"(ptr %v35)
  %t29 = icmp ne i32 %t28, 1
  br label %L12
L12:
  %t30 = phi i1 [ true, %L10 ], [ %t29, %L11 ]
  br i1 %t30, label %L14, label %L13
L13:
  %t31 = call i32 @"lambda.5"(ptr %v36)
  %t32 = icmp ne i32 %t31, 4
  br label %L14
L14:
  %t33 = phi i1 [ true, %L12 ], [ %t32, %L13 ]
  br i1 %t33, label %L15, label %L16
L15:
  %t34 = getelementptr inbounds i8, ptr %v29, i64 4
  ret i32 4
L16:
  %t35 = call i32 @"lambda.6"(ptr %v37)
  %t36 = icmp eq i32 %t35, 1
  br i1 %t36, label %L17, label %L18
L17:
  br label %L19
L18:
  br label %L19
L19:
  %t37 = phi i32 [ 0, %L17 ], [ 5, %L18 ]
  %t38 = getelementptr inbounds i8, ptr %v29, i64 4
  ret i32 %t37
}

define linkonce_odr dso_local ptr @"??0S@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0S@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0S@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0S@@QEAA@AEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 4, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0S@@QEAA@AEAU0@@Z" = comdat any

define internal i32 @"lambda.11"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %this = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"?f@Z@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %v24, ptr %t0)
  %t2 = call i32 @"lambda.11"(ptr %v24)
  ret i32 %t2
}

$"?f@Z@@QEAAHXZ" = comdat any

define internal i32 @"lambda.12"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %this = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"?g@Z@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0S@@QEAA@AEBU0@@Z"(ptr %v25, ptr %t0)
  %t2 = call i32 @"lambda.12"(ptr %v25)
  ret i32 %t2
}

$"?g@Z@@QEBAHXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

