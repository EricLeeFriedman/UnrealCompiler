target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v43 = alloca [4 x i8], align 4
  %v44 = alloca [4 x i8], align 4
  %v45 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v43, i8 0, i64 4, i1 false)
  store i32 3, ptr %v43, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v44, i8 0, i64 4, i1 false)
  store i32 4, ptr %v44, align 4
  call void @"??$add@UV@@@P@@QEAAXAEBUV@@H@Z"(ptr %v43, ptr %v44, i32 5)
  store i32 0, ptr %v45, align 4
  call void @"??$add@UV@@@P@@SAXAEBUV@@HHPEAH@Z"(ptr %v44, i32 1, i32 2, ptr %v45)
  %t0 = load i32, ptr %v43, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v45, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define linkonce_odr dso_local void @"??$add@UV@@@P@@QEAAXAEBUV@@H@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  %v28 = alloca i32, align 4
  %v31 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v27, align 8
  store i32 %a1, ptr %v28, align 4
  store i32 0, ptr %v31, align 4
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load i32, ptr %v28, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  call void @"??$add@UV@@@P@@SAXAEBUV@@HHPEAH@Z"(ptr %t0, i32 %t1, i32 %t3, ptr %v31)
  %t4 = load i32, ptr %v31, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  store i32 %t4, ptr %t5, align 4
  ret void
}

$"??$add@UV@@@P@@QEAAXAEBUV@@H@Z" = comdat any

define linkonce_odr dso_local void @"??$add@UV@@@P@@SAXAEBUV@@HHPEAH@Z"(ptr %a0, i32 %a1, i32 %a2, ptr %a3) comdat {
L0:
  %v33 = alloca ptr, align 8
  %v34 = alloca i32, align 4
  %v35 = alloca i32, align 4
  %v36 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  store i32 %a1, ptr %v34, align 4
  store i32 %a2, ptr %v35, align 4
  store ptr %a3, ptr %v36, align 8
  %t0 = load ptr, ptr %v33, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v34, align 4
  %t3 = load i32, ptr %v35, align 4
  %t4 = mul nsw i32 %t2, %t3
  %t5 = add nsw i32 %t1, %t4
  %t6 = load ptr, ptr %v36, align 8
  store i32 %t5, ptr %t6, align 4
  ret void
}

$"??$add@UV@@@P@@SAXAEBUV@@HHPEAH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

