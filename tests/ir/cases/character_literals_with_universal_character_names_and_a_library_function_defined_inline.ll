target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?compare@@YAHPEB_W0@Z"(ptr %a0, ptr %a1) {
L0:
  %v15 = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v15, align 8
  store ptr %a1, ptr %v16, align 8
  %t0 = load ptr, ptr %v15, align 8
  %t1 = load ptr, ptr %v16, align 8
  %t2 = sext i32 2 to i64
  %t3 = call i32 @wmemcmp(ptr %t0, ptr %t1, i64 %t2)
  %t4 = load ptr, ptr %v15, align 8
  %t5 = load ptr, ptr %v16, align 8
  %t6 = sext i32 2 to i64
  %t7 = call i32 @"wmemcmp"(ptr %t4, ptr %t5, i64 %t6)
  %t8 = add nsw i32 %t3, %t7
  ret i32 %t8
}

define dso_local i32 @"?separator@@YAH_S@Z"(i16 %a0) {
L0:
  %v18 = alloca i16, align 2
  store i16 %a0, ptr %v18, align 2
  %t0 = load i16, ptr %v18, align 2
  %t1 = zext i16 %t0 to i32
  switch i32 %t1, label %L6 [
    i32 1643, label %L2
    i32 1644, label %L3
    i32 233, label %L4
    i32 128512, label %L5
  ]
L2:
  ret i32 1
L3:
  ret i32 2
L4:
  ret i32 3
L5:
  ret i32 4
L6:
  ret i32 0
L1:
  unreachable
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?separator@@YAH_S@Z"(i16 1643)
  %t1 = trunc i32 1644 to i16
  %t2 = call i32 @"?separator@@YAH_S@Z"(i16 %t1)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t0, %t3
  %t5 = trunc i32 233 to i16
  %t6 = call i32 @"?separator@@YAH_S@Z"(i16 %t5)
  %t7 = mul nsw i32 %t6, 100
  %t8 = add nsw i32 %t4, %t7
  %t9 = call i32 @"?separator@@YAH_S@Z"(i16 117)
  %t10 = mul nsw i32 %t9, 1000
  %t11 = add nsw i32 %t8, %t10
  %t12 = call i32 @"?compare@@YAHPEB_W0@Z"(ptr @.str.0, ptr @.str.1)
  %t13 = add nsw i32 %t12, 2
  %t14 = mul nsw i32 %t13, 10000
  %t15 = add nsw i32 %t11, %t14
  ret i32 %t15
}

define linkonce_odr dso_local i32 @"wmemcmp"(ptr %a0, ptr %a1, i64 %a2) comdat {
L0:
  %v11 = alloca ptr, align 8
  %v12 = alloca ptr, align 8
  %v13 = alloca i64, align 8
  store ptr %a0, ptr %v11, align 8
  store ptr %a1, ptr %v12, align 8
  store i64 %a2, ptr %v13, align 8
  br label %L1
L1:
  %t0 = load i64, ptr %v13, align 8
  %t1 = sext i32 0 to i64
  %t2 = icmp ne i64 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load ptr, ptr %v11, align 8
  %t4 = load i16, ptr %t3, align 2
  %t5 = load ptr, ptr %v12, align 8
  %t6 = load i16, ptr %t5, align 2
  %t7 = zext i16 %t4 to i32
  %t8 = zext i16 %t6 to i32
  %t9 = icmp ne i32 %t7, %t8
  br i1 %t9, label %L5, label %L6
L5:
  %t10 = load ptr, ptr %v11, align 8
  %t11 = load i16, ptr %t10, align 2
  %t12 = load ptr, ptr %v12, align 8
  %t13 = load i16, ptr %t12, align 2
  %t14 = zext i16 %t11 to i32
  %t15 = zext i16 %t13 to i32
  %t16 = icmp slt i32 %t14, %t15
  br i1 %t16, label %L7, label %L8
L7:
  %t17 = sub nsw i32 0, 1
  br label %L9
L8:
  br label %L9
L9:
  %t18 = phi i32 [ %t17, %L7 ], [ 1, %L8 ]
  ret i32 %t18
L6:
  br label %L3
L3:
  %t19 = load i64, ptr %v13, align 8
  %t20 = add i64 %t19, -1
  store i64 %t20, ptr %v13, align 8
  %t21 = load ptr, ptr %v11, align 8
  %t22 = mul i64 1, 2
  %t23 = getelementptr inbounds i8, ptr %t21, i64 %t22
  store ptr %t23, ptr %v11, align 8
  %t24 = load ptr, ptr %v12, align 8
  %t25 = mul i64 1, 2
  %t26 = getelementptr inbounds i8, ptr %t24, i64 %t25
  store ptr %t26, ptr %v12, align 8
  br label %L1
L4:
  ret i32 0
}

$"wmemcmp" = comdat any

@.str.0 = private unnamed_addr constant [3 x i16] [i16 97, i16 98, i16 0], align 2

@.str.1 = private unnamed_addr constant [3 x i16] [i16 97, i16 99, i16 0], align 2

