target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?FOV@@3MB" = comdat any

@"?FOV@@3MB" = linkonce_odr dso_local constant float 0x4056800000000000, comdat, align 4

$"?Count@@3HB" = comdat any

@"?Count@@3HB" = linkonce_odr dso_local constant i32 4, comdat, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v29 = alloca [40 x i8], align 8
  %t0 = call ptr @"??0Box@@QEAA@H@Z"(ptr %v29, i32 0)
  %t1 = load float, ptr @"?FOV@@3MB", align 4
  %t2 = fptosi float %t1 to i32
  %t3 = mul nsw i32 4, 1000
  %t4 = add nsw i32 %t2, %t3
  %t5 = getelementptr inbounds i8, ptr %v29, i64 32
  %t6 = load i8, ptr %t5, align 1
  %t7 = zext i8 %t6 to i32
  %t8 = add nsw i32 %t4, %t7
  %t9 = getelementptr inbounds i8, ptr %v29, i64 33
  %t10 = sext i32 3 to i64
  %t11 = getelementptr inbounds i8, ptr %t9, i64 %t10
  %t12 = load i8, ptr %t11, align 1
  %t13 = zext i8 %t12 to i32
  %t14 = mul nsw i32 %t13, 10
  %t15 = add nsw i32 %t8, %t14
  %t16 = getelementptr inbounds i8, ptr %v29, i64 16
  %t17 = getelementptr inbounds i8, ptr %t16, i64 8
  %t18 = load double, ptr %t17, align 8
  %t19 = fptosi double %t18 to i32
  %t20 = add nsw i32 %t15, %t19
  ret i32 %t20
}

define linkonce_odr dso_local ptr @"??0Box@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v24, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = sitofp i32 0 to double
  %t3 = call ptr @"??0Vec@@QEAA@NH@Z"(ptr %t1, double %t2, i32 0)
  %t4 = getelementptr inbounds i8, ptr %t1, i64 16
  %t5 = sitofp i32 0 to double
  %t6 = call ptr @"??0Vec@@QEAA@NH@Z"(ptr %t4, double %t5, i32 0)
  %t7 = getelementptr inbounds i8, ptr %t1, i64 32
  %t8 = trunc i32 0 to i8
  store i8 %t8, ptr %t7, align 1
  %t9 = getelementptr inbounds i8, ptr %t1, i64 33
  call void @llvm.memset.p0.i64(ptr align 1 %t9, i8 0, i64 7, i1 false)
  %t10 = load ptr, ptr %this.addr, align 8
  ret ptr %t10
}

$"??0Box@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Vec@@QEAA@NH@Z"(ptr %this, double %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca double, align 8
  %v16 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v15, align 8
  store i32 %a1, ptr %v16, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load double, ptr %v15, align 8
  store double %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load double, ptr %v15, align 8
  store double %t4, ptr %t3, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Vec@@QEAA@NH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

