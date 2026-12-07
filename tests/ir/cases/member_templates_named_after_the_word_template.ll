target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?len@@YAHPEB_W@Z"(ptr %a0) {
L0:
  %v24 = alloca ptr, align 8
  %v26 = alloca i32, align 4
  store ptr %a0, ptr %v24, align 8
  store i32 0, ptr %v26, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v24, align 8
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L4, label %L5
L4:
  %t2 = load ptr, ptr %v24, align 8
  %t3 = load i32, ptr %v26, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = mul i64 %t4, 2
  %t6 = getelementptr inbounds i8, ptr %t2, i64 %t5
  %t7 = load i16, ptr %t6, align 2
  %t8 = icmp ne i16 %t7, 0
  br label %L5
L5:
  %t9 = phi i1 [ false, %L1 ], [ %t8, %L4 ]
  br i1 %t9, label %L2, label %L3
L2:
  %t10 = load i32, ptr %v26, align 4
  %t11 = add nsw i32 %t10, 1
  store i32 %t11, ptr %v26, align 4
  br label %L1
L3:
  %t12 = load i32, ptr %v26, align 4
  ret i32 %t12
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [8 x i8], align 8
  store i32 3, ptr %m0, align 4
  %t0 = call i32 @"??$a1@UStr@@H@@YAHAEBH@Z"(ptr %m0)
  store i32 3, ptr %m1, align 4
  %t1 = call i32 @"??$a2@UStr@@H@@YAHAEBH@Z"(ptr %m1)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  store i32 3, ptr %m2, align 4
  %t4 = call i32 @"??$a3@UStr@@H@@YAHAEBH@Z"(ptr %m2)
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  store i32 3, ptr %m3, align 4
  %t7 = call i32 @"??$a4@UStr@@H@@YAHAEBH@Z"(ptr %m3)
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  store i32 1, ptr %m4, align 4
  %t10 = call i32 @"??$a5@H@@YAHAEBH@Z"(ptr %m4)
  %t11 = mul nsw i32 %t10, 10000
  %t12 = add nsw i32 %t9, %t11
  store double 0x4004000000000000, ptr %m5, align 8
  %t13 = call i32 @"??$a5@N@@YAHAEBN@Z"(ptr %m5)
  %t14 = mul nsw i32 %t13, 100000
  %t15 = add nsw i32 %t12, %t14
  ret i32 %t15
}

define linkonce_odr dso_local i32 @"??$a1@UStr@@H@@YAHAEBH@Z"(ptr %a0) comdat {
L0:
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = call ptr @"??$Get@_W@?$Sr@H@@SAPEB_WXZ"()
  %t1 = call i32 @"?len@@YAHPEB_W@Z"(ptr %t0)
  ret i32 %t1
}

$"??$a1@UStr@@H@@YAHAEBH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$a2@UStr@@H@@YAHAEBH@Z"(ptr %a0) comdat {
L0:
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = call ptr @"??$Get@_W@?$Sr@H@@SAPEB_WXZ"()
  %t1 = call i32 @"?len@@YAHPEB_W@Z"(ptr %t0)
  ret i32 %t1
}

$"??$a2@UStr@@H@@YAHAEBH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$a3@UStr@@H@@YAHAEBH@Z"(ptr %a0) comdat {
L0:
  %v42 = alloca ptr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = call ptr @"??$Get@_W@?$Sr@H@@SAPEB_WXZ"()
  %t1 = call i32 @"?len@@YAHPEB_W@Z"(ptr %t0)
  ret i32 %t1
}

$"??$a3@UStr@@H@@YAHAEBH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$a4@UStr@@H@@YAHAEBH@Z"(ptr %a0) comdat {
L0:
  %v47 = alloca ptr, align 8
  store ptr %a0, ptr %v47, align 8
  %t0 = call ptr @"??$Get@_W@?$Sr@H@@SAPEB_WXZ"()
  %t1 = call i32 @"?len@@YAHPEB_W@Z"(ptr %t0)
  ret i32 %t1
}

$"??$a4@UStr@@H@@YAHAEBH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$a5@H@@YAHAEBH@Z"(ptr %a0) comdat {
L0:
  %v51 = alloca ptr, align 8
  store ptr %a0, ptr %v51, align 8
  %t0 = call ptr @"??$Get@_W@?$Sr@H@@SAPEB_WXZ"()
  %t1 = call i32 @"?len@@YAHPEB_W@Z"(ptr %t0)
  ret i32 %t1
}

$"??$a5@H@@YAHAEBH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$a5@N@@YAHAEBN@Z"(ptr %a0) comdat {
L0:
  %v51 = alloca ptr, align 8
  store ptr %a0, ptr %v51, align 8
  %t0 = call ptr @"??$Get@_W@?$Sr@N@@SAPEB_WXZ"()
  %t1 = call i32 @"?len@@YAHPEB_W@Z"(ptr %t0)
  ret i32 %t1
}

$"??$a5@N@@YAHAEBN@Z" = comdat any

define linkonce_odr dso_local ptr @"??$Get@_W@?$Sr@H@@SAPEB_WXZ"() comdat {
L0:
  ret ptr @.str.0
}

$"??$Get@_W@?$Sr@H@@SAPEB_WXZ" = comdat any

define linkonce_odr dso_local ptr @"??$Get@_W@?$Sr@N@@SAPEB_WXZ"() comdat {
L0:
  ret ptr null
}

$"??$Get@_W@?$Sr@N@@SAPEB_WXZ" = comdat any

@.str.0 = private unnamed_addr constant [3 x i16] [i16 97, i16 98, i16 0], align 2

