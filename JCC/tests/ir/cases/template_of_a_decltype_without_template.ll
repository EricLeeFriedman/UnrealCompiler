target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v32 = alloca [1 x i8], align 1
  %v33 = alloca i32, align 4
  %t0 = call i32 @"??$Size@H$$BY01D@@YAHXZ"()
  %t1 = call i32 @"??$Size@$$BY02DH@@YAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  store i32 %t2, ptr %v33, align 4
  %t3 = load i32, ptr %v33, align 4
  %t4 = mul nsw i32 %t3, 100
  %t5 = trunc i64 4 to i32
  %t6 = add nsw i32 %t4, %t5
  store i32 %t6, ptr %v33, align 4
  %t7 = load i32, ptr %v33, align 4
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t8, 6
  %t10 = call i32 @"??$Twice@$03@L@@SAHXZ"()
  %t11 = add nsw i32 %t9, %t10
  store i32 %t11, ptr %v33, align 4
  %t12 = load i32, ptr %v33, align 4
  %t13 = mul nsw i32 %t12, 100
  %t14 = call i32 @"??$Of@$02@@YAHXZ"()
  %t15 = add nsw i32 %t13, %t14
  store i32 %t15, ptr %v33, align 4
  %t16 = load i32, ptr %v33, align 4
  %t17 = mul nsw i32 %t16, 10
  %t18 = icmp slt i32 5, 7
  %t19 = zext i1 %t18 to i32
  %t20 = add nsw i32 %t17, %t19
  %t21 = icmp sgt i32 5, 2
  %t22 = zext i1 %t21 to i32
  %t23 = add nsw i32 %t20, %t22
  store i32 %t23, ptr %v33, align 4
  %t24 = load i32, ptr %v33, align 4
  ret i32 %t24
}

define linkonce_odr dso_local i32 @"??$Size@H$$BY01D@@YAHXZ"() comdat {
L0:
  %t0 = sext i32 10 to i64
  %t1 = mul i64 4, %t0
  %t2 = add i64 %t1, 2
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"??$Size@H$$BY01D@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$Size@$$BY02DH@@YAHXZ"() comdat {
L0:
  %t0 = sext i32 10 to i64
  %t1 = mul i64 3, %t0
  %t2 = add i64 %t1, 4
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"??$Size@$$BY02DH@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$Twice@$03@L@@SAHXZ"() comdat {
L0:
  %t0 = mul nsw i32 4, 2
  ret i32 %t0
}

$"??$Twice@$03@L@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$Of@$02@@YAHXZ"() comdat {
L0:
  ret i32 3
}

$"??$Of@$02@@YAHXZ" = comdat any

