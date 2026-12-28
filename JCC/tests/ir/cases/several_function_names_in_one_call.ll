target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?fo@@YAHH@Z"(i32 %a0) {
L0:
  %v25 = alloca i32, align 4
  store i32 %a0, ptr %v25, align 4
  %t0 = load i32, ptr %v25, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?fo@@YAH_J@Z"(i64 %a0) {
L0:
  %v27 = alloca i64, align 8
  store i64 %a0, ptr %v27, align 8
  %t0 = sub nsw i32 0, 1
  ret i32 %t0
}

define dso_local i32 @"?two@@YAHP6AHH@Z0@Z"(ptr %a0, ptr %a1) {
L0:
  %v30 = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v30, align 8
  store ptr %a1, ptr %v32, align 8
  %t0 = load ptr, ptr %v30, align 8
  %t1 = call i32 %t0(i32 1)
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %v32, align 8
  %t4 = call i32 %t3(i32 1)
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define dso_local i32 @"?mixed@@YAHAEBUX@@P6ANN@Z$$QEAU1@A6AHH@Z@Z"(ptr %a0, ptr %a1, ptr %a2, ptr %a3) {
L0:
  %v34 = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  store ptr %a1, ptr %v36, align 8
  store ptr %a2, ptr %v37, align 8
  store ptr %a3, ptr %v39, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 100
  %t3 = load ptr, ptr %v36, align 8
  %t4 = call double %t3(double 0x4000000000000000)
  %t5 = fptosi double %t4 to i32
  %t6 = add nsw i32 %t2, %t5
  %t7 = load ptr, ptr %v37, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t6, %t8
  %t10 = load ptr, ptr %v39, align 8
  %t11 = call i32 %t10(i32 1)
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

define dso_local i32 @"?check@@YAHHH@Z"(i32 %a0, i32 %a1) {
L0:
  %v49 = alloca i32, align 4
  %v50 = alloca i32, align 4
  store i32 %a0, ptr %v49, align 4
  store i32 %a1, ptr %v50, align 4
  %t0 = load i32, ptr %v49, align 4
  %t1 = load i32, ptr %v50, align 4
  %t2 = icmp eq i32 %t0, %t1
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 0, %L1 ], [ 1, %L2 ]
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %v53 = alloca i32, align 4
  %v54 = alloca [4 x i8], align 4
  %v55 = alloca [4 x i8], align 4
  %t0 = call i32 @"?two@@YAHP6AHH@Z0@Z"(ptr @"??$tf@H@@YAHH@Z", ptr @"??$tg@H@@YAHH@Z")
  %t1 = call i32 @"?check@@YAHHH@Z"(i32 %t0, i32 62)
  %t2 = call i32 @"?two@@YAHP6AHH@Z0@Z"(ptr @"??$tg@H@@YAHH@Z", ptr @"??$tf@H@@YAHH@Z")
  %t3 = call i32 @"?check@@YAHHH@Z"(i32 %t2, i32 26)
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?two@@YAHP6AHH@Z0@Z"(ptr @"??$tf@H@@YAHH@Z", ptr @"?fo@@YAHH@Z")
  %t6 = call i32 @"?check@@YAHHH@Z"(i32 %t5, i32 62)
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"?two@@YAHP6AHH@Z0@Z"(ptr @"?fo@@YAHH@Z", ptr @"??$tg@H@@YAHH@Z")
  %t9 = call i32 @"?check@@YAHHH@Z"(i32 %t8, i32 22)
  %t10 = add nsw i32 %t7, %t9
  store i32 %t10, ptr %v53, align 4
  %t11 = call ptr @"??0X@@QEAA@P6AHH@Z@Z"(ptr %m0, ptr @"?fo@@YAHH@Z")
  %t12 = call ptr @"??0X@@QEAA@P6AHH@Z@Z"(ptr %m1, ptr @"??$tf@H@@YAHH@Z")
  %t13 = call i32 @"?mixed@@YAHAEBUX@@P6ANN@Z$$QEAU1@A6AHH@Z@Z"(ptr %m1, ptr @"??$tg@N@@YANN@Z", ptr %m0, ptr @"??$tg@H@@YAHH@Z")
  %t14 = call i32 @"?check@@YAHHH@Z"(i32 %t13, i32 810)
  %t15 = call ptr @"??0X@@QEAA@P6AHH@Z@Z"(ptr %m2, ptr @"??$tf@H@@YAHH@Z")
  %t16 = call ptr @"??0X@@QEAA@P6AHH@Z@Z"(ptr %m3, ptr @"?fo@@YAHH@Z")
  %t17 = call i32 @"?mixed@@YAHAEBUX@@P6ANN@Z$$QEAU1@A6AHH@Z@Z"(ptr %m3, ptr @"??$tg@N@@YANN@Z", ptr %m2, ptr @"??$tf@H@@YAHH@Z")
  %t18 = call i32 @"?check@@YAHHH@Z"(i32 %t17, i32 418)
  %t19 = add nsw i32 %t14, %t18
  %t20 = load i32, ptr %v53, align 4
  %t21 = add nsw i32 %t20, %t19
  store i32 %t21, ptr %v53, align 4
  %t22 = call i32 @"??$deduced@H@@YAHHP6AHH@Z0@Z"(i32 3, ptr @"??$tf@H@@YAHH@Z", ptr @"?fo@@YAHH@Z")
  %t23 = call i32 @"?check@@YAHHH@Z"(i32 %t22, i32 13)
  %t24 = call i32 @"??$deduced@H@@YAHHP6AHH@Z0@Z"(i32 3, ptr @"??$tf@H@@YAHH@Z", ptr @"??$tf@H@@YAHH@Z")
  %t25 = call i32 @"?check@@YAHHH@Z"(i32 %t24, i32 17)
  %t26 = add nsw i32 %t23, %t25
  %t27 = load i32, ptr %v53, align 4
  %t28 = add nsw i32 %t27, %t26
  store i32 %t28, ptr %v53, align 4
  %t29 = call ptr @"??0X@@QEAA@P6AHH@Z@Z"(ptr %v54, ptr @"??$tf@H@@YAHH@Z")
  %t30 = call ptr @"??0X@@QEAA@P6AHH@Z@Z"(ptr %v55, ptr @"?fo@@YAHH@Z")
  %t31 = load i32, ptr %v54, align 4
  %t32 = mul nsw i32 %t31, 10
  %t33 = load i32, ptr %v55, align 4
  %t34 = add nsw i32 %t32, %t33
  %t35 = call i32 @"?check@@YAHHH@Z"(i32 %t34, i32 84)
  %t36 = load i32, ptr %v53, align 4
  %t37 = add nsw i32 %t36, %t35
  store i32 %t37, ptr %v53, align 4
  %t38 = load i32, ptr %v53, align 4
  ret i32 %t38
}

define linkonce_odr dso_local i32 @"??$tg@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v22 = alloca i32, align 4
  store i32 %a0, ptr %v22, align 4
  %t0 = load i32, ptr %v22, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

$"??$tg@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$tf@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v18 = alloca i32, align 4
  store i32 %a0, ptr %v18, align 4
  %t0 = load i32, ptr %v18, align 4
  %t1 = add nsw i32 %t0, 5
  ret i32 %t1
}

$"??$tf@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0X@@QEAA@P6AHH@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v15, align 8
  %t3 = call i32 %t2(i32 3)
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0X@@QEAA@P6AHH@Z@Z" = comdat any

define linkonce_odr dso_local double @"??$tg@N@@YANN@Z"(double %a0) comdat {
L0:
  %v22 = alloca double, align 8
  store double %a0, ptr %v22, align 8
  %t0 = load double, ptr %v22, align 8
  %t1 = sitofp i32 2 to double
  %t2 = fmul double %t0, %t1
  ret double %t2
}

$"??$tg@N@@YANN@Z" = comdat any

define linkonce_odr dso_local i32 @"??$deduced@H@@YAHHP6AHH@Z0@Z"(i32 %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v42 = alloca i32, align 4
  %v44 = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  store i32 %a0, ptr %v42, align 4
  store ptr %a1, ptr %v44, align 8
  store ptr %a2, ptr %v46, align 8
  %t0 = load i32, ptr %v42, align 4
  %t1 = load ptr, ptr %v44, align 8
  %t2 = call i32 %t1(i32 1)
  %t3 = add nsw i32 %t0, %t2
  %t4 = load ptr, ptr %v46, align 8
  %t5 = load i32, ptr %v42, align 4
  %t6 = call i32 %t4(i32 %t5)
  %t7 = add nsw i32 %t3, %t6
  ret i32 %t7
}

$"??$deduced@H@@YAHHP6AHH@Z0@Z" = comdat any

