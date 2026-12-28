target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?twice@@YAHH@Z"(i32 %a0) {
L0:
  %v49 = alloca i32, align 4
  store i32 %a0, ptr %v49, align 4
  %t0 = load i32, ptr %v49, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [8 x i8], align 8
  %v52 = alloca [4 x i8], align 4
  %v53 = alloca [8 x i8], align 8
  %v55 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v52, i8 0, i64 4, i1 false)
  store i32 1, ptr %v52, align 4
  store ptr @"?add@W@@QEAAXAEBH@Z", ptr %m0, align 8
  %t0 = call ptr @"??0?$Bound@P8W@@EAAXAEBH@Z@@QEAA@$$QEAP8W@@EAAXAEBH@Z@Z"(ptr %v53, ptr %m0)
  %t1 = load ptr, ptr %v53, align 8
  store i32 4, ptr %m1, align 4
  call void %t1(ptr %v52, ptr %m1)
  store ptr @"?twice@@YAHH@Z", ptr %v55, align 8
  %t2 = load i32, ptr %v52, align 4
  store ptr @"?add@W@@QEAAXAEBH@Z", ptr %m2, align 8
  %t3 = call i32 @"??$is_set@P8W@@EAAXAEBH@Z@@YAH$$QEAP8W@@EAAXAEBH@Z@Z"(ptr %m2)
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t2, %t4
  %t6 = load ptr, ptr %v55, align 8
  %t7 = call i32 %t6(i32 50)
  %t8 = add nsw i32 %t5, %t7
  ret i32 %t8
}

define linkonce_odr dso_local void @"?add@W@@QEAAXAEBH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %v29, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, %t1
  store i32 %t4, ptr %t2, align 4
  ret void
}

$"?add@W@@QEAAXAEBH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Bound@P8W@@EAAXAEBH@Z@@QEAA@$$QEAP8W@@EAAXAEBH@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v42, align 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = call ptr @"??0Holder@@QEAA@P8W@@EAAXAEBH@Z@Z"(ptr %t0, ptr %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$Bound@P8W@@EAAXAEBH@Z@@QEAA@$$QEAP8W@@EAAXAEBH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$is_set@P8W@@EAAXAEBH@Z@@YAH$$QEAP8W@@EAAXAEBH@Z@Z"(ptr %a0) comdat {
L0:
  %v45 = alloca ptr, align 8
  %v48 = alloca ptr, align 8
  store ptr %a0, ptr %v45, align 8
  %t0 = load ptr, ptr %v45, align 8
  store ptr %t0, ptr %v48, align 8
  %t1 = load ptr, ptr %v48, align 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = icmp ne ptr %t2, null
  %t4 = zext i1 %t3 to i32
  ret i32 %t4
}

$"??$is_set@P8W@@EAAXAEBH@Z@@YAH$$QEAP8W@@EAAXAEBH@Z@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Holder@@QEAA@P8W@@EAAXAEBH@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v36, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v36, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Holder@@QEAA@P8W@@EAAXAEBH@Z@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

