target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local zeroext i1 @"?up@@YA_NAEBH0@Z"(ptr %a0, ptr %a1) {
L0:
  %v11 = alloca ptr, align 8
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v11, align 8
  store ptr %a1, ptr %v12, align 8
  %t0 = load ptr, ptr %v11, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v12, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp slt i32 %t1, %t3
  ret i1 %t4
}

define dso_local zeroext i1 @"?down@@YA_NAEBH0@Z"(ptr %a0, ptr %a1) {
L0:
  %v14 = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %a0, ptr %v14, align 8
  store ptr %a1, ptr %v15, align 8
  %t0 = load ptr, ptr %v14, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v15, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp sgt i32 %t1, %t3
  ret i1 %t4
}

define dso_local ptr @"?pick@@YAA6A_NAEBH0@Z_N@Z"(i1 zeroext %a0) {
L0:
  %v20 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v20, align 1
  %t1 = load i8, ptr %v20, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi ptr [ @"?up@@YA_NAEBH0@Z", %L1 ], [ @"?down@@YA_NAEBH0@Z", %L2 ]
  ret ptr %t3
}

define dso_local ptr @"?pick2@@YAA6A_NAEBH0@Z_N@Z"(i1 zeroext %a0) {
L0:
  %v22 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v22, align 1
  %t1 = load i8, ptr %v22, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi ptr [ @"?up@@YA_NAEBH0@Z", %L1 ], [ @"?down@@YA_NAEBH0@Z", %L2 ]
  ret ptr %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v25 = alloca i32, align 4
  %v26 = alloca i32, align 4
  store i32 1, ptr %v25, align 4
  store i32 2, ptr %v26, align 4
  %t0 = call ptr @"?pick@@YAA6A_NAEBH0@Z_N@Z"(i1 zeroext true)
  %t1 = call zeroext i1 %t0(ptr %v25, ptr %v26)
  %t2 = call ptr @"?pick2@@YAA6A_NAEBH0@Z_N@Z"(i1 zeroext false)
  %t3 = call zeroext i1 %t2(ptr %v25, ptr %v26)
  %t4 = zext i1 %t3 to i32
  %t5 = mul nsw i32 %t4, 10
  %t6 = zext i1 %t1 to i32
  %t7 = add nsw i32 %t6, %t5
  %t8 = call ptr @"?pick@@YAA6A_NAEBH0@Z_N@Z"(i1 zeroext false)
  %t9 = icmp eq ptr %t8, @"?down@@YA_NAEBH0@Z"
  %t10 = zext i1 %t9 to i32
  %t11 = mul nsw i32 %t10, 100
  %t12 = add nsw i32 %t7, %t11
  ret i32 %t12
}

