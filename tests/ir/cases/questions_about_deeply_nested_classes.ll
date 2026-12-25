target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$answers@U?$Leaf@$0BO@@@@@YAHXZ"()
  %t1 = icmp ne i32 %t0, 255
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = call i32 @"??$answers@U?$Leaf@$0BO@@@@@YAHXZ"()
  ret i32 %t2
L2:
  %t3 = call i32 @"??$answers@U?$Pair@$0BO@@@@@YAHXZ"()
  %t4 = icmp ne i32 %t3, 23
  br i1 %t4, label %L3, label %L4
L3:
  %t5 = call i32 @"??$answers@U?$Pair@$0BO@@@@@YAHXZ"()
  ret i32 %t5
L4:
  ret i32 0
}

define linkonce_odr dso_local i32 @"??$answers@U?$Leaf@$0BO@@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 %t4, 4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 %t7, 8
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 %t10, 16
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 %t13, 32
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 %t16, 64
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 true to i32
  %t20 = mul nsw i32 %t19, 128
  %t21 = add nsw i32 %t18, %t20
  ret i32 %t21
}

$"??$answers@U?$Leaf@$0BO@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$answers@U?$Pair@$0BO@@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 %t4, 4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 false to i32
  %t8 = mul nsw i32 %t7, 8
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 %t10, 16
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 false to i32
  %t14 = mul nsw i32 %t13, 32
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = mul nsw i32 %t16, 64
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 false to i32
  %t20 = mul nsw i32 %t19, 128
  %t21 = add nsw i32 %t18, %t20
  ret i32 %t21
}

$"??$answers@U?$Pair@$0BO@@@@@YAHXZ" = comdat any

