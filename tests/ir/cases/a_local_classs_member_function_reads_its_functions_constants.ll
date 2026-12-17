target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v20 = alloca i32, align 4
  store i32 %a0, ptr %v20, align 4
  %t0 = load i32, ptr %v20, align 4
  %t1 = mul nsw i32 %t0, 1729
  ret i32 %t1
}

define dso_local i32 @"?f@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v11 = alloca i32, align 4
  %v13 = alloca i32, align 4
  %v14 = alloca i32, align 4
  %v19 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v11, align 4
  store i32 1729, ptr %v13, align 4
  store i32 5, ptr %v14, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v19, ptr align 1 %m0, i64 1, i1 false)
  %t0 = load i32, ptr %v11, align 4
  %t1 = call i32 @"?g@S@?1??f@@YAHH@Z@QEBAHH@Z"(ptr %m1, i32 %t0)
  %t2 = load i32, ptr %v11, align 4
  %t3 = call i32 @"lambda.0"(ptr %v19, i32 %t2)
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?f@@YAHH@Z"(i32 1)
  %t1 = sub nsw i32 0, 1
  %t2 = call i32 @"?f@@YAHH@Z"(i32 %t1)
  %t3 = sub nsw i32 %t0, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"?g@S@?1??f@@YAHH@Z@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v17, align 4
  %t0 = load i32, ptr %v17, align 4
  %t1 = icmp sgt i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = add nsw i32 1729, 5
  br label %L3
L2:
  %t3 = sub nsw i32 1729, 5
  br label %L3
L3:
  %t4 = phi i32 [ %t2, %L1 ], [ %t3, %L2 ]
  ret i32 %t4
}

$"?g@S@?1??f@@YAHH@Z@QEBAHH@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

