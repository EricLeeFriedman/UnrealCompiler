target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v46 = alloca [1 x i8], align 1
  %v47 = alloca ptr, align 8
  store ptr %v46, ptr %v47, align 8
  %t0 = call i32 @"??$f@H@T@@QEGAAHH@Z"(ptr %v46, i32 0)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = load ptr, ptr %v47, align 8
  %t3 = call i32 @"??$f@H@T@@QEGBAHH@Z"(ptr %t2, i32 0)
  %t4 = mul nsw i32 %t3, 100
  %t5 = add nsw i32 %t1, %t4
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 1, i1 false)
  %t6 = call i32 @"??$f@H@T@@QEHAAHH@Z"(ptr %m0, i32 0)
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t5, %t7
  ret i32 %t8
}

define linkonce_odr dso_local i32 @"??$f@H@T@@QEGAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  ret i32 1
}

$"??$f@H@T@@QEGAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@H@T@@QEGBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v18, align 4
  ret i32 2
}

$"??$f@H@T@@QEGBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@H@T@@QEHAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v30, align 4
  ret i32 5
}

$"??$f@H@T@@QEHAAHH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

