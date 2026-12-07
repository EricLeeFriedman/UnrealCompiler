target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?take@@YAHU?$NN@PEAUM@@@@@Z"(i64 %a0) {
L0:
  %v65 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v65, align 8
  %t0 = call ptr @"??C?$NN@PEAUM@@@@QEBAPEAUM@@XZ"(ptr %v65)
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [8 x i8], align 8
  %m6 = alloca [8 x i8], align 8
  %v73 = alloca [4 x i8], align 4
  %v74 = alloca [8 x i8], align 8
  %v75 = alloca [8 x i8], align 8
  %v76 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v73, i8 0, i64 4, i1 false)
  store i32 7, ptr %v73, align 4
  store ptr %v73, ptr %m0, align 8
  %t0 = call ptr @"??$?0PEAUM@@@?$NN@PEAUM@@@@QEAA@$$QEAPEAUM@@@Z"(ptr %v74, ptr %m0)
  store ptr %v73, ptr %m1, align 8
  %t1 = call ptr @"??$?0PEAUM@@@?$NN@PEAUM@@@@QEAA@$$QEAPEAUM@@@Z"(ptr %v75, ptr %m1)
  store ptr %v73, ptr %m3, align 8
  %t2 = call ptr @"??$?0PEAUM@@@?$NN@PEAUM@@@@QEAA@$$QEAPEAUM@@@Z"(ptr %m2, ptr %m3)
  %t3 = load i64, ptr %m2, align 8
  %t4 = call ptr @"??0Lock@@QEAA@U?$NN@PEAUM@@@@@Z"(ptr %v76, i64 %t3)
  store ptr %v73, ptr %m5, align 8
  %t5 = call ptr @"??$?0PEAUM@@@?$NN@PEAUM@@@@QEAA@$$QEAPEAUM@@@Z"(ptr %m4, ptr %m5)
  %t6 = load i64, ptr %m4, align 8
  %t7 = call i32 @"?take@@YAHU?$NN@PEAUM@@@@@Z"(i64 %t6)
  %t8 = call ptr @"??C?$NN@PEAUM@@@@QEBAPEAUM@@XZ"(ptr %v74)
  %t9 = load i32, ptr %t8, align 4
  %t10 = mul nsw i32 %t9, 10
  %t11 = add nsw i32 %t7, %t10
  %t12 = call ptr @"??C?$NN@PEAUM@@@@QEBAPEAUM@@XZ"(ptr %v75)
  %t13 = load i32, ptr %t12, align 4
  %t14 = mul nsw i32 %t13, 100
  %t15 = add nsw i32 %t11, %t14
  %t16 = load ptr, ptr %v76, align 8
  %t17 = load i32, ptr %t16, align 4
  %t18 = mul nsw i32 %t17, 1000
  %t19 = add nsw i32 %t15, %t18
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m6, ptr align 8 %v74, i64 8, i1 false)
  %t20 = load i64, ptr %m6, align 8
  %t21 = call i32 @"?take@@YAHU?$NN@PEAUM@@@@@Z"(i64 %t20)
  %t22 = mul nsw i32 %t21, 10000
  %t23 = add nsw i32 %t19, %t22
  ret i32 %t23
}

define linkonce_odr dso_local ptr @"??C?$NN@PEAUM@@@@QEBAPEAUM@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??C?$NN@PEAUM@@@@QEBAPEAUM@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0PEAUM@@@?$NN@PEAUM@@@@QEAA@$$QEAPEAUM@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v78 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v78, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v78, align 8
  %t3 = load ptr, ptr %t2, align 8
  store ptr %t3, ptr %t1, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0PEAUM@@@?$NN@PEAUM@@@@QEAA@$$QEAPEAUM@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Lock@@QEAA@U?$NN@PEAUM@@@@@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v70 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v70, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"?get@?$NN@PEAUM@@@@QEBAPEAUM@@XZ"(ptr %v70)
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Lock@@QEAA@U?$NN@PEAUM@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?get@?$NN@PEAUM@@@@QEBAPEAUM@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?get@?$NN@PEAUM@@@@QEBAPEAUM@@XZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

