target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?a@@YAHAEBH@Z"(ptr %a0) {
L0:
  %v26 = alloca ptr, align 8
  store ptr %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %v26, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

define dso_local i32 @"?b@@YAH$$QEAH@Z"(ptr %a0) {
L0:
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %v28, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 5
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v28, align 8
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

define dso_local i32 @"?c@@YAHAEBQEAH@Z"(ptr %a0) {
L0:
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %v30, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp eq ptr %t1, null
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 3, %L1 ], [ 4, %L2 ]
  ret i32 %t3
}

define dso_local i32 @"?d@@YAHAEBN@Z"(ptr %a0) {
L0:
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %v32, align 8
  %t1 = load double, ptr %t0, align 8
  %t2 = sitofp i32 2 to double
  %t3 = fmul double %t1, %t2
  %t4 = fptosi double %t3 to i32
  %t5 = add nsw i32 %t4, 6
  ret i32 %t5
}

define dso_local i32 @"?f@@YAHAEBW4E@@@Z"(ptr %a0) {
L0:
  %v34 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 7
  ret i32 %t2
}

define dso_local i32 @"?g@@YAHAEBQEQM@@H@Z"(ptr %a0) {
L0:
  %v36 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  %t0 = load ptr, ptr %v36, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp eq i32 %t1, -1
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 8, %L1 ], [ 9, %L2 ]
  ret i32 %t3
}

define dso_local i32 @"?h@@YAHAEBQ6AHH@Z@Z"(ptr %a0) {
L0:
  %v38 = alloca ptr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %v38, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 1, %L1 ], [ 10, %L2 ]
  ret i32 %t3
}

define dso_local i32 @"?k@@YAHAEB_N@Z"(ptr %a0) {
L0:
  %v40 = alloca ptr, align 8
  store ptr %a0, ptr %v40, align 8
  %t0 = load ptr, ptr %v40, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 11, %L1 ], [ 12, %L2 ]
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [8 x i8], align 8
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [4 x i8], align 4
  %m8 = alloca [8 x i8], align 8
  %m9 = alloca [1 x i8], align 1
  %v48 = alloca ptr, align 8
  %v49 = alloca ptr, align 8
  %v50 = alloca i32, align 4
  store i32 0, ptr %m0, align 4
  store ptr %m0, ptr %v48, align 8
  store i32 41, ptr %m1, align 4
  store ptr %m1, ptr %v49, align 8
  store i32 0, ptr %m2, align 4
  %t0 = call i32 @"?a@@YAHAEBH@Z"(ptr %m2)
  store i32 0, ptr %m3, align 4
  %t1 = call i32 @"?b@@YAH$$QEAH@Z"(ptr %m3)
  %t2 = mul nsw i32 %t1, 3
  %t3 = add nsw i32 %t0, %t2
  store ptr null, ptr %m4, align 8
  %t4 = call i32 @"?c@@YAHAEBQEAH@Z"(ptr %m4)
  %t5 = mul nsw i32 %t4, 5
  %t6 = add nsw i32 %t3, %t5
  store double 0.0, ptr %m5, align 8
  %t7 = call i32 @"?d@@YAHAEBN@Z"(ptr %m5)
  %t8 = mul nsw i32 %t7, 7
  %t9 = add nsw i32 %t6, %t8
  store i32 0, ptr %m6, align 4
  %t10 = call i32 @"?f@@YAHAEBW4E@@@Z"(ptr %m6)
  %t11 = mul nsw i32 %t10, 11
  %t12 = add nsw i32 %t9, %t11
  store i32 -1, ptr %m7, align 4
  %t13 = call i32 @"?g@@YAHAEBQEQM@@H@Z"(ptr %m7)
  %t14 = mul nsw i32 %t13, 13
  %t15 = add nsw i32 %t12, %t14
  store ptr null, ptr %m8, align 8
  %t16 = call i32 @"?h@@YAHAEBQ6AHH@Z@Z"(ptr %m8)
  %t17 = mul nsw i32 %t16, 17
  %t18 = add nsw i32 %t15, %t17
  store i8 0, ptr %m9, align 1
  %t19 = call i32 @"?k@@YAHAEB_N@Z"(ptr %m9)
  %t20 = mul nsw i32 %t19, 19
  %t21 = add nsw i32 %t18, %t20
  store i32 %t21, ptr %v50, align 4
  %t22 = load i32, ptr %v50, align 4
  %t23 = mul nsw i32 %t22, 31
  %t24 = load ptr, ptr %v48, align 8
  %t25 = load i32, ptr %t24, align 4
  %t26 = add nsw i32 %t23, %t25
  %t27 = load ptr, ptr %v49, align 8
  %t28 = load i32, ptr %t27, align 4
  %t29 = add nsw i32 %t26, %t28
  %t30 = call i32 @"??$call@AEBH@@YAHP6AHAEBH@Z@Z"(ptr @"?a@@YAHAEBH@Z")
  %t31 = add nsw i32 %t29, %t30
  %t32 = call i32 @"??$call@$$QEAH@@YAHP6AH$$QEAH@Z@Z"(ptr @"?b@@YAH$$QEAH@Z")
  %t33 = add nsw i32 %t31, %t32
  %t34 = call i32 @"??$call@AEBQEAH@@YAHP6AHAEBQEAH@Z@Z"(ptr @"?c@@YAHAEBQEAH@Z")
  %t35 = add nsw i32 %t33, %t34
  %t36 = call i32 @"??$call@AEBN@@YAHP6AHAEBN@Z@Z"(ptr @"?d@@YAHAEBN@Z")
  %t37 = add nsw i32 %t35, %t36
  %t38 = call i32 @"??$call@AEB_N@@YAHP6AHAEB_N@Z@Z"(ptr @"?k@@YAHAEB_N@Z")
  %t39 = add nsw i32 %t37, %t38
  ret i32 %t39
}

define linkonce_odr dso_local i32 @"??$call@AEBH@@YAHP6AHAEBH@Z@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v44 = alloca ptr, align 8
  store ptr %a0, ptr %v44, align 8
  %t0 = load ptr, ptr %v44, align 8
  store i32 0, ptr %m0, align 4
  %t1 = call i32 %t0(ptr %m0)
  ret i32 %t1
}

$"??$call@AEBH@@YAHP6AHAEBH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@$$QEAH@@YAHP6AH$$QEAH@Z@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v44 = alloca ptr, align 8
  store ptr %a0, ptr %v44, align 8
  %t0 = load ptr, ptr %v44, align 8
  store i32 0, ptr %m0, align 4
  %t1 = call i32 %t0(ptr %m0)
  ret i32 %t1
}

$"??$call@$$QEAH@@YAHP6AH$$QEAH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@AEBQEAH@@YAHP6AHAEBQEAH@Z@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v44 = alloca ptr, align 8
  store ptr %a0, ptr %v44, align 8
  %t0 = load ptr, ptr %v44, align 8
  store ptr null, ptr %m0, align 8
  %t1 = call i32 %t0(ptr %m0)
  ret i32 %t1
}

$"??$call@AEBQEAH@@YAHP6AHAEBQEAH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@AEBN@@YAHP6AHAEBN@Z@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v44 = alloca ptr, align 8
  store ptr %a0, ptr %v44, align 8
  %t0 = load ptr, ptr %v44, align 8
  store double 0.0, ptr %m0, align 8
  %t1 = call i32 %t0(ptr %m0)
  ret i32 %t1
}

$"??$call@AEBN@@YAHP6AHAEBN@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@AEB_N@@YAHP6AHAEB_N@Z@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v44 = alloca ptr, align 8
  store ptr %a0, ptr %v44, align 8
  %t0 = load ptr, ptr %v44, align 8
  store i8 0, ptr %m0, align 1
  %t1 = call i32 %t0(ptr %m0)
  ret i32 %t1
}

$"??$call@AEB_N@@YAHP6AHAEB_N@Z@Z" = comdat any

