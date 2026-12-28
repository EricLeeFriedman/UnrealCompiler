target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?live@@3HA" = dso_local global i32 0, align 4

define dso_local void @"?make@@YA?AUW@@PEAH@Z"(ptr sret([8 x i8]) align 8 %ret, ptr %a0) {
L0:
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %v30, align 8
  %t1 = call ptr @"??0W@@QEAA@PEAH@Z"(ptr %ret, ptr %t0)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %v33 = alloca i32, align 4
  %v34 = alloca [16 x i8], align 8
  %v35 = alloca [16 x i8], align 8
  %v36 = alloca i32, align 4
  %v37 = alloca [16 x i8], align 8
  %v38 = alloca [16 x i8], align 8
  store i32 5, ptr %v33, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  %t0 = call ptr @"??0W@@QEAA@PEAH@Z"(ptr %m1, ptr %v33)
  store ptr %m1, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = call ptr @"??0Item@@QEAA@AEBUItemData@@@Z"(ptr %v34, ptr %m0)
  call void @"??1W@@QEAA@XZ"(ptr %m1)
  call void @llvm.memset.p0.i64(ptr align 8 %m2, i8 0, i64 16, i1 false)
  call void @"?make@@YA?AUW@@PEAH@Z"(ptr sret([8 x i8]) align 8 %m3, ptr %v33)
  store ptr %m3, ptr %m2, align 8
  %t3 = getelementptr inbounds i8, ptr %m2, i64 8
  store i32 4, ptr %t3, align 4
  %t4 = call ptr @"??0Item@@QEAA@AEBUItemData@@@Z"(ptr %v35, ptr %m2)
  call void @"??1W@@QEAA@XZ"(ptr %m3)
  store i32 0, ptr %v36, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v37, i8 0, i64 16, i1 false)
  %t5 = call ptr @"??0W@@QEAA@PEAH@Z"(ptr %m4, ptr %v33)
  store ptr %m4, ptr %v37, align 8
  %t6 = getelementptr inbounds i8, ptr %v37, i64 8
  store i32 7, ptr %t6, align 4
  %t7 = load i32, ptr @"?live@@3HA", align 4
  store i32 %t7, ptr %v36, align 4
  %t8 = call ptr @"??0Item@@QEAA@AEBUItemData@@@Z"(ptr %v38, ptr %v37)
  %t9 = getelementptr inbounds i8, ptr %v38, i64 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = mul nsw i32 %t10, 10
  %t12 = load i32, ptr %v36, align 4
  %t13 = add nsw i32 %t12, %t11
  store i32 %t13, ptr %v36, align 4
  call void @"??1W@@QEAA@XZ"(ptr %m4)
  %t14 = load ptr, ptr %v34, align 8
  %t15 = load i32, ptr %t14, align 4
  %t16 = getelementptr inbounds i8, ptr %v34, i64 8
  %t17 = load i32, ptr %t16, align 4
  %t18 = mul nsw i32 %t17, 10
  %t19 = add nsw i32 %t15, %t18
  %t20 = getelementptr inbounds i8, ptr %v35, i64 8
  %t21 = load i32, ptr %t20, align 4
  %t22 = mul nsw i32 %t21, 1000
  %t23 = add nsw i32 %t19, %t22
  %t24 = load i32, ptr %v36, align 4
  %t25 = mul nsw i32 %t24, 100000
  %t26 = add nsw i32 %t23, %t25
  %t27 = load i32, ptr @"?live@@3HA", align 4
  %t28 = mul nsw i32 %t27, 100000000
  %t29 = add nsw i32 %t26, %t28
  ret i32 %t29
}

define linkonce_odr dso_local ptr @"??0W@@QEAA@PEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v15, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load i32, ptr @"?live@@3HA", align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?live@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0W@@QEAA@PEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Item@@QEAA@AEBUItemData@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v28, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = load ptr, ptr %t3, align 8
  store ptr %t4, ptr %t1, align 8
  %t5 = getelementptr inbounds i8, ptr %t1, i64 8
  %t6 = load ptr, ptr %v28, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = load i32, ptr @"?live@@3HA", align 4
  %t10 = mul nsw i32 %t9, 100
  %t11 = add nsw i32 %t8, %t10
  store i32 %t11, ptr %t5, align 4
  %t12 = load ptr, ptr %this.addr, align 8
  ret ptr %t12
}

$"??0Item@@QEAA@AEBUItemData@@@Z" = comdat any

define linkonce_odr dso_local void @"??1W@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?live@@3HA", align 4
  %t1 = add nsw i32 %t0, -1
  store i32 %t1, ptr @"?live@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1W@@QEAA@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

