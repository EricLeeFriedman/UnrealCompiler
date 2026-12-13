target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$use@D@@YAHXZ"()
  %t1 = call i32 @"??$use@_W@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 1000
  %t3 = add nsw i32 %t0, %t2
  %t4 = sext i32 1 to i64
  %t5 = getelementptr inbounds i8, ptr @.str.0, i64 %t4
  %t6 = load i8, ptr %t5, align 1
  %t7 = sext i8 %t6 to i32
  %t8 = add nsw i32 %t3, %t7
  %t9 = call i32 @"?run2@@YAHXZ"()
  %t10 = mul nsw i32 %t9, 7
  %t11 = add nsw i32 %t8, %t10
  ret i32 %t11
}

define dso_local i32 @"?run2@@YAHXZ"() {
L0:
  %t0 = sext i32 1 to i64
  %t1 = getelementptr inbounds i8, ptr @.str.1, i64 %t0
  %t2 = load i8, ptr %t1, align 1
  %t3 = trunc i64 5 to i32
  %t4 = mul nsw i32 %t3, 1000
  %t5 = sext i8 %t2 to i32
  %t6 = add nsw i32 %t5, %t4
  %t7 = sext i32 0 to i64
  %t8 = getelementptr inbounds i8, ptr @.str.2, i64 %t7
  %t9 = load i8, ptr %t8, align 1
  %t10 = sext i8 %t9 to i32
  %t11 = mul nsw i32 %t10, 100000
  %t12 = add nsw i32 %t6, %t11
  ret i32 %t12
}

define linkonce_odr dso_local i32 @"??$use@D@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$len@D@@YAHPEBD@Z"(ptr @.str.3)
  %t1 = trunc i64 5 to i32
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

$"??$use@D@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$use@_W@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$len@_W@@YAHPEB_W@Z"(ptr @.str.4)
  %t1 = trunc i64 10 to i32
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

$"??$use@_W@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$len@D@@YAHPEBD@Z"(ptr %a0) comdat {
L0:
  %v22 = alloca ptr, align 8
  %v25 = alloca i32, align 4
  store ptr %a0, ptr %v22, align 8
  store i32 0, ptr %v25, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v22, align 8
  %t1 = load i32, ptr %v25, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i8, ptr %t3, align 1
  %t5 = icmp ne i8 %t4, 0
  br i1 %t5, label %L2, label %L3
L2:
  %t6 = load i32, ptr %v25, align 4
  %t7 = add nsw i32 %t6, 1
  store i32 %t7, ptr %v25, align 4
  br label %L1
L3:
  %t8 = load i32, ptr %v25, align 4
  ret i32 %t8
}

$"??$len@D@@YAHPEBD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$len@_W@@YAHPEB_W@Z"(ptr %a0) comdat {
L0:
  %v22 = alloca ptr, align 8
  %v25 = alloca i32, align 4
  store ptr %a0, ptr %v22, align 8
  store i32 0, ptr %v25, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v22, align 8
  %t1 = load i32, ptr %v25, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 2
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  %t5 = load i16, ptr %t4, align 2
  %t6 = icmp ne i16 %t5, 0
  br i1 %t6, label %L2, label %L3
L2:
  %t7 = load i32, ptr %v25, align 4
  %t8 = add nsw i32 %t7, 1
  store i32 %t8, ptr %v25, align 4
  br label %L1
L3:
  %t9 = load i32, ptr %v25, align 4
  ret i32 %t9
}

$"??$len@_W@@YAHPEB_W@Z" = comdat any

@.str.0 = private unnamed_addr constant [4 x i8] c"xyz\00", align 1

@.str.1 = private unnamed_addr constant [5 x i8] c"ab%d\00", align 1

@.str.2 = private unnamed_addr constant [3 x i8] c"xy\00", align 1

@.str.3 = private unnamed_addr constant [5 x i8] c"ab%d\00", align 1

@.str.4 = private unnamed_addr constant [5 x i16] [i16 99, i16 100, i16 37, i16 100, i16 0], align 2

