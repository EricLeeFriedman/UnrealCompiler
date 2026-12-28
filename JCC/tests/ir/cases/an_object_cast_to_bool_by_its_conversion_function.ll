target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f1@@YAHAEBUChannel@@@Z"(ptr %a0) {
L0:
  %v19 = alloca ptr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %v19, align 8
  %t1 = call zeroext i1 @"??BChannel@@QEBA_NXZ"(ptr %t0)
  br i1 %t1, label %L1, label %L2
L1:
  ret i32 1
L2:
  ret i32 0
}

define dso_local i32 @"?f2@@YAH_NAEBUChannel@@@Z"(i1 zeroext %a0, ptr %a1) {
L0:
  %v21 = alloca i8, align 1
  %v22 = alloca ptr, align 8
  %v24 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v21, align 1
  store ptr %a1, ptr %v22, align 8
  %t1 = load i8, ptr %v21, align 1
  %t2 = trunc i8 %t1 to i1
  %t3 = xor i1 %t2, true
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = load ptr, ptr %v22, align 8
  %t5 = call zeroext i1 @"??BChannel@@QEBA_NXZ"(ptr %t4)
  br label %L2
L2:
  %t6 = phi i1 [ false, %L0 ], [ %t5, %L1 ]
  br i1 %t6, label %L3, label %L4
L3:
  ret i32 1
L4:
  %t7 = load ptr, ptr %v22, align 8
  %t8 = call zeroext i1 @"??BChannel@@QEBA_NXZ"(ptr %t7)
  %t9 = zext i1 %t8 to i8
  store i8 %t9, ptr %v24, align 1
  %t10 = load i8, ptr %v24, align 1
  %t11 = trunc i8 %t10 to i1
  br i1 %t11, label %L5, label %L6
L5:
  br label %L7
L6:
  br label %L7
L7:
  %t12 = phi i32 [ 2, %L5 ], [ 3, %L6 ]
  ret i32 %t12
}

define dso_local i32 @"?f3@@YAHAEBUHandle@@@Z"(ptr %a0) {
L0:
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %v25, align 8
  %t1 = call ptr @"??BHandle@@QEBAPEAHXZ"(ptr %t0)
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v29 = alloca [4 x i8], align 4
  %v30 = alloca [4 x i8], align 4
  %v31 = alloca i32, align 4
  %v32 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v29, i8 0, i64 4, i1 false)
  store i32 4, ptr %v29, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v30, i8 0, i64 4, i1 false)
  store i32 0, ptr %v30, align 4
  store i32 7, ptr %v31, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v32, i8 0, i64 8, i1 false)
  store ptr %v31, ptr %v32, align 8
  %t0 = call i32 @"?f1@@YAHAEBUChannel@@@Z"(ptr %v29)
  %t1 = call i32 @"?f1@@YAHAEBUChannel@@@Z"(ptr %v30)
  %t2 = mul nsw i32 10, %t1
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?f2@@YAH_NAEBUChannel@@@Z"(i1 zeroext false, ptr %v29)
  %t5 = mul nsw i32 100, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?f2@@YAH_NAEBUChannel@@@Z"(i1 zeroext true, ptr %v29)
  %t8 = mul nsw i32 1000, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"?f2@@YAH_NAEBUChannel@@@Z"(i1 zeroext true, ptr %v30)
  %t11 = mul nsw i32 10000, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"?f3@@YAHAEBUHandle@@@Z"(ptr %v32)
  %t14 = mul nsw i32 100000, %t13
  %t15 = add nsw i32 %t12, %t14
  ret i32 %t15
}

define linkonce_odr dso_local zeroext i1 @"??BChannel@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp ne i32 %t1, 0
  ret i1 %t2
}

$"??BChannel@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local ptr @"??BHandle@@QEBAPEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??BHandle@@QEBAPEAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

