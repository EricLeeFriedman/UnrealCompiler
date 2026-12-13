target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Name@@3VAS@@B" = internal constant [16 x i8] c"\00\00\00\00\00\00\FF\03\FE\FF\FF\87\FE\FF\FF\07", align 8

@"?Path@@3VAS@@B" = internal constant [16 x i8] c"\00\00\00\00\00@\FF\03\FE\FF\FF\AF\FE\FF\FF\07", align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call zeroext i1 @"?Contains@AS@@QEBA_ND@Z"(ptr @"?Name@@3VAS@@B", i8 97)
  %t1 = call zeroext i1 @"?Contains@AS@@QEBA_ND@Z"(ptr @"?Name@@3VAS@@B", i8 95)
  %t2 = zext i1 %t1 to i32
  %t3 = mul nsw i32 %t2, 2
  %t4 = zext i1 %t0 to i32
  %t5 = add nsw i32 %t4, %t3
  %t6 = call zeroext i1 @"?Contains@AS@@QEBA_ND@Z"(ptr @"?Name@@3VAS@@B", i8 46)
  %t7 = zext i1 %t6 to i32
  %t8 = mul nsw i32 %t7, 4
  %t9 = add nsw i32 %t5, %t8
  %t10 = call zeroext i1 @"?Contains@AS@@QEBA_ND@Z"(ptr @"?Path@@3VAS@@B", i8 46)
  %t11 = zext i1 %t10 to i32
  %t12 = mul nsw i32 %t11, 8
  %t13 = add nsw i32 %t9, %t12
  %t14 = call zeroext i1 @"?Contains@AS@@QEBA_ND@Z"(ptr @"?Path@@3VAS@@B", i8 91)
  %t15 = zext i1 %t14 to i32
  %t16 = mul nsw i32 %t15, 16
  %t17 = add nsw i32 %t13, %t16
  %t18 = call zeroext i1 @"?Contains@AS@@QEBA_ND@Z"(ptr @"?Path@@3VAS@@B", i8 45)
  %t19 = zext i1 %t18 to i32
  %t20 = mul nsw i32 %t19, 32
  %t21 = add nsw i32 %t17, %t20
  ret i32 %t21
}

define linkonce_odr dso_local zeroext i1 @"?Contains@AS@@QEBA_ND@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v27, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i8, ptr %v27, align 1
  %t2 = call i32 @"?ToUnsigned@?$TChar@D@@SAID@Z"(i8 %t1)
  %t3 = call i64 @"?TestImpl@AS@@AEBA_KI@Z"(ptr %t0, i32 %t2)
  %t4 = icmp ne i64 %t3, 0
  %t5 = xor i1 %t4, true
  %t6 = xor i1 %t5, true
  ret i1 %t6
}

$"?Contains@AS@@QEBA_ND@Z" = comdat any

define linkonce_odr dso_local i32 @"?ToUnsigned@?$TChar@D@@SAID@Z"(i8 %a0) comdat {
L0:
  %v18 = alloca i8, align 1
  store i8 %a0, ptr %v18, align 1
  %t0 = load i8, ptr %v18, align 1
  %t1 = zext i8 %t0 to i32
  ret i32 %t1
}

$"?ToUnsigned@?$TChar@D@@SAID@Z" = comdat any

define linkonce_odr dso_local i64 @"?TestImpl@AS@@AEBA_KI@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca i32, align 4
  %v55 = alloca i64, align 8
  %v56 = alloca i64, align 8
  %v57 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v38, align 4
  %t0 = sext i32 0 to i64
  %t1 = load i32, ptr %v38, align 4
  %t2 = lshr i32 %t1, 6
  %t3 = icmp eq i32 %t2, 0
  %t4 = zext i1 %t3 to i64
  %t5 = sub i64 %t0, %t4
  store i64 %t5, ptr %v55, align 8
  %t6 = sext i32 0 to i64
  %t7 = load i32, ptr %v38, align 4
  %t8 = lshr i32 %t7, 6
  %t9 = icmp eq i32 %t8, 1
  %t10 = zext i1 %t9 to i64
  %t11 = sub i64 %t6, %t10
  store i64 %t11, ptr %v56, align 8
  %t12 = sext i32 1 to i64
  %t13 = load i32, ptr %v38, align 4
  %t14 = and i32 %t13, 63
  %t15 = zext i32 %t14 to i64
  %t16 = shl i64 %t12, %t15
  store i64 %t16, ptr %v57, align 8
  %t17 = load i64, ptr %v57, align 8
  %t18 = load i64, ptr %v55, align 8
  %t19 = and i64 %t17, %t18
  %t20 = load ptr, ptr %this.addr, align 8
  %t21 = load i64, ptr %t20, align 8
  %t22 = and i64 %t19, %t21
  %t23 = load i64, ptr %v57, align 8
  %t24 = load i64, ptr %v56, align 8
  %t25 = and i64 %t23, %t24
  %t26 = load ptr, ptr %this.addr, align 8
  %t27 = getelementptr inbounds i8, ptr %t26, i64 8
  %t28 = load i64, ptr %t27, align 8
  %t29 = and i64 %t25, %t28
  %t30 = or i64 %t22, %t29
  ret i64 %t30
}

$"?TestImpl@AS@@AEBA_KI@Z" = comdat any

