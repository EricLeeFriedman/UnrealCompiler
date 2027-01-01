target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v21 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v21, align 8
  %t0 = load ptr, ptr %v21, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %v24 = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v24, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v26, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v26, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %v28 = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v28, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v30, align 8
  %t0 = load ptr, ptr %v28, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v30, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define dso_local i32 @"?from@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [8 x i8], align 4
  %v18 = alloca i32, align 4
  %v20 = alloca [4 x i8], align 4
  %v22 = alloca i32, align 4
  %v23 = alloca i32, align 4
  %v25 = alloca [4 x i8], align 4
  %v27 = alloca i32, align 4
  %v29 = alloca [2 x i32], align 4
  %v31 = alloca i32, align 4
  %v32 = alloca i32, align 4
  store i32 %a0, ptr %v18, align 4
  %t0 = load i32, ptr %v18, align 4
  store i32 %t0, ptr %v22, align 4
  %t1 = load i32, ptr %v22, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v20, ptr align 4 %m0, i64 4, i1 false)
  %t3 = load i32, ptr %v18, align 4
  %t4 = call ptr @"??0L@@QEAA@H@Z"(ptr %v25, i32 %t3)
  %t5 = call ptr @"??0L@@QEAA@H@Z"(ptr %m2, i32 4)
  call void @"??1L@@QEAA@XZ"(ptr %v25)
  %t6 = call i32 @"?get@L@@QEAAHXZ"(ptr %m2)
  store i32 %t6, ptr %m1, align 4
  %t7 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr %v18, ptr %t7, align 8
  %t8 = call i32 @"lambda.1"(ptr %m1)
  store i32 %t8, ptr %v23, align 4
  call void @"??1L@@QEAA@XZ"(ptr %m2)
  call void @llvm.memset.p0.i64(ptr align 4 %v29, i8 0, i64 8, i1 false)
  %t9 = load i32, ptr %v18, align 4
  store i32 %t9, ptr %v29, align 4
  %t10 = getelementptr inbounds i8, ptr %v29, i64 4
  store i32 2, ptr %t10, align 4
  %t11 = sext i32 0 to i64
  %t12 = mul i64 %t11, 4
  %t13 = getelementptr inbounds i8, ptr %v29, i64 %t12
  %t14 = load i32, ptr %t13, align 4
  %t15 = sext i32 1 to i64
  %t16 = mul i64 %t15, 4
  %t17 = getelementptr inbounds i8, ptr %v29, i64 %t16
  %t18 = load i32, ptr %t17, align 4
  %t19 = mul nsw i32 %t14, %t18
  store i32 %t19, ptr %m3, align 4
  %t20 = getelementptr inbounds i8, ptr %m3, i64 4
  %t21 = load i32, ptr %v18, align 4
  store i32 %t21, ptr %v32, align 4
  %t22 = load i32, ptr %v32, align 4
  %t23 = mul nsw i32 %t22, 3
  store i32 %t23, ptr %v31, align 4
  %t24 = load i32, ptr %v31, align 4
  store i32 %t24, ptr %t20, align 4
  %t25 = call i32 @"lambda.2"(ptr %m3)
  store i32 %t25, ptr %v27, align 4
  %t26 = call i32 @"lambda.0"(ptr %v20)
  %t27 = mul nsw i32 %t26, 10000
  %t28 = load i32, ptr %v23, align 4
  %t29 = mul nsw i32 %t28, 100
  %t30 = add nsw i32 %t27, %t29
  %t31 = load i32, ptr %v27, align 4
  %t32 = add nsw i32 %t30, %t31
  ret i32 %t32
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?from@@YAHH@Z"(i32 7)
  ret i32 %t0
}

define linkonce_odr dso_local ptr @"??0L@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v14, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0L@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??1L@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1L@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?get@L@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?get@L@@QEAAHXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

