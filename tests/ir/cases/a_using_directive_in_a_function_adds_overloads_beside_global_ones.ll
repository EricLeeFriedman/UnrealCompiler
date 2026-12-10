target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?request@Encoder@@QEBAHW4Chroma@@W4Material@@@Z"(ptr %this, i8 %a0, i32 %a1) {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca i8, align 1
  %v35 = alloca i32, align 4
  %v38 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v34, align 1
  store i32 %a1, ptr %v35, align 4
  %t0 = load i8, ptr %v34, align 1
  %t1 = call i32 @"?components@Media@@YAHW4Chroma@@@Z"(i8 %t0)
  %t2 = icmp eq i32 %t1, 0
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = sub nsw i32 0, 1
  ret i32 %t3
L2:
  %t4 = call i32 @"?components@@YAHH@Z"(i32 5)
  store i32 %t4, ptr %v38, align 4
  %t5 = load i8, ptr %v34, align 1
  %t6 = call i32 @"?components@Media@@YAHW4Chroma@@@Z"(i8 %t5)
  %t7 = mul nsw i32 %t6, 10
  %t8 = load i32, ptr %v35, align 4
  %t9 = call i32 @"?components@@YAHW4Material@@@Z"(i32 %t8)
  %t10 = add nsw i32 %t7, %t9
  %t11 = load i32, ptr %v38, align 4
  %t12 = mul nsw i32 %t11, 1000
  %t13 = add nsw i32 %t10, %t12
  %t14 = call i32 @"?components@Media@@YAHJ@Z"(i32 5)
  %t15 = mul nsw i32 %t14, 100000
  %t16 = add nsw i32 %t13, %t15
  ret i32 %t16
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v41 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 1 %v41, i8 0, i64 1, i1 false)
  %t0 = call i32 @"?request@Encoder@@QEBAHW4Chroma@@W4Material@@@Z"(ptr %v41, i8 1, i32 1)
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"?components@Media@@YAHW4Chroma@@@Z"(i8 %a0) comdat {
L0:
  %v22 = alloca i8, align 1
  store i8 %a0, ptr %v22, align 1
  %t0 = load i8, ptr %v22, align 1
  %t1 = zext i8 %t0 to i32
  %t2 = zext i8 0 to i32
  %t3 = icmp eq i32 %t1, %t2
  br i1 %t3, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t4 = phi i32 [ 2, %L1 ], [ 3, %L2 ]
  ret i32 %t4
}

$"?components@Media@@YAHW4Chroma@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?components@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v19 = alloca i32, align 4
  store i32 %a0, ptr %v19, align 4
  %t0 = load i32, ptr %v19, align 4
  %t1 = mul nsw i32 %t0, 100
  ret i32 %t1
}

$"?components@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?components@@YAHW4Material@@@Z"(i32 %a0) comdat {
L0:
  %v17 = alloca i32, align 4
  store i32 %a0, ptr %v17, align 4
  %t0 = load i32, ptr %v17, align 4
  %t1 = icmp eq i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ 1, %L1 ], [ 4, %L2 ]
  ret i32 %t2
}

$"?components@@YAHW4Material@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?components@Media@@YAHJ@Z"(i32 %a0) comdat {
L0:
  %v24 = alloca i32, align 4
  store i32 %a0, ptr %v24, align 4
  ret i32 7
}

$"?components@Media@@YAHJ@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

