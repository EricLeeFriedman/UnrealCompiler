target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?x@@3HA" = dso_local global i32 4, align 4

@"?y@@3HA" = dso_local global i32 5, align 4

@"?px@@3PEAHEA" = dso_local global <{ ptr }> <{ ptr @"?x@@3HA" }>, align 8

@"?pn@@3PEAHEA" = dso_local global ptr null, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v36 = alloca i32, align 4
  store i32 0, ptr %v36, align 4
  %t0 = load i32, ptr %v36, align 4
  %t1 = mul nsw i32 %t0, 31
  %t2 = call i32 @"??$rd@$1?px@@3PEAHEA@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v36, align 4
  %t4 = load i32, ptr %v36, align 4
  %t5 = mul nsw i32 %t4, 31
  %t6 = call i32 @"??$ar@$1?px@@3PEAHEA@@YAHXZ"()
  %t7 = add nsw i32 %t5, %t6
  store i32 %t7, ptr %v36, align 4
  %t8 = load i32, ptr %v36, align 4
  %t9 = mul nsw i32 %t8, 31
  %t10 = call i32 @"?go@?$U@$1?px@@3PEAHEA@@QEAAHXZ"(ptr %m0)
  %t11 = add nsw i32 %t9, %t10
  store i32 %t11, ptr %v36, align 4
  %t12 = load i32, ptr %v36, align 4
  %t13 = mul nsw i32 %t12, 31
  %t14 = load ptr, ptr @"?px@@3PEAHEA", align 8
  %t15 = load i32, ptr %t14, align 4
  %t16 = add nsw i32 %t13, %t15
  store i32 %t16, ptr %v36, align 4
  %t17 = load i32, ptr %v36, align 4
  %t18 = mul nsw i32 %t17, 31
  %t19 = call i32 @"??$rd@$1?cpx@@3QEAHEA@@YAHXZ"()
  %t20 = add nsw i32 %t18, %t19
  store i32 %t20, ptr %v36, align 4
  %t21 = load i32, ptr %v36, align 4
  %t22 = mul nsw i32 %t21, 31
  %t23 = call i32 @"??$ar@$1?pn@@3PEAHEA@@YAHXZ"()
  %t24 = add nsw i32 %t22, %t23
  store i32 %t24, ptr %v36, align 4
  %t25 = load i32, ptr %v36, align 4
  %t26 = mul nsw i32 %t25, 31
  %t27 = call i32 @"??$isn@$1?np@@3QEBHEB@@YAHXZ"()
  %t28 = add nsw i32 %t26, %t27
  store i32 %t28, ptr %v36, align 4
  %t29 = load i32, ptr %v36, align 4
  %t30 = mul nsw i32 %t29, 31
  %t31 = call i32 @"??$val@$1?y@@3HA@@YAHXZ"()
  %t32 = add nsw i32 %t30, %t31
  store i32 %t32, ptr %v36, align 4
  %t33 = load i32, ptr %v36, align 4
  %t34 = mul nsw i32 %t33, 31
  %t35 = call i32 @"??$val@$0A@@@YAHXZ"()
  %t36 = add nsw i32 %t34, %t35
  store i32 %t36, ptr %v36, align 4
  %t37 = load i32, ptr %v36, align 4
  ret i32 %t37
}

define linkonce_odr dso_local i32 @"??$rd@$1?px@@3PEAHEA@@YAHXZ"() comdat {
L0:
  %t0 = load ptr, ptr @"?px@@3PEAHEA", align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??$rd@$1?px@@3PEAHEA@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ar@$1?px@@3PEAHEA@@YAHXZ"() comdat {
L0:
  %t0 = load ptr, ptr @"?px@@3PEAHEA", align 8
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr @"?px@@3PEAHEA", align 8
  %t3 = load i32, ptr %t2, align 4
  br label %L3
L2:
  %t4 = sub nsw i32 0, 1
  br label %L3
L3:
  %t5 = phi i32 [ %t3, %L1 ], [ %t4, %L2 ]
  ret i32 %t5
}

$"??$ar@$1?px@@3PEAHEA@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?go@?$U@$1?px@@3PEAHEA@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr @"?y@@3HA", ptr @"?px@@3PEAHEA", align 8
  %t0 = load ptr, ptr @"?px@@3PEAHEA", align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?go@?$U@$1?px@@3PEAHEA@@QEAAHXZ" = comdat any

define internal i32 @"??$rd@$1?cpx@@3QEAHEA@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?x@@3HA", align 4
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"??$ar@$1?pn@@3PEAHEA@@YAHXZ"() comdat {
L0:
  %t0 = load ptr, ptr @"?pn@@3PEAHEA", align 8
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr @"?pn@@3PEAHEA", align 8
  %t3 = load i32, ptr %t2, align 4
  br label %L3
L2:
  %t4 = sub nsw i32 0, 1
  br label %L3
L3:
  %t5 = phi i32 [ %t3, %L1 ], [ %t4, %L2 ]
  ret i32 %t5
}

$"??$ar@$1?pn@@3PEAHEA@@YAHXZ" = comdat any

define internal i32 @"??$isn@$1?np@@3QEBHEB@@YAHXZ"() {
L0:
  %t0 = icmp eq ptr null, null
  %t1 = zext i1 %t0 to i32
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"??$val@$1?y@@3HA@@YAHXZ"() comdat {
L0:
  %t0 = icmp ne ptr @"?y@@3HA", null
  br i1 %t0, label %L1, label %L2
L1:
  %t1 = load i32, ptr @"?y@@3HA", align 4
  br label %L3
L2:
  %t2 = sub nsw i32 0, 2
  br label %L3
L3:
  %t3 = phi i32 [ %t1, %L1 ], [ %t2, %L2 ]
  ret i32 %t3
}

$"??$val@$1?y@@3HA@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$val@$0A@@@YAHXZ"() comdat {
L0:
  %t0 = icmp ne ptr null, null
  br i1 %t0, label %L1, label %L2
L1:
  %t1 = load i32, ptr null, align 4
  br label %L3
L2:
  %t2 = sub nsw i32 0, 2
  br label %L3
L3:
  %t3 = phi i32 [ %t1, %L1 ], [ %t2, %L2 ]
  ret i32 %t3
}

$"??$val@$0A@@@YAHXZ" = comdat any

