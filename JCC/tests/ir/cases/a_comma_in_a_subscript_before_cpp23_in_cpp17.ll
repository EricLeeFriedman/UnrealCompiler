target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?arr@@3PAHA" = internal global [3 x i32] [i32 1, i32 2, i32 3], align 4

@"?seen@@3HA" = internal global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %v28 = alloca [1 x i8], align 1
  %v29 = alloca [1 x i8], align 1
  %t0 = call i32 @"??AC@@QEAAHH@Z"(ptr %v28, i32 1)
  %t1 = call i32 @"?note@@YAHH@Z"(i32 0)
  %t2 = call i32 @"?note@@YAHH@Z"(i32 2)
  %t3 = sext i32 %t2 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr @"?arr@@3PAHA", i64 %t4
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t0, %t6
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 1, ptr %m0, align 4
  %t8 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t8, align 4
  %t9 = load i64, ptr %m0, align 4
  %t10 = call i32 @"??AQ@@QEAAHUP@@@Z"(ptr %v29, i64 %t9)
  %t11 = add nsw i32 %t7, %t10
  %t12 = load i32, ptr @"?seen@@3HA", align 4
  %t13 = add nsw i32 %t11, %t12
  ret i32 %t13
}

define linkonce_odr dso_local i32 @"??AC@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v13 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v13, align 4
  %t0 = load i32, ptr %v13, align 4
  %t1 = mul nsw i32 %t0, 10
  ret i32 %t1
}

$"??AC@@QEAAHH@Z" = comdat any

define internal i32 @"?note@@YAHH@Z"(i32 %a0) {
L0:
  %v25 = alloca i32, align 4
  store i32 %a0, ptr %v25, align 4
  %t0 = load i32, ptr @"?seen@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v25, align 4
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr @"?seen@@3HA", align 4
  %t4 = load i32, ptr %v25, align 4
  ret i32 %t4
}

define linkonce_odr dso_local i32 @"??AQ@@QEAAHUP@@@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca [8 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v21, align 4
  %t0 = load i32, ptr %v21, align 4
  %t1 = mul nsw i32 %t0, 100
  %t2 = getelementptr inbounds i8, ptr %v21, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"??AQ@@QEAAHUP@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

