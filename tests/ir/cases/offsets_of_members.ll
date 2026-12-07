target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr null, i64 18
  %t1 = ptrtoint ptr %t0 to i64
  %t2 = getelementptr inbounds i8, ptr null, i64 24
  %t3 = ptrtoint ptr %t2 to i64
  %t4 = sext i32 100 to i64
  %t5 = mul i64 %t3, %t4
  %t6 = add i64 %t1, %t5
  %t7 = getelementptr inbounds i8, ptr null, i64 8
  %t8 = ptrtoint ptr %t7 to i64
  %t9 = sext i32 10000 to i64
  %t10 = mul i64 %t8, %t9
  %t11 = add i64 %t6, %t10
  %t12 = getelementptr inbounds i8, ptr null, i64 32
  %t13 = ptrtoint ptr %t12 to i64
  %t14 = sext i32 1000000 to i64
  %t15 = mul i64 %t13, %t14
  %t16 = add i64 %t11, %t15
  %t17 = call i64 @"??$second_at@N@@YA_KXZ"()
  %t18 = sext i32 3 to i64
  %t19 = mul i64 %t17, %t18
  %t20 = add i64 %t16, %t19
  %t21 = call i64 @"??$second_at@F@@YA_KXZ"()
  %t22 = add i64 %t20, %t21
  %t23 = ptrtoint ptr null to i64
  %t24 = add i64 %t22, %t23
  %t25 = trunc i64 %t24 to i32
  ret i32 %t25
}

define linkonce_odr dso_local i64 @"??$second_at@N@@YA_KXZ"() comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr null, i64 8
  %t1 = ptrtoint ptr %t0 to i64
  ret i64 %t1
}

$"??$second_at@N@@YA_KXZ" = comdat any

define linkonce_odr dso_local i64 @"??$second_at@F@@YA_KXZ"() comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr null, i64 2
  %t1 = ptrtoint ptr %t0 to i64
  ret i64 %t1
}

$"??$second_at@F@@YA_KXZ" = comdat any

