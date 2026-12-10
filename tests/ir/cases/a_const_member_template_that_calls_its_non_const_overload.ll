target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v24 = alloca [4 x i8], align 4
  %v25 = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v24, i8 0, i64 4, i1 false)
  store i32 5, ptr %v24, align 4
  store ptr %v24, ptr %v25, align 8
  %t0 = call ptr @"??$Get@$00@S@@QEHAA$$QEA_PXZ"(ptr %v24)
  store ptr %t0, ptr %v26, align 8
  %t1 = load ptr, ptr %v25, align 8
  %t2 = call ptr @"??$Get@$0A@@S@@QEGBAAEB_PXZ"(ptr %t1)
  %t3 = load i32, ptr %t2, align 4
  %t4 = call ptr @"??$Get@$01@S@@QEGAAAEA_PXZ"(ptr %v24)
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t3, %t6
  %t8 = load ptr, ptr %v26, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = mul nsw i32 %t9, 100
  %t11 = add nsw i32 %t7, %t10
  ret i32 %t11
}

define linkonce_odr dso_local ptr @"??$Get@$00@S@@QEHAA$$QEA_PXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??$Get@$00@S@@QEGAAAEA_PXZ"(ptr %t0)
  ret ptr %t1
}

$"??$Get@$00@S@@QEHAA$$QEA_PXZ" = comdat any

define linkonce_odr dso_local ptr @"??$Get@$0A@@S@@QEGBAAEB_PXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??$Get@$0A@@S@@QEGAAAEA_PXZ"(ptr %t0)
  ret ptr %t1
}

$"??$Get@$0A@@S@@QEGBAAEB_PXZ" = comdat any

define linkonce_odr dso_local ptr @"??$Get@$01@S@@QEGAAAEA_PXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??$Get@$01@S@@QEGAAAEA_PXZ" = comdat any

define linkonce_odr dso_local ptr @"??$Get@$00@S@@QEGAAAEA_PXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??$Get@$00@S@@QEGAAAEA_PXZ" = comdat any

define linkonce_odr dso_local ptr @"??$Get@$0A@@S@@QEGAAAEA_PXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??$Get@$0A@@S@@QEGAAAEA_PXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

