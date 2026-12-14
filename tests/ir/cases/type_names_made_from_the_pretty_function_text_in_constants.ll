target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v67 = alloca ptr, align 8
  %v68 = alloca ptr, align 8
  %v69 = alloca i32, align 4
  %v70 = alloca i32, align 4
  %v71 = alloca i32, align 4
  %t0 = call ptr @"??$GetGeneratedTypeName@UThing@@@@YAPEB_WXZ"()
  store ptr %t0, ptr %v67, align 8
  %t1 = call ptr @"??$GetGeneratedTypeName@U?$Pair@HUThing@@@@@@YAPEB_WXZ"()
  store ptr %t1, ptr %v68, align 8
  store i32 0, ptr %v69, align 4
  store i32 0, ptr %v70, align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %v67, align 8
  %t3 = load i32, ptr %v70, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = mul i64 %t4, 2
  %t6 = getelementptr inbounds i8, ptr %t2, i64 %t5
  %t7 = load i16, ptr %t6, align 2
  %t8 = zext i16 %t7 to i32
  %t9 = icmp ne i32 %t8, 0
  br i1 %t9, label %L2, label %L4
L2:
  %t10 = load ptr, ptr %v67, align 8
  %t11 = load i32, ptr %v70, align 4
  %t12 = sext i32 %t11 to i64
  %t13 = mul i64 %t12, 2
  %t14 = getelementptr inbounds i8, ptr %t10, i64 %t13
  %t15 = load i16, ptr %t14, align 2
  %t16 = load i32, ptr %v70, align 4
  %t17 = add nsw i32 %t16, 1
  %t18 = zext i16 %t15 to i32
  %t19 = mul nsw i32 %t18, %t17
  %t20 = load i32, ptr %v69, align 4
  %t21 = add nsw i32 %t20, %t19
  store i32 %t21, ptr %v69, align 4
  br label %L3
L3:
  %t22 = load i32, ptr %v70, align 4
  %t23 = add nsw i32 %t22, 1
  store i32 %t23, ptr %v70, align 4
  br label %L1
L4:
  store i32 0, ptr %v71, align 4
  br label %L5
L5:
  %t24 = load ptr, ptr %v68, align 8
  %t25 = load i32, ptr %v71, align 4
  %t26 = sext i32 %t25 to i64
  %t27 = mul i64 %t26, 2
  %t28 = getelementptr inbounds i8, ptr %t24, i64 %t27
  %t29 = load i16, ptr %t28, align 2
  %t30 = zext i16 %t29 to i32
  %t31 = icmp ne i32 %t30, 0
  br i1 %t31, label %L6, label %L8
L6:
  %t32 = load ptr, ptr %v68, align 8
  %t33 = load i32, ptr %v71, align 4
  %t34 = sext i32 %t33 to i64
  %t35 = mul i64 %t34, 2
  %t36 = getelementptr inbounds i8, ptr %t32, i64 %t35
  %t37 = load i16, ptr %t36, align 2
  %t38 = load i32, ptr %v71, align 4
  %t39 = add nsw i32 %t38, 1
  %t40 = zext i16 %t37 to i32
  %t41 = mul nsw i32 %t40, %t39
  %t42 = load i32, ptr %v69, align 4
  %t43 = add nsw i32 %t42, %t41
  store i32 %t43, ptr %v69, align 4
  br label %L7
L7:
  %t44 = load i32, ptr %v71, align 4
  %t45 = add nsw i32 %t44, 1
  store i32 %t45, ptr %v71, align 4
  br label %L5
L8:
  %t46 = load i32, ptr %v69, align 4
  ret i32 %t46
}

define linkonce_odr dso_local ptr @"??$GetGeneratedTypeName@UThing@@@@YAPEB_WXZ"() comdat {
L0:
  ret ptr @"?Result@?1???$GetGeneratedTypeName@UThing@@@@YAPEB_WXZ@4U?$TCharArray@$04@P@@B"
}

$"??$GetGeneratedTypeName@UThing@@@@YAPEB_WXZ" = comdat any

define linkonce_odr dso_local ptr @"??$GetGeneratedTypeName@U?$Pair@HUThing@@@@@@YAPEB_WXZ"() comdat {
L0:
  ret ptr @"?Result@?1???$GetGeneratedTypeName@U?$Pair@HUThing@@@@@@YAPEB_WXZ@4U?$TCharArray@$0BA@@P@@B"
}

$"??$GetGeneratedTypeName@U?$Pair@HUThing@@@@@@YAPEB_WXZ" = comdat any

$"?Result@?1???$GetGeneratedTypeName@UThing@@@@YAPEB_WXZ@4U?$TCharArray@$04@P@@B" = comdat any

@"?Result@?1???$GetGeneratedTypeName@UThing@@@@YAPEB_WXZ@4U?$TCharArray@$04@P@@B" = linkonce_odr dso_local constant [12 x i8] c"T\00h\00i\00n\00g\00\00\00", comdat, align 2

$"?Result@?1???$GetGeneratedTypeName@U?$Pair@HUThing@@@@@@YAPEB_WXZ@4U?$TCharArray@$0BA@@P@@B" = comdat any

@"?Result@?1???$GetGeneratedTypeName@U?$Pair@HUThing@@@@@@YAPEB_WXZ@4U?$TCharArray@$0BA@@P@@B" = linkonce_odr dso_local constant [34 x i8] c"P\00a\00i\00r\00<\00i\00n\00t\00,\00 \00T\00h\00i\00n\00g\00>\00\00\00", comdat, align 2

