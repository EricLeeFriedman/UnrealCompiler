target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v40 = alloca [8 x i8], align 8
  %v41 = alloca [8 x i8], align 8
  %v42 = alloca [4 x i8], align 4
  %t0 = call ptr @"??$?0URate@@@Facade@@QEAA@PEAURate@@H@Z"(ptr %v40, ptr null, i32 0)
  %t1 = call ptr @"??0Facade@@QEAA@P6AHAEBUP@@H@Z@Z"(ptr %v41, ptr @"?CreateOperator@?$Base@DURate@@@@SAHAEBUP@@H@Z")
  call void @llvm.memset.p0.i64(ptr align 4 %v42, i8 0, i64 4, i1 false)
  store i32 4, ptr %v42, align 4
  %t2 = load ptr, ptr %v40, align 8
  %t3 = call i32 %t2(ptr %v42, i32 1)
  %t4 = load ptr, ptr %v41, align 8
  %t5 = call i32 %t4(ptr %v42, i32 2)
  %t6 = mul nsw i32 %t5, 100
  %t7 = add nsw i32 %t3, %t6
  ret i32 %t7
}

define linkonce_odr dso_local ptr @"??$?0URate@@@Facade@@QEAA@PEAURate@@H@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  %v36 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v35, align 8
  store i32 %a1, ptr %v36, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0Facade@@QEAA@P6AHAEBUP@@H@Z@Z"(ptr %t0, ptr @"?CreateOperator@?$Base@DURate@@@@SAHAEBUP@@H@Z")
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0URate@@@Facade@@QEAA@PEAURate@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"?CreateOperator@?$Base@DURate@@@@SAHAEBUP@@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v19 = alloca ptr, align 8
  %v20 = alloca i32, align 4
  store ptr %a0, ptr %v19, align 8
  store i32 %a1, ptr %v20, align 4
  %t0 = load ptr, ptr %v19, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load i32, ptr %v20, align 4
  %t4 = add nsw i32 %t2, %t3
  %t5 = sext i32 %t4 to i64
  %t6 = add i64 %t5, 1
  %t7 = trunc i64 %t6 to i32
  ret i32 %t7
}

$"?CreateOperator@?$Base@DURate@@@@SAHAEBUP@@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Facade@@QEAA@P6AHAEBUP@@H@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v32, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Facade@@QEAA@P6AHAEBUP@@H@Z@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

