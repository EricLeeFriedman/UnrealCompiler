target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?print@@YAXAEAUOut@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %v65 = alloca ptr, align 8
  store ptr %a0, ptr %v65, align 8
  %t0 = call ptr @"??0Text@@QEAA@H@Z"(ptr %m0, i32 7)
  %t1 = load ptr, ptr %v65, align 8
  %t2 = call ptr @"??0Text@@QEAA@PEBD@Z"(ptr %m1, ptr @.str.0)
  %t3 = call ptr @"??6@YAAEAUOut@@AEAU0@AEBUText@@@Z"(ptr %t1, ptr %m1)
  %t4 = call ptr @"??0Text@@QEAA@H@Z"(ptr %m2, i32 40)
  %t5 = call ptr @"??6@YAAEAUOut@@AEAU0@AEBUText@@@Z"(ptr %t3, ptr %m2)
  %t6 = call ptr @"?number@@YAAEAUOut@@AEAU1@AEBUText@@@Z"(ptr %t5, ptr %m0)
  %t7 = call ptr @"??0Text@@QEAA@PEBD@Z"(ptr %m3, ptr @.str.1)
  %t8 = call ptr @"??6@YAAEAUOut@@AEAU0@AEBUText@@@Z"(ptr %t6, ptr %m3)
  ret void
}

define dso_local ptr @"??6@YAAEAUOut@@AEAU0@AEBUText@@@Z"(ptr %a0, ptr %a1) {
L0:
  %v70 = alloca ptr, align 8
  %v71 = alloca ptr, align 8
  store ptr %a0, ptr %v70, align 8
  store ptr %a1, ptr %v71, align 8
  %t0 = load ptr, ptr %v70, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  %t3 = load ptr, ptr %v71, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t2, %t5
  %t7 = load ptr, ptr %v70, align 8
  store i32 %t6, ptr %t7, align 4
  %t8 = load ptr, ptr %v70, align 8
  ret ptr %t8
}

define dso_local ptr @"?number@@YAAEAUOut@@AEAU1@AEBUText@@@Z"(ptr %a0, ptr %a1) {
L0:
  %v73 = alloca ptr, align 8
  %v74 = alloca ptr, align 8
  store ptr %a0, ptr %v73, align 8
  store ptr %a1, ptr %v74, align 8
  %t0 = load ptr, ptr %v73, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 3
  %t3 = load ptr, ptr %v74, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t2, %t5
  %t7 = load ptr, ptr %v73, align 8
  store i32 %t6, ptr %t7, align 4
  %t8 = load ptr, ptr %v73, align 8
  ret ptr %t8
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v77 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v77, i8 0, i64 4, i1 false)
  store i32 1, ptr %v77, align 4
  call void @"?print@@YAXAEAUOut@@@Z"(ptr %v77)
  %t0 = load i32, ptr %v77, align 4
  ret i32 %t0
}

define linkonce_odr dso_local ptr @"??0Text@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v19, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr @.str.2, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %v19, align 4
  store i32 %t3, ptr %t2, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Text@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Text@@QEAA@PEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v15, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 1, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Text@@QEAA@PEBD@Z" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"x\00", align 1

@.str.1 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.2 = private unnamed_addr constant [1 x i8] c"\00", align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

