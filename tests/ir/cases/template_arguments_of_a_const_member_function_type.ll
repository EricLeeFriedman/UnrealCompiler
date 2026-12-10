target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?pick@@YAH_NH@Z"(i1 zeroext %a0, i32 %a1) {
L0:
  %v31 = alloca i8, align 1
  %v32 = alloca i32, align 4
  %v34 = alloca [4 x i8], align 4
  %v35 = alloca [8 x i8], align 8
  %v36 = alloca [8 x i8], align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v31, align 1
  store i32 %a1, ptr %v32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v34, i8 0, i64 4, i1 false)
  store i32 10, ptr %v34, align 4
  %t1 = load i8, ptr %v31, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi ptr [ @"?a@I@@QEBAHH@Z", %L1 ], [ @"?b@I@@QEBAHH@Z", %L2 ]
  %t4 = call i64 @"??$make_mem_fn@$$A8@@EBAHH@ZUI@@@@YA?AU?$MemFn@$$A8@@EBAHH@ZUI@@@@P8I@@EBAHH@Z@Z"(ptr %t3)
  store i64 %t4, ptr %v35, align 8
  %t5 = call i64 @"??$make_mem_fn@$$A6AHH@ZUI@@@@YA?AU?$MemFn@$$A6AHH@ZUI@@@@P8I@@EAAHH@Z@Z"(ptr @"?c@I@@QEAAHH@Z")
  store i64 %t5, ptr %v36, align 8
  %t6 = load ptr, ptr %v35, align 8
  %t7 = load i32, ptr %v32, align 4
  %t8 = call i32 %t6(ptr %v34, i32 %t7)
  %t9 = load ptr, ptr %v36, align 8
  %t10 = load i32, ptr %v32, align 4
  %t11 = call i32 %t9(ptr %v34, i32 %t10)
  %t12 = add nsw i32 %t8, %t11
  ret i32 %t12
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?pick@@YAH_NH@Z"(i1 zeroext true, i32 2)
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"?pick@@YAH_NH@Z"(i1 zeroext false, i32 3)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"?a@I@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v25, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v25, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"?a@I@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?b@I@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v27, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v27, align 4
  %t3 = mul nsw i32 %t1, %t2
  ret i32 %t3
}

$"?b@I@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local i64 @"??$make_mem_fn@$$A8@@EBAHH@ZUI@@@@YA?AU?$MemFn@$$A8@@EBAHH@ZUI@@@@P8I@@EBAHH@Z@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v19 = alloca ptr, align 8
  store ptr %a0, ptr %v19, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v19, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = load i64, ptr %m0, align 8
  ret i64 %t1
}

$"??$make_mem_fn@$$A8@@EBAHH@ZUI@@@@YA?AU?$MemFn@$$A8@@EBAHH@ZUI@@@@P8I@@EBAHH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"?c@I@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v29, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v29, align 4
  %t3 = sub nsw i32 %t1, %t2
  ret i32 %t3
}

$"?c@I@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i64 @"??$make_mem_fn@$$A6AHH@ZUI@@@@YA?AU?$MemFn@$$A6AHH@ZUI@@@@P8I@@EAAHH@Z@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v19 = alloca ptr, align 8
  store ptr %a0, ptr %v19, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v19, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = load i64, ptr %m0, align 8
  ret i64 %t1
}

$"??$make_mem_fn@$$A6AHH@ZUI@@@@YA?AU?$MemFn@$$A6AHH@ZUI@@@@P8I@@EAAHH@Z@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

