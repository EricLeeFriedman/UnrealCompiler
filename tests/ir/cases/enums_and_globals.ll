target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?counter@@3HA" = dso_local global i32 5, align 4

@"?hidden@@3HA" = internal global i32 3, align 4

@"?flag@@3_NA" = dso_local global i8 1, align 1

@"?big@@3_JA" = dso_local global i64 1099511627776, align 8

@"?small@@3EA" = dso_local global i8 250, align 1

@"?nothing@@3PEAHEA" = dso_local global ptr null, align 8

define dso_local i32 @"?enums@@YAHW4Color@@W4Mode@@@Z"(i32 %a0, i8 %a1) {
L0:
  %v25 = alloca i32, align 4
  %v26 = alloca i8, align 1
  store i32 %a0, ptr %v25, align 4
  store i8 %a1, ptr %v26, align 1
  %t0 = load i32, ptr %v25, align 4
  %t1 = icmp eq i32 %t0, 5
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i8, ptr %v26, align 1
  %t3 = zext i8 %t2 to i32
  br label %L3
L2:
  %t4 = load i32, ptr %v25, align 4
  %t5 = add nsw i32 %t4, 6
  br label %L3
L3:
  %t6 = phi i32 [ %t3, %L1 ], [ %t5, %L2 ]
  ret i32 %t6
}

define dso_local i8 @"?next@@YA?AW4Mode@@W41@@Z"(i8 %a0) {
L0:
  %v28 = alloca i8, align 1
  store i8 %a0, ptr %v28, align 1
  %t0 = load i8, ptr %v28, align 1
  %t1 = zext i8 %t0 to i32
  %t2 = zext i8 1 to i32
  %t3 = icmp eq i32 %t1, %t2
  br i1 %t3, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t4 = phi i8 [ 200, %L1 ], [ 1, %L2 ]
  ret i8 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v33 = alloca i32, align 4
  %t0 = load i8, ptr @"?small@@3EA", align 1
  %t1 = zext i8 %t0 to i32
  %t2 = add nsw i32 %t1, 10
  %t3 = trunc i32 %t2 to i8
  store i8 %t3, ptr @"?small@@3EA", align 1
  %t4 = call i32 @"?enums@@YAHW4Color@@W4Mode@@@Z"(i32 5, i8 200)
  %t5 = call i32 @"?enums@@YAHW4Color@@W4Mode@@@Z"(i32 0, i8 1)
  %t6 = add nsw i32 %t4, %t5
  %t7 = call i8 @"?next@@YA?AW4Mode@@W41@@Z"(i8 1)
  %t8 = zext i8 %t7 to i32
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"?bump@@YAHXZ"()
  %t11 = add nsw i32 %t9, %t10
  %t12 = call i32 @"?bump@@YAHXZ"()
  %t13 = add nsw i32 %t11, %t12
  %t14 = call i32 @"?limit@@YAHXZ"()
  %t15 = add nsw i32 %t13, %t14
  store i32 %t15, ptr %v33, align 4
  %t16 = load i32, ptr %v33, align 4
  %t17 = load i32, ptr @"?counter@@3HA", align 4
  %t18 = add nsw i32 %t16, %t17
  %t19 = load i32, ptr @"?hidden@@3HA", align 4
  %t20 = add nsw i32 %t18, %t19
  %t21 = load i8, ptr @"?flag@@3_NA", align 1
  %t22 = trunc i8 %t21 to i1
  %t23 = zext i1 %t22 to i32
  %t24 = add nsw i32 %t20, %t23
  %t25 = load i64, ptr @"?big@@3_JA", align 8
  %t26 = sext i32 38 to i64
  %t27 = ashr i64 %t25, %t26
  %t28 = trunc i64 %t27 to i32
  %t29 = add nsw i32 %t24, %t28
  %t30 = load i8, ptr @"?small@@3EA", align 1
  %t31 = zext i8 %t30 to i32
  %t32 = add nsw i32 %t29, %t31
  %t33 = load ptr, ptr @"?nothing@@3PEAHEA", align 8
  %t34 = icmp eq ptr %t33, null
  %t35 = zext i1 %t34 to i32
  %t36 = add nsw i32 %t32, %t35
  ret i32 %t36
}

define internal i32 @"?bump@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?hidden@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?hidden@@3HA", align 4
  %t2 = load i32, ptr @"?hidden@@3HA", align 4
  %t3 = load i32, ptr @"?counter@@3HA", align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?counter@@3HA", align 4
  %t5 = add nsw i32 %t2, %t3
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"?limit@@YAHXZ"() comdat {
L0:
  %t0 = mul nsw i32 7, 2
  ret i32 %t0
}

$"?limit@@YAHXZ" = comdat any

