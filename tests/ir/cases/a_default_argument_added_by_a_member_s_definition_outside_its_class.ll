target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v29 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v29, i8 0, i64 4, i1 false)
  store i32 100, ptr %v29, align 4
  %t0 = call i32 @"?Create@Proxy@@SAHHH@Z"(i32 3, i32 9)
  %t1 = call i32 @"?Create@Proxy@@SAHHH@Z"(i32 2, i32 4)
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?Scaled@Proxy@@QEBAHHHH@Z"(ptr %v29, i32 1, i32 2, i32 5)
  %t5 = mul nsw i32 %t4, 1000
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?Scaled@Proxy@@QEBAHHHH@Z"(ptr %v29, i32 1, i32 3, i32 5)
  %t8 = mul nsw i32 %t7, 10000
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"?Create@Proxy@@SAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v21 = alloca i32, align 4
  %v22 = alloca i32, align 4
  store i32 %a0, ptr %v21, align 4
  store i32 %a1, ptr %v22, align 4
  %t0 = load i32, ptr %v21, align 4
  %t1 = load i32, ptr %v22, align 4
  %t2 = mul nsw i32 %t0, %t1
  ret i32 %t2
}

$"?Create@Proxy@@SAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?Scaled@Proxy@@QEBAHHHH@Z"(ptr %this, i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca i32, align 4
  %v25 = alloca i32, align 4
  %v26 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v24, align 4
  store i32 %a1, ptr %v25, align 4
  store i32 %a2, ptr %v26, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v24, align 4
  %t3 = load i32, ptr %v25, align 4
  %t4 = mul nsw i32 %t2, %t3
  %t5 = add nsw i32 %t1, %t4
  %t6 = load i32, ptr %v26, align 4
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

$"?Scaled@Proxy@@QEBAHHHH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

