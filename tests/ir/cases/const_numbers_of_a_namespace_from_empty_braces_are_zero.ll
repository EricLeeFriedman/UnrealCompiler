target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?zero@@3DB" = internal constant i8 0, align 1

@"?none@@3HB" = internal constant i32 0, align 4

@"?first@@3W4Color@@B" = internal constant i32 0, align 4

@"?nowhere@@3QEBHEB" = internal constant ptr null, align 8

@"?sizes@@3PAHA" = dso_local global [3 x i32] zeroinitializer, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v24 = alloca i32, align 4
  %t0 = udiv i64 12, 4
  %t1 = trunc i64 %t0 to i32
  store i32 %t1, ptr %v24, align 4
  %t2 = call zeroext i1 @"??$is_zero@D@@YA_NAEBD@Z"(ptr @"?zero@@3DB")
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load i32, ptr %v24, align 4
  %t4 = add nsw i32 %t3, 10
  store i32 %t4, ptr %v24, align 4
  br label %L2
L2:
  %t5 = call zeroext i1 @"??$is_zero@H@@YA_NAEBH@Z"(ptr @"?none@@3HB")
  br i1 %t5, label %L3, label %L4
L3:
  %t6 = load i32, ptr %v24, align 4
  %t7 = add nsw i32 %t6, 100
  store i32 %t7, ptr %v24, align 4
  br label %L4
L4:
  %t8 = icmp eq i32 0, 0
  br i1 %t8, label %L5, label %L6
L5:
  %t9 = load i32, ptr %v24, align 4
  %t10 = add nsw i32 %t9, 1000
  store i32 %t10, ptr %v24, align 4
  br label %L6
L6:
  %t11 = icmp eq ptr null, null
  br i1 %t11, label %L7, label %L8
L7:
  %t12 = load i32, ptr %v24, align 4
  %t13 = add nsw i32 %t12, 10000
  store i32 %t13, ptr %v24, align 4
  br label %L8
L8:
  %t14 = load i32, ptr %v24, align 4
  ret i32 %t14
}

define linkonce_odr dso_local zeroext i1 @"??$is_zero@D@@YA_NAEBD@Z"(ptr %a0) comdat {
L0:
  %v19 = alloca ptr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %v19, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = sext i8 0 to i32
  %t4 = icmp eq i32 %t2, %t3
  ret i1 %t4
}

$"??$is_zero@D@@YA_NAEBD@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$is_zero@H@@YA_NAEBH@Z"(ptr %a0) comdat {
L0:
  %v19 = alloca ptr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %v19, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp eq i32 %t1, 0
  ret i1 %t2
}

$"??$is_zero@H@@YA_NAEBH@Z" = comdat any

