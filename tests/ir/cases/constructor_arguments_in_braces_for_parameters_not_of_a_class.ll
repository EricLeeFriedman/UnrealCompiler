target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [1 x i8], align 1
  %v30 = alloca [16 x i8], align 8
  %v31 = alloca [16 x i8], align 8
  %t0 = call ptr @"??0Name@@QEAA@PEBD@Z"(ptr %m0, ptr @.str.0)
  store i8 1, ptr %m1, align 1
  %t1 = call ptr @"??0Entry@@QEAA@AEBUName@@AEBW4Kind@@H@Z"(ptr %v30, ptr %m0, ptr %m1, i32 3)
  %t2 = call ptr @"??0Name@@QEAA@PEBD@Z"(ptr %m2, ptr @.str.1)
  store i8 2, ptr %m3, align 1
  %t3 = call ptr @"??0Entry@@QEAA@AEBUName@@AEBW4Kind@@H@Z"(ptr %v31, ptr %m2, ptr %m3, i32 0)
  %t4 = getelementptr inbounds i8, ptr %v30, i64 8
  %t5 = load i8, ptr %t4, align 1
  %t6 = zext i8 %t5 to i32
  %t7 = mul nsw i32 %t6, 100
  %t8 = getelementptr inbounds i8, ptr %v31, i64 8
  %t9 = load i8, ptr %t8, align 1
  %t10 = zext i8 %t9 to i32
  %t11 = mul nsw i32 %t10, 10
  %t12 = add nsw i32 %t7, %t11
  %t13 = getelementptr inbounds i8, ptr %v30, i64 12
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t12, %t14
  %t16 = getelementptr inbounds i8, ptr %v31, i64 12
  %t17 = load i32, ptr %t16, align 4
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

define linkonce_odr dso_local ptr @"??0Name@@QEAA@PEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v18, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Name@@QEAA@PEBD@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Entry@@QEAA@AEBUName@@AEBW4Kind@@H@Z"(ptr %this, ptr %a0, ptr %a1, i32 %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  %v27 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v25, align 8
  store ptr %a1, ptr %v26, align 8
  store i32 %a2, ptr %v27, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v25, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t1, ptr align 8 %t2, i64 8, i1 false)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load ptr, ptr %v26, align 8
  %t5 = load i8, ptr %t4, align 1
  store i8 %t5, ptr %t3, align 1
  %t6 = getelementptr inbounds i8, ptr %t1, i64 12
  %t7 = load i32, ptr %v27, align 4
  store i32 %t7, ptr %t6, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0Entry@@QEAA@AEBUName@@AEBW4Kind@@H@Z" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"a\00", align 1

@.str.1 = private unnamed_addr constant [2 x i8] c"b\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

