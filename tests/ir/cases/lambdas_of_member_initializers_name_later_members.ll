target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?last@@3HA" = dso_local global i32 1, align 4

@"?zero@@3HA" = dso_local global i32 100, align 4

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  ret i32 4
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca i32, align 4
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v25, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 20
  %t2 = load i32, ptr %t1, align 4
  %t3 = load i32, ptr %v25, align 4
  %t4 = mul nsw i32 %t2, %t3
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = call i32 @"?more@Held@@QEAAHXZ"(ptr %t5)
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define internal i32 @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %v20 = alloca i32, align 4
  store i32 %a0, ptr %v20, align 4
  %t0 = load i32, ptr %v20, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

define internal i32 @"lambda.4"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 4
  ret i32 %t3
}

define internal i32 @"lambda.3"(ptr %closure) {
L0:
  %m0 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v26 = alloca [8 x i8], align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v26, ptr align 8 %m0, i64 8, i1 false)
  %t1 = call i32 @"lambda.4"(ptr %v26)
  ret i32 %t1
}

define internal i32 @"lambda.5"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"?three@?$Sized@D@@QEAAHXZ"(ptr %t0)
  %t2 = mul nsw i32 %t1, 1
  ret i32 %t2
}

define internal i32 @"lambda.6"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"?three@?$Sized@N@@QEAAHXZ"(ptr %t0)
  %t2 = mul nsw i32 %t1, 8
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [8 x i8], align 8
  %v36 = alloca [32 x i8], align 8
  %v37 = alloca [8 x i8], align 4
  %v38 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v36, i8 0, i64 32, i1 false)
  %t0 = call i32 @"lambda.0"(ptr %m0)
  store i32 %t0, ptr %v36, align 4
  %t1 = getelementptr inbounds i8, ptr %v36, i64 4
  store ptr %v36, ptr %m1, align 8
  %t2 = call i32 @"lambda.1"(ptr %m1, i32 5)
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %v36, i64 8
  store ptr @"lambda.2.invoke", ptr %t3, align 8
  %t4 = getelementptr inbounds i8, ptr %v36, i64 16
  store i32 3, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %v36, i64 20
  store i32 0, ptr %t5, align 4
  %t6 = getelementptr inbounds i8, ptr %v36, i64 24
  store ptr %v36, ptr %m3, align 8
  %t7 = call i32 @"lambda.3"(ptr %m3)
  store i32 %t7, ptr %t6, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v37, i8 0, i64 8, i1 false)
  %t8 = getelementptr inbounds i8, ptr %v37, i64 4
  store ptr %v37, ptr %m4, align 8
  %t9 = call i32 @"lambda.5"(ptr %m4)
  store i32 %t9, ptr %t8, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v38, i8 0, i64 16, i1 false)
  %t10 = getelementptr inbounds i8, ptr %v38, i64 8
  store ptr %v38, ptr %m5, align 8
  %t11 = call i32 @"lambda.6"(ptr %m5)
  store i32 %t11, ptr %t10, align 4
  %t12 = load i32, ptr %v36, align 4
  %t13 = getelementptr inbounds i8, ptr %v36, i64 8
  %t14 = load ptr, ptr %t13, align 8
  %t15 = call i32 %t14(i32 4)
  %t16 = mul nsw i32 %t15, 10
  %t17 = add nsw i32 %t12, %t16
  %t18 = getelementptr inbounds i8, ptr %v36, i64 24
  %t19 = load i32, ptr %t18, align 4
  %t20 = mul nsw i32 %t19, 1000
  %t21 = add nsw i32 %t17, %t20
  %t22 = getelementptr inbounds i8, ptr %v37, i64 4
  %t23 = load i32, ptr %t22, align 4
  %t24 = mul nsw i32 %t23, 100000
  %t25 = add nsw i32 %t21, %t24
  %t26 = getelementptr inbounds i8, ptr %v38, i64 8
  %t27 = load i32, ptr %t26, align 4
  %t28 = mul nsw i32 %t27, 1000000
  %t29 = add nsw i32 %t25, %t28
  ret i32 %t29
}

define linkonce_odr dso_local i32 @"?more@Held@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 24
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 7, %t2
  ret i32 %t3
}

$"?more@Held@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?three@?$Sized@D@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 3
}

$"?three@?$Sized@D@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?three@?$Sized@N@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 3
}

$"?three@?$Sized@N@@QEAAHXZ" = comdat any

define internal i32 @"lambda.2.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.2"(ptr null, i32 %a0)
  ret i32 %r
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

