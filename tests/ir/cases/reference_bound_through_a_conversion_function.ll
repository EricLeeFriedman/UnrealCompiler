target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?g@@YAHAEBUD@@@Z"(ptr %a0) {
L0:
  %v38 = alloca ptr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %v38, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?g@@YAHAEBUN@@@Z"(ptr %a0) {
L0:
  %v40 = alloca ptr, align 8
  store ptr %a0, ptr %v40, align 8
  %t0 = load ptr, ptr %v40, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?traits@@YAHXZ"() {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 false to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v55 = alloca [4 x i8], align 4
  %v56 = alloca [8 x i8], align 8
  %v57 = alloca [4 x i8], align 4
  %v58 = alloca [8 x i8], align 8
  %v59 = alloca [8 x i8], align 8
  %v60 = alloca ptr, align 8
  %v61 = alloca ptr, align 8
  %t0 = call ptr @"??0B0@@QEAA@H@Z"(ptr %v55, i32 7)
  call void @llvm.memset.p0.i64(ptr align 8 %v56, i8 0, i64 8, i1 false)
  store ptr %v55, ptr %v56, align 8
  %t1 = call ptr @"??0N@@QEAA@XZ"(ptr %v57)
  call void @llvm.memset.p0.i64(ptr align 8 %v58, i8 0, i64 8, i1 false)
  store ptr %v57, ptr %v58, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v59, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v59, i8 0, i64 8, i1 false)
  store ptr %v55, ptr %v59, align 8
  %t2 = call ptr @"??B?$X@$$CBUD@@@@QEBAAEBUD@@XZ"(ptr %v56)
  store ptr %t2, ptr %v60, align 8
  %t3 = call ptr @"??B?$X@$$CBUD@@@@QEBAAEBUD@@XZ"(ptr %v59)
  store ptr %t3, ptr %v61, align 8
  %t4 = call ptr @"??B?$X@$$CBUD@@@@QEBAAEBUD@@XZ"(ptr %v56)
  %t5 = call i32 @"?g@@YAHAEBUD@@@Z"(ptr %t4)
  %t6 = call ptr @"??B?$X@$$CBUN@@@@QEBAAEBUN@@XZ"(ptr %v58)
  %t7 = call i32 @"?g@@YAHAEBUN@@@Z"(ptr %t6)
  %t8 = mul nsw i32 %t7, 10
  %t9 = add nsw i32 %t5, %t8
  %t10 = call ptr @"??B?$X@$$CBUD@@@@QEBAAEBUD@@XZ"(ptr %v59)
  %t11 = call i32 @"?g@@YAHAEBUD@@@Z"(ptr %t10)
  %t12 = add nsw i32 %t9, %t11
  %t13 = load ptr, ptr %v60, align 8
  %t14 = icmp eq ptr %t13, %v55
  %t15 = zext i1 %t14 to i32
  %t16 = mul nsw i32 %t15, 3
  %t17 = add nsw i32 %t12, %t16
  %t18 = load ptr, ptr %v61, align 8
  %t19 = icmp eq ptr %t18, %v55
  %t20 = zext i1 %t19 to i32
  %t21 = mul nsw i32 %t20, 5
  %t22 = add nsw i32 %t17, %t21
  %t23 = load ptr, ptr %v60, align 8
  %t24 = call i32 @"?f@F@@QEBAHAEBUB0@@@Z"(ptr %m0, ptr %t23)
  %t25 = add nsw i32 %t22, %t24
  %t26 = call i32 @"?traits@@YAHXZ"()
  %t27 = add nsw i32 %t25, %t26
  ret i32 %t27
}

define linkonce_odr dso_local ptr @"??0B0@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v17, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v17, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0B0@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0N@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 5, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0N@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??B?$X@$$CBUD@@@@QEBAAEBUD@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??B?$X@$$CBUD@@@@QEBAAEBUD@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??B?$X@$$CBUN@@@@QEBAAEBUN@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??B?$X@$$CBUN@@@@QEBAAEBUN@@XZ" = comdat any

define linkonce_odr dso_local i32 @"?f@F@@QEBAHAEBUB0@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v44, align 8
  %t0 = load ptr, ptr %v44, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

$"?f@F@@QEBAHAEBUB0@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

