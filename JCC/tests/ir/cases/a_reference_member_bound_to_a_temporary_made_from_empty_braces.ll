target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Log@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?g@@YAHAEBUF@@H@Z"(ptr %a0, i32 %a1) {
L0:
  %m0 = alloca [24 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %v26 = alloca ptr, align 8
  %v27 = alloca i32, align 4
  store ptr %a0, ptr %v26, align 8
  store i32 %a1, ptr %v27, align 4
  %t0 = load ptr, ptr %v26, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 24, i1 false)
  %t1 = load i32, ptr %v27, align 4
  store i32 %t1, ptr %m0, align 4
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  %t3 = call ptr @"??0Opt@@QEAA@XZ"(ptr %m1)
  store ptr %m1, ptr %t2, align 8
  %t4 = getelementptr inbounds i8, ptr %m0, i64 16
  store i32 3, ptr %t4, align 4
  %t5 = call i32 @"??RF@@QEBAH$$QEAUP@@@Z"(ptr %t0, ptr %m0)
  call void @"??1Opt@@QEAA@XZ"(ptr %m1)
  ret i32 %t5
}

define dso_local i32 @"?h@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v29 = alloca i32, align 4
  %v31 = alloca i32, align 4
  %v32 = alloca [24 x i8], align 8
  store i32 %a0, ptr %v29, align 4
  store i32 0, ptr %v31, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v32, i8 0, i64 24, i1 false)
  %t0 = load i32, ptr %v29, align 4
  store i32 %t0, ptr %v32, align 4
  %t1 = getelementptr inbounds i8, ptr %v32, i64 8
  %t2 = call ptr @"??0Opt@@QEAA@XZ"(ptr %m0)
  store ptr %m0, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %v32, i64 16
  store i32 2, ptr %t3, align 4
  %t4 = load i32, ptr @"?Log@@3HA", align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t5, 9
  store i32 %t6, ptr @"?Log@@3HA", align 4
  %t7 = getelementptr inbounds i8, ptr %v32, i64 8
  %t8 = load ptr, ptr %t7, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = getelementptr inbounds i8, ptr %v32, i64 16
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t9, %t11
  store i32 %t12, ptr %v31, align 4
  call void @"??1Opt@@QEAA@XZ"(ptr %m0)
  %t13 = load i32, ptr %v31, align 4
  ret i32 %t13
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v34 = alloca [1 x i8], align 1
  %v35 = alloca i32, align 4
  %v36 = alloca i32, align 4
  %v37 = alloca i32, align 4
  %t0 = call i32 @"?g@@YAHAEBUF@@H@Z"(ptr %v34, i32 5)
  store i32 %t0, ptr %v35, align 4
  %t1 = load i32, ptr @"?Log@@3HA", align 4
  store i32 %t1, ptr %v36, align 4
  %t2 = call i32 @"?h@@YAHH@Z"(i32 1)
  store i32 %t2, ptr %v37, align 4
  %t3 = load i32, ptr %v35, align 4
  %t4 = load i32, ptr %v36, align 4
  %t5 = mul nsw i32 %t4, 1000
  %t6 = add nsw i32 %t3, %t5
  %t7 = load i32, ptr %v37, align 4
  %t8 = mul nsw i32 %t7, 100000
  %t9 = add nsw i32 %t6, %t8
  %t10 = load i32, ptr @"?Log@@3HA", align 4
  %t11 = srem i32 %t10, 1000
  %t12 = mul nsw i32 %t11, 1000000
  %t13 = add nsw i32 %t9, %t12
  ret i32 %t13
}

define linkonce_odr dso_local ptr @"??0Opt@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 4, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Opt@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"??RF@@QEBAH$$QEAUP@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load i32, ptr @"?Log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr @"?Log@@3HA", align 4
  %t3 = load ptr, ptr %v24, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = load ptr, ptr %v24, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = load ptr, ptr %t6, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul nsw i32 %t8, 10
  %t10 = add nsw i32 %t4, %t9
  %t11 = load ptr, ptr %v24, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 16
  %t13 = load i32, ptr %t12, align 4
  %t14 = mul nsw i32 %t13, 100
  %t15 = add nsw i32 %t10, %t14
  ret i32 %t15
}

$"??RF@@QEBAH$$QEAUP@@@Z" = comdat any

define linkonce_odr dso_local void @"??1Opt@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?Log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr @"?Log@@3HA", align 4
  br label %L1
L1:
  %t5 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Opt@@QEAA@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

