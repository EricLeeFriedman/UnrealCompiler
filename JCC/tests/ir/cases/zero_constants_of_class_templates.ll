target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v34 = alloca ptr, align 8
  %t0 = load i32, ptr @"?z@?$S@H@@2HA", align 4
  %t1 = add nsw i32 %t0, 2
  store i32 %t1, ptr @"?z@?$S@H@@2HA", align 4
  %t2 = sext i32 1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr @"?a@?$S@H@@2PAHA", i64 %t3
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, 3
  store i32 %t6, ptr %t4, align 4
  %t7 = load i32, ptr @"??$counted@H@@3HA", align 4
  %t8 = add nsw i32 %t7, 4
  store i32 %t8, ptr @"??$counted@H@@3HA", align 4
  store i32 6, ptr @"??$held@H@@3UM@@B", align 4
  store ptr @"?c@?$S@H@@2HB", ptr %v34, align 8
  %t9 = load i32, ptr @"?z@?$S@H@@2HA", align 4
  %t10 = sext i32 1 to i64
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr @"?a@?$S@H@@2PAHA", i64 %t11
  %t13 = load i32, ptr %t12, align 4
  %t14 = mul nsw i32 %t13, 10
  %t15 = add nsw i32 %t9, %t14
  %t16 = load i32, ptr @"??$counted@H@@3HA", align 4
  %t17 = mul nsw i32 %t16, 100
  %t18 = add nsw i32 %t15, %t17
  %t19 = load i32, ptr @"??$held@H@@3UM@@B", align 4
  %t20 = mul nsw i32 %t19, 1000
  %t21 = add nsw i32 %t18, %t20
  %t22 = load ptr, ptr %v34, align 8
  %t23 = load i32, ptr %t22, align 4
  %t24 = add nsw i32 %t21, %t23
  %t25 = load ptr, ptr @"?p@?$S@H@@2QEAHEA", align 8
  %t26 = icmp eq ptr %t25, null
  %t27 = zext i1 %t26 to i32
  %t28 = add nsw i32 %t24, %t27
  %t29 = sext i32 1 to i64
  %t30 = mul i64 %t29, 4
  %t31 = getelementptr inbounds i8, ptr @"?b@?$S@H@@2QBHB", i64 %t30
  %t32 = load i32, ptr %t31, align 4
  %t33 = add nsw i32 %t28, %t32
  %t34 = load double, ptr @"?d@?$S@H@@2NB", align 8
  %t35 = fptosi double %t34 to i32
  %t36 = add nsw i32 %t33, %t35
  %t37 = load i32, ptr @"??$zero@D@@3HB", align 4
  %t38 = add nsw i32 %t36, %t37
  ret i32 %t38
}

$"?a@?$S@H@@2PAHA" = comdat any

@"?a@?$S@H@@2PAHA" = linkonce_odr dso_local global [12 x i8] c"\00\00\00\00\00\00\00\00\00\00\00\00", comdat, align 4

$"??$held@H@@3UM@@B" = comdat any

@"??$held@H@@3UM@@B" = linkonce_odr dso_local global [4 x i8] c"\00\00\00\00", comdat, align 4

$"?b@?$S@H@@2QBHB" = comdat any

@"?b@?$S@H@@2QBHB" = linkonce_odr dso_local constant [8 x i8] c"\00\00\00\00\00\00\00\00", comdat, align 4

$"?z@?$S@H@@2HA" = comdat any

@"?z@?$S@H@@2HA" = linkonce_odr dso_local global i32 zeroinitializer, comdat, align 4

$"??$counted@H@@3HA" = comdat any

@"??$counted@H@@3HA" = linkonce_odr dso_local global i32 zeroinitializer, comdat, align 4

$"?c@?$S@H@@2HB" = comdat any

@"?c@?$S@H@@2HB" = linkonce_odr dso_local constant i32 zeroinitializer, comdat, align 4

$"?p@?$S@H@@2QEAHEA" = comdat any

@"?p@?$S@H@@2QEAHEA" = linkonce_odr dso_local constant ptr zeroinitializer, comdat, align 8

$"?d@?$S@H@@2NB" = comdat any

@"?d@?$S@H@@2NB" = linkonce_odr dso_local constant double zeroinitializer, comdat, align 8

$"??$zero@D@@3HB" = comdat any

@"??$zero@D@@3HB" = linkonce_odr dso_local constant i32 zeroinitializer, comdat, align 4

