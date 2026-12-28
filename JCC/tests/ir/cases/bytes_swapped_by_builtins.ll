target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v18 = alloca i16, align 2
  %v19 = alloca i32, align 4
  %v20 = alloca i64, align 8
  %t0 = trunc i32 4660 to i16
  %t1 = call i16 @"?swap16@@YAGG@Z"(i16 %t0)
  store i16 %t1, ptr %v18, align 2
  %t2 = call i32 @"?swap32@@YAII@Z"(i32 305419896)
  store i32 %t2, ptr %v19, align 4
  %t3 = call i64 @"?swap64@@YA_K_K@Z"(i64 72623859790382856)
  store i64 %t3, ptr %v20, align 8
  %t4 = load i16, ptr %v18, align 2
  %t5 = zext i16 %t4 to i32
  %t6 = icmp eq i32 %t5, 13330
  br i1 %t6, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t7 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t8 = load i32, ptr %v19, align 4
  %t9 = icmp eq i32 %t8, 2018915346
  br i1 %t9, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t10 = phi i32 [ 2, %L4 ], [ 0, %L5 ]
  %t11 = add nsw i32 %t7, %t10
  %t12 = load i64, ptr %v20, align 8
  %t13 = icmp eq i64 %t12, 578437695752307201
  br i1 %t13, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t14 = phi i32 [ 4, %L7 ], [ 0, %L8 ]
  %t15 = add nsw i32 %t11, %t14
  %t16 = call i32 @"?swap32@@YAII@Z"(i32 128)
  %t17 = lshr i32 %t16, 24
  %t18 = mul nsw i32 %t17, 8
  %t19 = add nsw i32 %t15, %t18
  %t20 = trunc i32 65280 to i16
  %t21 = call i16 @"?swap16@@YAGG@Z"(i16 %t20)
  %t22 = zext i16 %t21 to i32
  %t23 = and i32 %t22, 255
  %t24 = mul nsw i32 %t23, 1000
  %t25 = add nsw i32 %t19, %t24
  ret i32 %t25
}

define linkonce_odr dso_local i16 @"?swap16@@YAGG@Z"(i16 %a0) comdat {
L0:
  %v11 = alloca i16, align 2
  store i16 %a0, ptr %v11, align 2
  %t0 = load i16, ptr %v11, align 2
  %t1 = call i16 @llvm.bswap.i16(i16 %t0)
  ret i16 %t1
}

$"?swap16@@YAGG@Z" = comdat any

define linkonce_odr dso_local i32 @"?swap32@@YAII@Z"(i32 %a0) comdat {
L0:
  %v13 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  %t0 = load i32, ptr %v13, align 4
  %t1 = call i32 @llvm.bswap.i32(i32 %t0)
  ret i32 %t1
}

$"?swap32@@YAII@Z" = comdat any

define linkonce_odr dso_local i64 @"?swap64@@YA_K_K@Z"(i64 %a0) comdat {
L0:
  %v15 = alloca i64, align 8
  store i64 %a0, ptr %v15, align 8
  %t0 = load i64, ptr %v15, align 8
  %t1 = call i64 @llvm.bswap.i64(i64 %t0)
  ret i64 %t1
}

$"?swap64@@YA_K_K@Z" = comdat any

declare i16 @llvm.bswap.i16(i16)

declare i32 @llvm.bswap.i32(i32)

declare i64 @llvm.bswap.i64(i64)

