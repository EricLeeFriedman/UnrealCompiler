target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i64 @"?take@@YA_K_K@Z"(i64 %a0) {
L0:
  %v26 = alloca i64, align 8
  store i64 %a0, ptr %v26, align 8
  %t0 = load i64, ptr %v26, align 8
  ret i64 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v29 = alloca [1 x i8], align 1
  %v30 = alloca i32, align 4
  %v31 = alloca [4 x i8], align 4
  %v32 = alloca i32, align 4
  %v33 = alloca [4 x i8], align 4
  %v34 = alloca ptr, align 8
  %t0 = call i32 @"??BRank@@QEBA@XZ"(ptr %v29)
  store i32 %t0, ptr %v30, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v31, i8 0, i64 4, i1 false)
  store i32 7, ptr %v31, align 4
  %t1 = call i32 @"??BPlain@@QEBA@XZ"(ptr %v31)
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %v32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v33, i8 0, i64 4, i1 false)
  store i32 11, ptr %v33, align 4
  %t3 = call ptr @"??BRef@@QEBA@XZ"(ptr %v33)
  store ptr %t3, ptr %v34, align 8
  %t4 = call i64 @"??BRank@@QEBA_KXZ"(ptr %v29)
  %t5 = call i64 @"?take@@YA_K_K@Z"(i64 %t4)
  %t6 = trunc i64 %t5 to i32
  %t7 = load i32, ptr %v30, align 4
  %t8 = mul nsw i32 %t7, 10
  %t9 = add nsw i32 %t6, %t8
  %t10 = load i32, ptr %v32, align 4
  %t11 = mul nsw i32 %t10, 100
  %t12 = add nsw i32 %t9, %t11
  %t13 = load ptr, ptr %v34, align 8
  %t14 = load i32, ptr %t13, align 4
  %t15 = mul nsw i32 %t14, 10000
  %t16 = add nsw i32 %t12, %t15
  ret i32 %t16
}

define linkonce_odr dso_local i32 @"??BRank@@QEBA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 3
}

$"??BRank@@QEBA@XZ" = comdat any

define linkonce_odr dso_local i32 @"??BPlain@@QEBA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

$"??BPlain@@QEBA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??BRef@@QEBA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??BRef@@QEBA@XZ" = comdat any

define linkonce_odr dso_local i64 @"??BRank@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sext i32 5 to i64
  ret i64 %t0
}

$"??BRank@@QEBA_KXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

