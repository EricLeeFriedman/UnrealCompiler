target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?plain@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"static.29.1", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"static.29.1", align 4
  %t2 = load i32, ptr @"static.28.0", align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"static.28.0", align 4
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v43 = alloca [1 x i8], align 1
  %v44 = alloca i32, align 4
  %t0 = call i32 @"?counter@@YAHXZ"()
  %t1 = call i32 @"?counter@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?from@@YAHH@Z"(i32 1)
  %t5 = add nsw i32 %t3, %t4
  %t6 = call i32 @"?from@@YAHH@Z"(i32 1000)
  %t7 = add nsw i32 %t5, %t6
  %t8 = call ptr @"?object@@YAAEAUP@@XZ"()
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t7, %t9
  %t11 = call ptr @"?object@@YAAEAUP@@XZ"()
  %t12 = getelementptr inbounds i8, ptr %t11, i64 4
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t10, %t13
  %t15 = call ptr @"?slot@@YAPEAHXZ"()
  %t16 = load i32, ptr %t15, align 4
  %t17 = add nsw i32 %t14, %t16
  %t18 = call ptr @"?slot@@YAPEAHXZ"()
  %t19 = load i32, ptr %t18, align 4
  %t20 = mul nsw i32 %t19, 100
  %t21 = add nsw i32 %t17, %t20
  store i32 %t21, ptr %v44, align 4
  %t22 = load i32, ptr %v44, align 4
  %t23 = call i32 @"?plain@@YAHXZ"()
  %t24 = add nsw i32 %t22, %t23
  %t25 = call i32 @"?plain@@YAHXZ"()
  %t26 = mul nsw i32 %t25, 3
  %t27 = add nsw i32 %t24, %t26
  %t28 = call i32 @"?hidden@@YAHXZ"()
  %t29 = add nsw i32 %t27, %t28
  %t30 = call i32 @"?hidden@@YAHXZ"()
  %t31 = add nsw i32 %t29, %t30
  %t32 = call i32 @"?get@C@@SAHXZ"()
  %t33 = add nsw i32 %t31, %t32
  %t34 = call i32 @"?get@C@@SAHXZ"()
  %t35 = mul nsw i32 %t34, 7
  %t36 = add nsw i32 %t33, %t35
  %t37 = call i32 @"?member@C@@QEAAHXZ"(ptr %v43)
  %t38 = add nsw i32 %t36, %t37
  %t39 = call i32 @"?member@C@@QEAAHXZ"(ptr %v43)
  %t40 = mul nsw i32 %t39, 2
  %t41 = add nsw i32 %t38, %t40
  %t42 = call i32 @"??$tick@H@@YAHXZ"()
  %t43 = add nsw i32 %t41, %t42
  %t44 = call i32 @"??$tick@H@@YAHXZ"()
  %t45 = add nsw i32 %t43, %t44
  %t46 = call i64 @"??$tick@_J@@YA_JXZ"()
  %t47 = trunc i64 %t46 to i32
  %t48 = add nsw i32 %t45, %t47
  ret i32 %t48
}

define linkonce_odr dso_local i32 @"?counter@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?n@?1??counter@@YAHXZ@4HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?n@?1??counter@@YAHXZ@4HA", align 4
  %t2 = load i32, ptr @"?n@?1??counter@@YAHXZ@4HA", align 4
  ret i32 %t2
}

$"?counter@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?from@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v17 = alloca i32, align 4
  store i32 %a0, ptr %v17, align 4
  %t0 = load i8, ptr @"?seen@?1??from@@YAHH@Z@4_NA", align 1
  %t1 = trunc i8 %t0 to i1
  %t2 = xor i1 %t1, true
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = zext i1 true to i8
  store i8 %t3, ptr @"?seen@?1??from@@YAHH@Z@4_NA", align 1
  %t4 = load i32, ptr %v17, align 4
  %t5 = load i32, ptr @"?total@?1??from@@YAHH@Z@4HA", align 4
  %t6 = add nsw i32 %t5, %t4
  store i32 %t6, ptr @"?total@?1??from@@YAHH@Z@4HA", align 4
  br label %L2
L2:
  %t7 = load i32, ptr @"?step@?1??from@@YAHH@Z@4HB", align 4
  %t8 = load i32, ptr @"?total@?1??from@@YAHH@Z@4HA", align 4
  %t9 = add nsw i32 %t8, %t7
  store i32 %t9, ptr @"?total@?1??from@@YAHH@Z@4HA", align 4
  %t10 = load i32, ptr @"?total@?1??from@@YAHH@Z@4HA", align 4
  ret i32 %t10
}

$"?from@@YAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"?object@@YAAEAUP@@XZ"() comdat {
L0:
  %t0 = load i32, ptr @"?p@?1??object@@YAAEAUP@@XZ@4U2@A", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?p@?1??object@@YAAEAUP@@XZ@4U2@A", align 4
  %t2 = getelementptr inbounds i8, ptr @"?p@?1??object@@YAAEAUP@@XZ@4U2@A", i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 10
  store i32 %t4, ptr %t2, align 4
  ret ptr @"?p@?1??object@@YAAEAUP@@XZ@4U2@A"
}

$"?object@@YAAEAUP@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?slot@@YAPEAHXZ"() comdat {
L0:
  %t0 = load ptr, ptr @"?kept@?1??slot@@YAPEAHXZ@4PEAHEA", align 8
  %t1 = icmp eq ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  store ptr @"?value@?1??slot@@YAPEAHXZ@4HA", ptr @"?kept@?1??slot@@YAPEAHXZ@4PEAHEA", align 8
  br label %L2
L2:
  %t2 = load ptr, ptr @"?kept@?1??slot@@YAPEAHXZ@4PEAHEA", align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t2, align 4
  %t5 = load ptr, ptr @"?kept@?1??slot@@YAPEAHXZ@4PEAHEA", align 8
  ret ptr %t5
}

$"?slot@@YAPEAHXZ" = comdat any

define internal i32 @"?hidden@@YAHXZ"() {
L0:
  %t0 = sext i32 1 to i64
  %t1 = getelementptr inbounds i8, ptr @"static.31.9", i64 %t0
  %t2 = load i8, ptr %t1, align 1
  %t3 = zext i8 %t2 to i32
  %t4 = add nsw i32 %t3, 3
  %t5 = trunc i32 %t4 to i8
  store i8 %t5, ptr %t1, align 1
  %t6 = sext i32 1 to i64
  %t7 = getelementptr inbounds i8, ptr @"static.31.9", i64 %t6
  %t8 = load i8, ptr %t7, align 1
  %t9 = zext i8 %t8 to i32
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"?get@C@@SAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?inner@?1??get@C@@SAHXZ@4HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?inner@?1??get@C@@SAHXZ@4HA", align 4
  ret i32 %t0
}

$"?get@C@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?member@C@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i64, ptr @"?calls@?1??member@C@@QEAAHXZ@4_JA", align 8
  %t1 = add nsw i64 %t0, 1
  store i64 %t1, ptr @"?calls@?1??member@C@@QEAAHXZ@4_JA", align 8
  %t2 = load i64, ptr @"?calls@?1??member@C@@QEAAHXZ@4_JA", align 8
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"?member@C@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$tick@H@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?t@?1???$tick@H@@YAHXZ@4HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?t@?1???$tick@H@@YAHXZ@4HA", align 4
  %t2 = load i32, ptr @"?t@?1???$tick@H@@YAHXZ@4HA", align 4
  ret i32 %t2
}

$"??$tick@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i64 @"??$tick@_J@@YA_JXZ"() comdat {
L0:
  %t0 = load i64, ptr @"?t@?1???$tick@_J@@YA_JXZ@4_JA", align 8
  %t1 = add nsw i64 %t0, 1
  store i64 %t1, ptr @"?t@?1???$tick@_J@@YA_JXZ@4_JA", align 8
  %t2 = load i64, ptr @"?t@?1???$tick@_J@@YA_JXZ@4_JA", align 8
  ret i64 %t2
}

$"??$tick@_J@@YA_JXZ" = comdat any

@"static.28.0" = internal global i32 5, align 4

@"static.29.1" = internal global i32 7, align 4

$"?n@?1??counter@@YAHXZ@4HA" = comdat any

@"?n@?1??counter@@YAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?total@?1??from@@YAHH@Z@4HA" = comdat any

@"?total@?1??from@@YAHH@Z@4HA" = linkonce_odr dso_local global i32 100, comdat, align 4

$"?seen@?1??from@@YAHH@Z@4_NA" = comdat any

@"?seen@?1??from@@YAHH@Z@4_NA" = linkonce_odr dso_local global i8 0, comdat, align 1

$"?step@?1??from@@YAHH@Z@4HB" = comdat any

@"?step@?1??from@@YAHH@Z@4HB" = linkonce_odr dso_local constant i32 5, comdat, align 4

$"?p@?1??object@@YAAEAUP@@XZ@4U2@A" = comdat any

@"?p@?1??object@@YAAEAUP@@XZ@4U2@A" = linkonce_odr dso_local global [8 x i8] zeroinitializer, comdat, align 4

$"?kept@?1??slot@@YAPEAHXZ@4PEAHEA" = comdat any

@"?kept@?1??slot@@YAPEAHXZ@4PEAHEA" = linkonce_odr dso_local global ptr null, comdat, align 8

$"?value@?1??slot@@YAPEAHXZ@4HA" = comdat any

@"?value@?1??slot@@YAPEAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

@"static.31.9" = internal global [4 x i8] zeroinitializer, align 1

$"?inner@?1??get@C@@SAHXZ@4HA" = comdat any

@"?inner@?1??get@C@@SAHXZ@4HA" = linkonce_odr dso_local global i32 3, comdat, align 4

$"?calls@?1??member@C@@QEAAHXZ@4_JA" = comdat any

@"?calls@?1??member@C@@QEAAHXZ@4_JA" = linkonce_odr dso_local global i64 0, comdat, align 8

$"?t@?1???$tick@H@@YAHXZ@4HA" = comdat any

@"?t@?1???$tick@H@@YAHXZ@4HA" = linkonce_odr dso_local global i32 40, comdat, align 4

$"?t@?1???$tick@_J@@YA_JXZ@4_JA" = comdat any

@"?t@?1???$tick@_J@@YA_JXZ@4_JA" = linkonce_odr dso_local global i64 40, comdat, align 8

