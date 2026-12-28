target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?log@@3HA" = dso_local global i32 0, align 4

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v39 = alloca i32, align 4
  store i32 %a0, ptr %v39, align 4
  %t0 = load i32, ptr %v39, align 4
  ret i32 %t0
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v38 = alloca ptr, align 8
  %v40 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v38, align 8
  store i32 %a0, ptr %v40, align 4
  %t0 = load i32, ptr %v40, align 4
  %t1 = mul nsw i32 %t0, 6
  %t2 = load ptr, ptr %v38, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %v37 = alloca [4 x i8], align 4
  %v38 = alloca i32, align 4
  store i32 3, ptr %v37, align 4
  %t0 = call i32 @"?start@Device@@QEAAH_N@Z"(ptr %v37, i1 zeroext true)
  %t1 = call i32 @"?start@Device@@QEAAH_N@Z"(ptr %v37, i1 zeroext false)
  %t2 = mul nsw i32 %t1, 2
  %t3 = add nsw i32 %t0, %t2
  store i32 %t3, ptr %v38, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t4 = load i8, ptr %m0, align 1
  %t5 = call i32 @"??$each@V<lambda_1>@?1??run@@YAHXZ@@@YAHV<lambda_1>@?1??run@@YAHXZ@@Z"(i8 %t4)
  %t6 = mul nsw i32 %t5, 5
  store ptr %v38, ptr %m3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m3, i64 8, i1 false)
  %t7 = load i64, ptr %m2, align 8
  %t8 = call i32 @"??$each@V<lambda_2>@?1??run@@YAHXZ@@@YAHV<lambda_2>@?1??run@@YAHXZ@@Z"(i64 %t7)
  %t9 = mul nsw i32 %t8, 7
  %t10 = add nsw i32 %t6, %t9
  %t11 = load i32, ptr %v38, align 4
  %t12 = add nsw i32 %t11, %t10
  store i32 %t12, ptr %v38, align 4
  %t13 = load i32, ptr %v38, align 4
  %t14 = mul nsw i32 %t13, 100
  %t15 = load i32, ptr @"?log@@3HA", align 4
  %t16 = add nsw i32 %t14, %t15
  ret i32 %t16
}

define internal void @"lambda.2"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 8
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v27, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = load ptr, ptr %v27, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t4, %t6
  store i32 %t7, ptr @"?log@@3HA", align 4
  ret void
}

define linkonce_odr dso_local i32 @"?start@Device@@QEAAH_N@Z"(ptr %this, i1 zeroext %a0) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v25 = alloca i8, align 1
  %v27 = alloca i32, align 4
  %v28 = alloca [24 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v25, align 1
  store i32 0, ptr %v27, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v27, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  store ptr %t2, ptr %m0, align 8
  %t3 = call ptr @"??0?$Guard@V<lambda_1>@?1??start@Device@@QEAAH_N@Z@@@QEAA@$$QEAV<lambda_1>@?1??start@Device@@QEAAH_N@Z@@Z"(ptr %v28, ptr %m0)
  store i32 2, ptr %v27, align 4
  %t4 = load i8, ptr %v25, align 1
  %t5 = trunc i8 %t4 to i1
  br i1 %t5, label %L1, label %L2
L1:
  call void @"??1?$Guard@V<lambda_1>@?1??start@Device@@QEAAH_N@Z@@@QEAA@XZ"(ptr %v28)
  ret i32 1
L2:
  call void @"?cancel@?$Guard@V<lambda_1>@?1??start@Device@@QEAAH_N@Z@@@QEAAXXZ"(ptr %v28)
  call void @"??1?$Guard@V<lambda_1>@?1??start@Device@@QEAAH_N@Z@@@QEAA@XZ"(ptr %v28)
  ret i32 0
}

$"?start@Device@@QEAAH_N@Z" = comdat any

define internal i32 @"lambda.3"(ptr %closure, i32 %a0) {
L0:
  %v30 = alloca ptr, align 8
  %v34 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v30, align 8
  store i32 %a0, ptr %v34, align 4
  %t0 = load ptr, ptr %v30, align 8
  %t1 = load i32, ptr %v34, align 4
  %t2 = call i32 @"lambda.0"(ptr %t0, i32 %t1)
  ret i32 %t2
}

define internal void @"lambda.4"(ptr %closure) {
L0:
  %v33 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  %t1 = call i32 @"lambda.3"(ptr %t0, i32 2)
  %t2 = load i32, ptr @"?log@@3HA", align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr @"?log@@3HA", align 4
  ret void
}

define linkonce_odr dso_local i32 @"??$each@V<lambda_1>@?1??run@@YAHXZ@@@YAHV<lambda_1>@?1??run@@YAHXZ@@Z"(i8 %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v30 = alloca [1 x i8], align 1
  %v33 = alloca [8 x i8], align 8
  %v35 = alloca [16 x i8], align 8
  store i8 %a0, ptr %v30, align 1
  store ptr %v30, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v33, ptr align 8 %m0, i64 8, i1 false)
  store ptr %v33, ptr %m1, align 8
  %t0 = call ptr @"??0?$Guard@V<lambda_2>@?1???$each@V<lambda_1>@?1??run@@YAHXZ@@@YAHV<lambda_1>@?1??run@@YAHXZ@@Z@@@QEAA@$$QEAV<lambda_2>@?1???$each@V<lambda_1>@?1??run@@YAHXZ@@@YAHV<lambda_1>@?1??run@@YAHXZ@@Z@@Z"(ptr %v35, ptr %m1)
  %t1 = call i32 @"lambda.3"(ptr %v33, i32 1)
  %t2 = icmp sgt i32 %t1, 5
  br i1 %t2, label %L1, label %L2
L1:
  call void @"?cancel@?$Guard@V<lambda_2>@?1???$each@V<lambda_1>@?1??run@@YAHXZ@@@YAHV<lambda_1>@?1??run@@YAHXZ@@Z@@@QEAAXXZ"(ptr %v35)
  br label %L2
L2:
  %t3 = call i32 @"lambda.3"(ptr %v33, i32 3)
  call void @"??1?$Guard@V<lambda_2>@?1???$each@V<lambda_1>@?1??run@@YAHXZ@@@YAHV<lambda_1>@?1??run@@YAHXZ@@Z@@@QEAA@XZ"(ptr %v35)
  ret i32 %t3
}

$"??$each@V<lambda_1>@?1??run@@YAHXZ@@@YAHV<lambda_1>@?1??run@@YAHXZ@@Z" = comdat any

define internal i32 @"lambda.5"(ptr %closure, i32 %a0) {
L0:
  %v30 = alloca ptr, align 8
  %v34 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v30, align 8
  store i32 %a0, ptr %v34, align 4
  %t0 = load ptr, ptr %v30, align 8
  %t1 = load i32, ptr %v34, align 4
  %t2 = call i32 @"lambda.1"(ptr %t0, i32 %t1)
  ret i32 %t2
}

define internal void @"lambda.6"(ptr %closure) {
L0:
  %v33 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  %t1 = call i32 @"lambda.5"(ptr %t0, i32 2)
  %t2 = load i32, ptr @"?log@@3HA", align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr @"?log@@3HA", align 4
  ret void
}

define linkonce_odr dso_local i32 @"??$each@V<lambda_2>@?1??run@@YAHXZ@@@YAHV<lambda_2>@?1??run@@YAHXZ@@Z"(i64 %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v30 = alloca [8 x i8], align 8
  %v33 = alloca [8 x i8], align 8
  %v35 = alloca [16 x i8], align 8
  store i64 %a0, ptr %v30, align 8
  store ptr %v30, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v33, ptr align 8 %m0, i64 8, i1 false)
  store ptr %v33, ptr %m1, align 8
  %t0 = call ptr @"??0?$Guard@V<lambda_2>@?1???$each@V<lambda_2>@?1??run@@YAHXZ@@@YAHV1?1??run@@YAHXZ@@Z@@@QEAA@$$QEAV<lambda_2>@?1???$each@V<lambda_2>@?1??run@@YAHXZ@@@YAHV1?1??run@@YAHXZ@@Z@@Z"(ptr %v35, ptr %m1)
  %t1 = call i32 @"lambda.5"(ptr %v33, i32 1)
  %t2 = icmp sgt i32 %t1, 5
  br i1 %t2, label %L1, label %L2
L1:
  call void @"?cancel@?$Guard@V<lambda_2>@?1???$each@V<lambda_2>@?1??run@@YAHXZ@@@YAHV1?1??run@@YAHXZ@@Z@@@QEAAXXZ"(ptr %v35)
  br label %L2
L2:
  %t3 = call i32 @"lambda.5"(ptr %v33, i32 3)
  call void @"??1?$Guard@V<lambda_2>@?1???$each@V<lambda_2>@?1??run@@YAHXZ@@@YAHV1?1??run@@YAHXZ@@Z@@@QEAA@XZ"(ptr %v35)
  ret i32 %t3
}

$"??$each@V<lambda_2>@?1??run@@YAHXZ@@@YAHV<lambda_2>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Guard@V<lambda_1>@?1??start@Device@@QEAAH_N@Z@@@QEAA@$$QEAV<lambda_1>@?1??start@Device@@QEAAH_N@Z@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v18, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t1, ptr align 1 %t2, i64 16, i1 false)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 16
  %t4 = zext i1 true to i8
  store i8 %t4, ptr %t3, align 1
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$Guard@V<lambda_1>@?1??start@Device@@QEAAH_N@Z@@@QEAA@$$QEAV<lambda_1>@?1??start@Device@@QEAAH_N@Z@@Z" = comdat any

define linkonce_odr dso_local void @"??1?$Guard@V<lambda_1>@?1??start@Device@@QEAAH_N@Z@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  %t2 = load i8, ptr %t1, align 1
  %t3 = trunc i8 %t2 to i1
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %this.addr, align 8
  call void @"lambda.2"(ptr %t4)
  br label %L3
L3:
  br label %L1
L1:
  %t5 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$Guard@V<lambda_1>@?1??start@Device@@QEAAH_N@Z@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"?cancel@?$Guard@V<lambda_1>@?1??start@Device@@QEAAH_N@Z@@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  %t2 = zext i1 false to i8
  store i8 %t2, ptr %t1, align 1
  ret void
}

$"?cancel@?$Guard@V<lambda_1>@?1??start@Device@@QEAAH_N@Z@@@QEAAXXZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Guard@V<lambda_2>@?1???$each@V<lambda_1>@?1??run@@YAHXZ@@@YAHV<lambda_1>@?1??run@@YAHXZ@@Z@@@QEAA@$$QEAV<lambda_2>@?1???$each@V<lambda_1>@?1??run@@YAHXZ@@@YAHV<lambda_1>@?1??run@@YAHXZ@@Z@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v18, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t1, ptr align 1 %t2, i64 8, i1 false)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = zext i1 true to i8
  store i8 %t4, ptr %t3, align 1
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$Guard@V<lambda_2>@?1???$each@V<lambda_1>@?1??run@@YAHXZ@@@YAHV<lambda_1>@?1??run@@YAHXZ@@Z@@@QEAA@$$QEAV<lambda_2>@?1???$each@V<lambda_1>@?1??run@@YAHXZ@@@YAHV<lambda_1>@?1??run@@YAHXZ@@Z@@Z" = comdat any

define linkonce_odr dso_local void @"?cancel@?$Guard@V<lambda_2>@?1???$each@V<lambda_1>@?1??run@@YAHXZ@@@YAHV<lambda_1>@?1??run@@YAHXZ@@Z@@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = zext i1 false to i8
  store i8 %t2, ptr %t1, align 1
  ret void
}

$"?cancel@?$Guard@V<lambda_2>@?1???$each@V<lambda_1>@?1??run@@YAHXZ@@@YAHV<lambda_1>@?1??run@@YAHXZ@@Z@@@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"??1?$Guard@V<lambda_2>@?1???$each@V<lambda_1>@?1??run@@YAHXZ@@@YAHV<lambda_1>@?1??run@@YAHXZ@@Z@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i8, ptr %t1, align 1
  %t3 = trunc i8 %t2 to i1
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %this.addr, align 8
  call void @"lambda.4"(ptr %t4)
  br label %L3
L3:
  br label %L1
L1:
  %t5 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$Guard@V<lambda_2>@?1???$each@V<lambda_1>@?1??run@@YAHXZ@@@YAHV<lambda_1>@?1??run@@YAHXZ@@Z@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Guard@V<lambda_2>@?1???$each@V<lambda_2>@?1??run@@YAHXZ@@@YAHV1?1??run@@YAHXZ@@Z@@@QEAA@$$QEAV<lambda_2>@?1???$each@V<lambda_2>@?1??run@@YAHXZ@@@YAHV1?1??run@@YAHXZ@@Z@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v18, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t1, ptr align 1 %t2, i64 8, i1 false)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = zext i1 true to i8
  store i8 %t4, ptr %t3, align 1
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$Guard@V<lambda_2>@?1???$each@V<lambda_2>@?1??run@@YAHXZ@@@YAHV1?1??run@@YAHXZ@@Z@@@QEAA@$$QEAV<lambda_2>@?1???$each@V<lambda_2>@?1??run@@YAHXZ@@@YAHV1?1??run@@YAHXZ@@Z@@Z" = comdat any

define linkonce_odr dso_local void @"?cancel@?$Guard@V<lambda_2>@?1???$each@V<lambda_2>@?1??run@@YAHXZ@@@YAHV1?1??run@@YAHXZ@@Z@@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = zext i1 false to i8
  store i8 %t2, ptr %t1, align 1
  ret void
}

$"?cancel@?$Guard@V<lambda_2>@?1???$each@V<lambda_2>@?1??run@@YAHXZ@@@YAHV1?1??run@@YAHXZ@@Z@@@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"??1?$Guard@V<lambda_2>@?1???$each@V<lambda_2>@?1??run@@YAHXZ@@@YAHV1?1??run@@YAHXZ@@Z@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i8, ptr %t1, align 1
  %t3 = trunc i8 %t2 to i1
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %this.addr, align 8
  call void @"lambda.6"(ptr %t4)
  br label %L3
L3:
  br label %L1
L1:
  %t5 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$Guard@V<lambda_2>@?1???$each@V<lambda_2>@?1??run@@YAHXZ@@@YAHV1?1??run@@YAHXZ@@Z@@@QEAA@XZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

