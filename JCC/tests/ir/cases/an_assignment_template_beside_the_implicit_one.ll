target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v30 = alloca [4 x i8], align 4
  %v31 = alloca [4 x i8], align 4
  %v32 = alloca [4 x i8], align 4
  %v33 = alloca [4 x i8], align 4
  %v34 = alloca [4 x i8], align 4
  %v35 = alloca [4 x i8], align 4
  %v36 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0A@@QEAA@H@Z"(ptr %v30, i32 1)
  %t1 = call ptr @"??0A@@QEAA@H@Z"(ptr %v31, i32 2)
  %t2 = call ptr @"??$?4AEAUA@@@A@@QEAAAEAU0@AEAU0@@Z"(ptr %v30, ptr %v31)
  %t3 = call ptr @"??0A@@QEAA@H@Z"(ptr %v32, i32 3)
  %t4 = call ptr @"??0A@@QEAA@H@Z"(ptr %v33, i32 4)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v33, ptr align 4 %v32, i64 4, i1 false)
  %t5 = call ptr @"??0A@@QEAA@H@Z"(ptr %v34, i32 5)
  %t6 = call ptr @"??0A@@QEAA@H@Z"(ptr %m0, i32 6)
  %t7 = call ptr @"??$?4UA@@@A@@QEAAAEAU0@$$QEAU0@@Z"(ptr %v34, ptr %m0)
  call void @llvm.memset.p0.i64(ptr align 4 %v35, i8 0, i64 4, i1 false)
  store i32 1, ptr %v35, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v36, i8 0, i64 4, i1 false)
  store i32 2, ptr %v36, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v35, ptr align 4 %v36, i64 4, i1 false)
  %t8 = load i32, ptr %v30, align 4
  %t9 = load i32, ptr %v33, align 4
  %t10 = mul nsw i32 %t9, 1000
  %t11 = add nsw i32 %t8, %t10
  %t12 = load i32, ptr %v34, align 4
  %t13 = mul nsw i32 %t12, 100000
  %t14 = add nsw i32 %t11, %t13
  %t15 = load i32, ptr %v35, align 4
  %t16 = mul nsw i32 %t15, 10000000
  %t17 = add nsw i32 %t14, %t16
  ret i32 %t17
}

define linkonce_odr dso_local ptr @"??0A@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v14, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0A@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?4AEAUA@@@A@@QEAAAEAU0@AEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %v19, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 100
  %t3 = load ptr, ptr %this.addr, align 8
  store i32 %t2, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?4AEAUA@@@A@@QEAAAEAU0@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?4UA@@@A@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %v19, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 100
  %t3 = load ptr, ptr %this.addr, align 8
  store i32 %t2, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?4UA@@@A@@QEAAAEAU0@$$QEAU0@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

