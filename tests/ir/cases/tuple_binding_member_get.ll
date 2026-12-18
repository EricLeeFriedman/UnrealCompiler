target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v37 = alloca [8 x i8], align 4
  %v38 = alloca [8 x i8], align 4
  %v39 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  store i32 3, ptr %v37, align 4
  %t0 = getelementptr inbounds i8, ptr %v37, i64 4
  store i32 4, ptr %t0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v38, ptr align 4 %v37, i64 8, i1 false)
  %t1 = call ptr @"??$get@$0A@@P@@QEAAAEA_PXZ"(ptr %v38)
  store ptr %t1, ptr %v39, align 8
  %t2 = call ptr @"??$get@$00@P@@QEAAAEA_PXZ"(ptr %v38)
  store ptr %t2, ptr %v40, align 8
  store ptr %v37, ptr %v41, align 8
  %t3 = load ptr, ptr %v41, align 8
  %t4 = call ptr @"??$get@$0A@@P@@QEAAAEA_PXZ"(ptr %t3)
  store ptr %t4, ptr %v42, align 8
  %t5 = load ptr, ptr %v41, align 8
  %t6 = call ptr @"??$get@$00@P@@QEAAAEA_PXZ"(ptr %t5)
  store ptr %t6, ptr %v43, align 8
  %t7 = load ptr, ptr %v42, align 8
  store i32 10, ptr %t7, align 4
  %t8 = load ptr, ptr %v39, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = mul nsw i32 %t9, 1000
  %t11 = load ptr, ptr %v40, align 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = mul nsw i32 %t12, 100
  %t14 = add nsw i32 %t10, %t13
  %t15 = load i32, ptr %v37, align 4
  %t16 = add nsw i32 %t14, %t15
  %t17 = load ptr, ptr %v43, align 8
  %t18 = load i32, ptr %t17, align 4
  %t19 = add nsw i32 %t16, %t18
  ret i32 %t19
}

define linkonce_odr dso_local ptr @"??$get@$0A@@P@@QEAAAEA_PXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??$get@$0A@@P@@QEAAAEA_PXZ" = comdat any

define linkonce_odr dso_local ptr @"??$get@$00@P@@QEAAAEA_PXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  ret ptr %t1
}

$"??$get@$00@P@@QEAAAEA_PXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

