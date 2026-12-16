target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?pick@@YAHAEBUPair@@@Z"(ptr %a0) {
L0:
  %v57 = alloca ptr, align 8
  store ptr %a0, ptr %v57, align 8
  ret i32 1
}

define dso_local i32 @"?pick@@YAHAEDUPair@@@Z"(ptr %a0) {
L0:
  %v59 = alloca ptr, align 8
  store ptr %a0, ptr %v59, align 8
  ret i32 2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v62 = alloca i32, align 4
  %v63 = alloca [4 x i8], align 4
  %v64 = alloca i32, align 4
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 3, %L1 ], [ 50, %L2 ]
  br i1 false, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t1 = phi i32 [ 50, %L4 ], [ 5, %L5 ]
  %t2 = add nsw i32 %t0, %t1
  store i32 %t2, ptr %v62, align 4
  br i1 true, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t3 = phi i32 [ 40, %L7 ], [ 1, %L8 ]
  br i1 false, label %L10, label %L11
L10:
  br label %L12
L11:
  br label %L12
L12:
  %t4 = phi i32 [ 1, %L10 ], [ 30, %L11 ]
  %t5 = add nsw i32 %t3, %t4
  %t6 = trunc i64 2 to i32
  %t7 = mul nsw i32 %t6, 3
  %t8 = add nsw i32 %t5, %t7
  %t9 = load i32, ptr %v62, align 4
  %t10 = add nsw i32 %t9, %t8
  store i32 %t10, ptr %v62, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v63, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v63, i8 0, i64 4, i1 false)
  store i32 7, ptr %v63, align 4
  store i32 0, ptr %v64, align 4
  br label %L13
L13:
  %t11 = load i32, ptr %v64, align 4
  %t12 = icmp slt i32 %t11, 2
  br i1 %t12, label %L14, label %L16
L14:
  %t13 = call ptr @"??BProxy@@QEBAAEBUPair@@XZ"(ptr %v63)
  %t14 = call i32 @"?pick@@YAHAEBUPair@@@Z"(ptr %t13)
  %t15 = mul nsw i32 %t14, 11
  %t16 = load i32, ptr %v62, align 4
  %t17 = add nsw i32 %t16, %t15
  store i32 %t17, ptr %v62, align 4
  br label %L15
L15:
  %t18 = load i32, ptr %v64, align 4
  %t19 = add nsw i32 %t18, 1
  store i32 %t19, ptr %v64, align 4
  br label %L13
L16:
  %t20 = load i32, ptr %v62, align 4
  %t21 = srem i32 %t20, 251
  ret i32 %t21
}

define linkonce_odr dso_local ptr @"??BProxy@@QEBAAEBUPair@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??BProxy@@QEBAAEBUPair@@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

