target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?sized@@3PAHA" = dso_local global [20 x i32] zeroinitializer, align 16

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v29 = alloca [24 x i8], align 4
  %v30 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v29, i8 0, i64 24, i1 false)
  %t0 = call ptr @"??AGrid@@QEAAAEAHHH@Z"(ptr %v29, i32 0, i32 1)
  store i32 4, ptr %t0, align 4
  store ptr %v29, ptr %v30, align 8
  %t1 = call ptr @"??AGrid@@QEAAAEAHHH@Z"(ptr %v29, i32 0, i32 1)
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %v30, align 8
  %t4 = call i32 @"??AGrid@@QEBAHHH@Z"(ptr %t3, i32 0, i32 1)
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t2, %t5
  %t7 = load ptr, ptr %v30, align 8
  %t8 = call i32 @"??AGrid@@QEBAHXZ"(ptr %t7)
  %t9 = mul nsw i32 %t8, 1000
  %t10 = add nsw i32 %t6, %t9
  %t11 = load ptr, ptr %v30, align 8
  %t12 = call i32 @"??$?AHH@Grid@@QEBAHDHH@Z"(ptr %t11, i8 97, i32 1, i32 2)
  %t13 = mul nsw i32 %t12, 10000
  %t14 = add nsw i32 %t10, %t13
  %t15 = udiv i64 80, 4
  %t16 = trunc i64 %t15 to i32
  %t17 = mul nsw i32 %t16, 1000000
  %t18 = add nsw i32 %t14, %t17
  ret i32 %t18
}

define linkonce_odr dso_local ptr @"??AGrid@@QEAAAEAHHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  store i32 %a1, ptr %v15, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v14, align 4
  %t2 = mul nsw i32 %t1, 3
  %t3 = load i32, ptr %v15, align 4
  %t4 = add nsw i32 %t2, %t3
  %t5 = sext i32 %t4 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %t0, i64 %t6
  ret ptr %t7
}

$"??AGrid@@QEAAAEAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??AGrid@@QEBAHHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca i32, align 4
  %v18 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v17, align 4
  store i32 %a1, ptr %v18, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v17, align 4
  %t2 = mul nsw i32 %t1, 3
  %t3 = load i32, ptr %v18, align 4
  %t4 = add nsw i32 %t2, %t3
  %t5 = sext i32 %t4 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %t0, i64 %t6
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t8, 100
  ret i32 %t9
}

$"??AGrid@@QEBAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??AGrid@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 7
}

$"??AGrid@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$?AHH@Grid@@QEBAHDHH@Z"(ptr %this, i8 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca i8, align 1
  %v32 = alloca i32, align 4
  %v33 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v22, align 1
  store i32 %a1, ptr %v32, align 4
  store i32 %a2, ptr %v33, align 4
  %t0 = load i8, ptr %v22, align 1
  %t1 = load i32, ptr %v32, align 4
  %t2 = add nsw i32 0, %t1
  %t3 = load i32, ptr %v33, align 4
  %t4 = add nsw i32 %t2, %t3
  %t5 = sext i8 %t0 to i32
  %t6 = add nsw i32 %t5, %t4
  ret i32 %t6
}

$"??$?AHH@Grid@@QEBAHDHH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

