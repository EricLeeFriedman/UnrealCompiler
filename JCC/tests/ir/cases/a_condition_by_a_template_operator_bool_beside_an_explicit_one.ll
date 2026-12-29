target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?negated@@YAHAEBUBoth@@@Z"(ptr %a0) {
L0:
  %v26 = alloca ptr, align 8
  store ptr %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %v26, align 8
  %t1 = call zeroext i1 @"??BBoth@@QEBA_NXZ"(ptr %t0)
  %t2 = xor i1 %t1, true
  %t3 = zext i1 %t2 to i32
  ret i32 %t3
}

define dso_local i32 @"?chosen@@YAHAEBUBoth@@@Z"(ptr %a0) {
L0:
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %v28, align 8
  %t1 = call zeroext i1 @"??BBoth@@QEBA_NXZ"(ptr %t0)
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t2
}

define dso_local i32 @"?number@@YAHAEBUOne@@@Z"(ptr %a0) {
L0:
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %v30, align 8
  %t1 = call i32 @"??BOne@@QEBAJXZ"(ptr %t0)
  %t2 = load ptr, ptr %v30, align 8
  %t3 = call i32 @"??BOne@@QEBAJXZ"(ptr %t2)
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v33 = alloca [4 x i8], align 4
  %v34 = alloca [4 x i8], align 4
  %v35 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v33, i8 0, i64 4, i1 false)
  store i32 5, ptr %v33, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v34, i8 0, i64 4, i1 false)
  store i32 0, ptr %v34, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v35, i8 0, i64 4, i1 false)
  store i32 5, ptr %v35, align 4
  %t0 = call i32 @"?negated@@YAHAEBUBoth@@@Z"(ptr %v33)
  %t1 = call i32 @"?negated@@YAHAEBUBoth@@@Z"(ptr %v34)
  %t2 = mul nsw i32 %t1, 2
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?chosen@@YAHAEBUBoth@@@Z"(ptr %v33)
  %t5 = mul nsw i32 %t4, 4
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?chosen@@YAHAEBUBoth@@@Z"(ptr %v34)
  %t8 = mul nsw i32 %t7, 16
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"?number@@YAHAEBUOne@@@Z"(ptr %v35)
  %t11 = mul nsw i32 %t10, 64
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

define linkonce_odr dso_local zeroext i1 @"??BBoth@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp ne i32 %t1, 0
  ret i1 %t2
}

$"??BBoth@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local i32 @"??BOne@@QEBAJXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

$"??BOne@@QEBAJXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

