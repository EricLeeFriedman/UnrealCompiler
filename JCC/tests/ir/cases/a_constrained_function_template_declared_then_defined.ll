target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$lead@I@@YAHI@Z"(i32 1)
  %t1 = trunc i32 4 to i16
  %t2 = call i32 @"??$lead@G@@YAHG@Z"(i16 %t1)
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t0, %t3
  ret i32 %t4
}

define linkonce_odr dso_local i32 @"??$lead@I@@YAHI@Z"(i32 %a0) comdat {
L0:
  %v18 = alloca i32, align 4
  %v21 = alloca i32, align 4
  %v22 = alloca i32, align 4
  store i32 %a0, ptr %v18, align 4
  store i32 0, ptr %v21, align 4
  %t0 = sext i32 8 to i64
  %t1 = mul i64 4, %t0
  %t2 = sext i32 1 to i64
  %t3 = sub i64 %t1, %t2
  %t4 = trunc i64 %t3 to i32
  %t5 = shl i32 1, %t4
  store i32 %t5, ptr %v22, align 4
  br label %L1
L1:
  %t6 = load i32, ptr %v22, align 4
  %t7 = icmp ne i32 %t6, 0
  br i1 %t7, label %L5, label %L6
L5:
  %t8 = load i32, ptr %v18, align 4
  %t9 = load i32, ptr %v22, align 4
  %t10 = and i32 %t8, %t9
  %t11 = icmp ne i32 %t10, 0
  %t12 = xor i1 %t11, true
  br label %L6
L6:
  %t13 = phi i1 [ false, %L1 ], [ %t12, %L5 ]
  br i1 %t13, label %L2, label %L4
L2:
  %t14 = load i32, ptr %v21, align 4
  %t15 = add nsw i32 %t14, 1
  store i32 %t15, ptr %v21, align 4
  br label %L3
L3:
  %t16 = load i32, ptr %v22, align 4
  %t17 = lshr i32 %t16, 1
  store i32 %t17, ptr %v22, align 4
  br label %L1
L4:
  %t18 = load i32, ptr %v21, align 4
  ret i32 %t18
}

$"??$lead@I@@YAHI@Z" = comdat any

define linkonce_odr dso_local i32 @"??$lead@G@@YAHG@Z"(i16 %a0) comdat {
L0:
  %v18 = alloca i16, align 2
  %v21 = alloca i32, align 4
  %v22 = alloca i16, align 2
  store i16 %a0, ptr %v18, align 2
  store i32 0, ptr %v21, align 4
  %t0 = trunc i32 1 to i16
  %t1 = sext i32 8 to i64
  %t2 = mul i64 2, %t1
  %t3 = sext i32 1 to i64
  %t4 = sub i64 %t2, %t3
  %t5 = zext i16 %t0 to i32
  %t6 = trunc i64 %t4 to i32
  %t7 = shl i32 %t5, %t6
  %t8 = trunc i32 %t7 to i16
  store i16 %t8, ptr %v22, align 2
  br label %L1
L1:
  %t9 = load i16, ptr %v22, align 2
  %t10 = icmp ne i16 %t9, 0
  br i1 %t10, label %L5, label %L6
L5:
  %t11 = load i16, ptr %v18, align 2
  %t12 = load i16, ptr %v22, align 2
  %t13 = zext i16 %t11 to i32
  %t14 = zext i16 %t12 to i32
  %t15 = and i32 %t13, %t14
  %t16 = icmp ne i32 %t15, 0
  %t17 = xor i1 %t16, true
  br label %L6
L6:
  %t18 = phi i1 [ false, %L1 ], [ %t17, %L5 ]
  br i1 %t18, label %L2, label %L4
L2:
  %t19 = load i32, ptr %v21, align 4
  %t20 = add nsw i32 %t19, 1
  store i32 %t20, ptr %v21, align 4
  br label %L3
L3:
  %t21 = load i16, ptr %v22, align 2
  %t22 = zext i16 %t21 to i32
  %t23 = ashr i32 %t22, 1
  %t24 = trunc i32 %t23 to i16
  store i16 %t24, ptr %v22, align 2
  br label %L1
L4:
  %t25 = load i32, ptr %v21, align 4
  ret i32 %t25
}

$"??$lead@G@@YAHG@Z" = comdat any

