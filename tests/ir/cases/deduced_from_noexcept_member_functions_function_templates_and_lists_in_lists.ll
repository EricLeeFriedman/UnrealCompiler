target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?chosen@@YAHP8C@@EAAXX_E@Z"(ptr %a0) {
L0:
  %v39 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  ret i32 4
}

define dso_local i32 @"?chosen@@YAHP8C@@EAAXXZ@Z"(ptr %a0) {
L0:
  %v41 = alloca ptr, align 8
  store ptr %a0, ptr %v41, align 8
  ret i32 5
}

define dso_local i32 @"?inc@@YAHH@Z"(i32 %a0) {
L0:
  %v66 = alloca i32, align 4
  store i32 %a0, ptr %v66, align 4
  %t0 = load i32, ptr %v66, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local double @"?mix@@YANNH@Z"(double %a0, i32 %a1) {
L0:
  %v68 = alloca double, align 8
  %v69 = alloca i32, align 4
  store double %a0, ptr %v68, align 8
  store i32 %a1, ptr %v69, align 4
  %t0 = load double, ptr %v68, align 8
  %t1 = load i32, ptr %v69, align 4
  %t2 = sitofp i32 %t1 to double
  %t3 = fadd double %t0, %t2
  ret double %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [32 x i8], align 8
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [16 x i8], align 8
  %m5 = alloca [32 x i8], align 8
  %m6 = alloca [8 x i8], align 8
  %m7 = alloca [16 x i8], align 8
  %v72 = alloca i32, align 4
  %v73 = alloca i32, align 4
  %v74 = alloca i32, align 4
  %v75 = alloca i32, align 4
  %v77 = alloca ptr, align 8
  %v80 = alloca ptr, align 8
  %v82 = alloca ptr, align 8
  %v83 = alloca ptr, align 8
  %v86 = alloca i32, align 4
  %t0 = call i32 @"??$member@UC@@@@YAHP8C@@EBAXX_E@Z"(ptr @"?a@C@@QEBAXXZ")
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"??$member@UC@@@@YAHP8C@@EBAXXZ@Z"(ptr @"?b@C@@QEBAXXZ")
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"??$member@UC@@@@YAHP8C@@EAAXXZ@Z"(ptr @"?c@C@@QEAAXXZ")
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"??$member@UC@@@@YAHP8C@@EAAXXZ@Z"(ptr @"?d@C@@QEAAXXZ")
  %t9 = add nsw i32 %t7, %t8
  store i32 %t9, ptr %v72, align 4
  %t10 = call i32 @"?chosen@@YAHP8C@@EAAXX_E@Z"(ptr @"?c@C@@QEAAXXZ")
  %t11 = mul nsw i32 %t10, 10
  %t12 = call i32 @"?chosen@@YAHP8C@@EAAXXZ@Z"(ptr @"?d@C@@QEAAXXZ")
  %t13 = add nsw i32 %t11, %t12
  store i32 %t13, ptr %v73, align 4
  %t14 = call i32 @"??$apply@D@@YAHP6AHD@ZD@Z"(ptr @"??$twice@D@@YAHD@Z", i8 97)
  %t15 = call i32 @"??$apply_after@D@@YAHDP6AHD@Z@Z"(i8 98, ptr @"??$twice@D@@YAHD@Z")
  %t16 = add nsw i32 %t14, %t15
  store i32 %t16, ptr %v74, align 4
  store i32 1, ptr %m2, align 4
  %t17 = getelementptr inbounds i8, ptr %m2, i64 4
  store i32 2, ptr %t17, align 4
  store ptr %m2, ptr %m1, align 8
  %t18 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 2, ptr %t18, align 8
  %t19 = getelementptr inbounds i8, ptr %m1, i64 16
  store i32 3, ptr %m3, align 4
  store ptr %m3, ptr %t19, align 8
  %t20 = getelementptr inbounds i8, ptr %t19, i64 8
  store i64 1, ptr %t20, align 8
  store ptr %m1, ptr %m0, align 8
  %t21 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 2, ptr %t21, align 8
  %t22 = call i32 @"??$rows@H@@YAHU?$initializer_list@U?$initializer_list@H@std@@@std@@@Z"(ptr %m0)
  store double 0x3FF0000000000000, ptr %m6, align 8
  store ptr %m6, ptr %m5, align 8
  %t23 = getelementptr inbounds i8, ptr %m5, i64 8
  store i64 1, ptr %t23, align 8
  %t24 = getelementptr inbounds i8, ptr %m5, i64 16
  store double 0x4000000000000000, ptr %m7, align 8
  %t25 = getelementptr inbounds i8, ptr %m7, i64 8
  store double 0x4008000000000000, ptr %t25, align 8
  store ptr %m7, ptr %t24, align 8
  %t26 = getelementptr inbounds i8, ptr %t24, i64 8
  store i64 2, ptr %t26, align 8
  store ptr %m5, ptr %m4, align 8
  %t27 = getelementptr inbounds i8, ptr %m4, i64 8
  store i64 2, ptr %t27, align 8
  %t28 = call i32 @"??$rows@N@@YAHU?$initializer_list@U?$initializer_list@N@std@@@std@@@Z"(ptr %m4)
  %t29 = add nsw i32 %t22, %t28
  store i32 %t29, ptr %v75, align 4
  store ptr @"?inc@@YAHH@Z", ptr %v77, align 8
  store ptr @"?mix@@YANNH@Z", ptr %v80, align 8
  store ptr @"?inc@@YAHH@Z", ptr %v82, align 8
  store ptr @"?inc@@YAHH@Z", ptr %v83, align 8
  %t30 = load ptr, ptr %v77, align 8
  %t31 = call i32 %t30(i32 3)
  %t32 = mul nsw i32 %t31, 100
  %t33 = load ptr, ptr %v80, align 8
  %t34 = call double %t33(double 0x3FF8000000000000, i32 2)
  %t35 = fptosi double %t34 to i32
  %t36 = mul nsw i32 %t35, 10
  %t37 = add nsw i32 %t32, %t36
  %t38 = load ptr, ptr %v82, align 8
  %t39 = call i32 %t38(i32 1)
  %t40 = add nsw i32 %t37, %t39
  %t41 = load ptr, ptr %v83, align 8
  %t42 = call i32 %t41(i32 4)
  %t43 = add nsw i32 %t40, %t42
  %t44 = load ptr, ptr @"static.85.0", align 8
  %t45 = call i32 %t44(i32 0)
  %t46 = add nsw i32 %t43, %t45
  store i32 %t46, ptr %v86, align 4
  %t47 = load i32, ptr %v72, align 4
  %t48 = load i32, ptr %v73, align 4
  %t49 = mul nsw i32 %t48, 3
  %t50 = add nsw i32 %t47, %t49
  %t51 = load i32, ptr %v74, align 4
  %t52 = mul nsw i32 %t51, 5
  %t53 = add nsw i32 %t50, %t52
  %t54 = load i32, ptr %v75, align 4
  %t55 = mul nsw i32 %t54, 7
  %t56 = add nsw i32 %t53, %t55
  %t57 = load i32, ptr %v86, align 4
  %t58 = mul nsw i32 %t57, 11
  %t59 = add nsw i32 %t56, %t58
  ret i32 %t59
}

define linkonce_odr dso_local void @"?a@C@@QEBAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?a@C@@QEBAXXZ" = comdat any

define linkonce_odr dso_local i32 @"??$member@UC@@@@YAHP8C@@EBAXX_E@Z"(ptr %a0) comdat {
L0:
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  ret i32 1
}

$"??$member@UC@@@@YAHP8C@@EBAXX_E@Z" = comdat any

define linkonce_odr dso_local void @"?b@C@@QEBAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?b@C@@QEBAXXZ" = comdat any

define linkonce_odr dso_local i32 @"??$member@UC@@@@YAHP8C@@EBAXXZ@Z"(ptr %a0) comdat {
L0:
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v32, align 8
  ret i32 2
}

$"??$member@UC@@@@YAHP8C@@EBAXXZ@Z" = comdat any

define linkonce_odr dso_local void @"?c@C@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?c@C@@QEAAXXZ" = comdat any

define linkonce_odr dso_local i32 @"??$member@UC@@@@YAHP8C@@EAAXXZ@Z"(ptr %a0) comdat {
L0:
  %v36 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  ret i32 3
}

$"??$member@UC@@@@YAHP8C@@EAAXXZ@Z" = comdat any

define linkonce_odr dso_local void @"?d@C@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?d@C@@QEAAXXZ" = comdat any

define linkonce_odr dso_local i32 @"??$twice@D@@YAHD@Z"(i8 %a0) comdat {
L0:
  %v56 = alloca i8, align 1
  store i8 %a0, ptr %v56, align 1
  %t0 = load i8, ptr %v56, align 1
  %t1 = sext i8 %t0 to i32
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

$"??$twice@D@@YAHD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$apply@D@@YAHP6AHD@ZD@Z"(ptr %a0, i8 %a1) comdat {
L0:
  %v45 = alloca ptr, align 8
  %v46 = alloca i8, align 1
  store ptr %a0, ptr %v45, align 8
  store i8 %a1, ptr %v46, align 1
  %t0 = load ptr, ptr %v45, align 8
  %t1 = load i8, ptr %v46, align 1
  %t2 = call i32 %t0(i8 %t1)
  ret i32 %t2
}

$"??$apply@D@@YAHP6AHD@ZD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$apply_after@D@@YAHDP6AHD@Z@Z"(i8 %a0, ptr %a1) comdat {
L0:
  %v50 = alloca i8, align 1
  %v52 = alloca ptr, align 8
  store i8 %a0, ptr %v50, align 1
  store ptr %a1, ptr %v52, align 8
  %t0 = load ptr, ptr %v52, align 8
  %t1 = load i8, ptr %v50, align 1
  %t2 = call i32 %t0(i8 %t1)
  %t3 = add nsw i32 %t2, 1
  ret i32 %t3
}

$"??$apply_after@D@@YAHDP6AHD@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$rows@H@@YAHU?$initializer_list@U?$initializer_list@H@std@@@std@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %v60 = alloca ptr, align 8
  %v63 = alloca i32, align 4
  %v64 = alloca ptr, align 8
  %v65 = alloca i32, align 4
  store ptr %a0, ptr %v60, align 8
  store i32 0, ptr %v63, align 4
  %t0 = load ptr, ptr %v60, align 8
  %t1 = call ptr @"?begin@?$initializer_list@U?$initializer_list@H@std@@@std@@QEBAPEBU?$initializer_list@H@2@XZ"(ptr %t0)
  store ptr %t1, ptr %m0, align 8
  %t2 = call ptr @"?end@?$initializer_list@U?$initializer_list@H@std@@@std@@QEBAPEBU?$initializer_list@H@2@XZ"(ptr %t0)
  store ptr %t2, ptr %m1, align 8
  br label %L1
L1:
  %t3 = load ptr, ptr %m0, align 8
  %t4 = load ptr, ptr %m1, align 8
  %t5 = icmp ne ptr %t3, %t4
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = load ptr, ptr %m0, align 8
  store ptr %t6, ptr %v64, align 8
  %t7 = load ptr, ptr %v64, align 8
  %t8 = call ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t7)
  store ptr %t8, ptr %m2, align 8
  %t9 = call ptr @"?end@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t7)
  store ptr %t9, ptr %m3, align 8
  br label %L5
L5:
  %t10 = load ptr, ptr %m2, align 8
  %t11 = load ptr, ptr %m3, align 8
  %t12 = icmp ne ptr %t10, %t11
  br i1 %t12, label %L6, label %L8
L6:
  %t13 = load ptr, ptr %m2, align 8
  %t14 = load i32, ptr %t13, align 4
  store i32 %t14, ptr %v65, align 4
  %t15 = load i32, ptr %v63, align 4
  %t16 = mul nsw i32 %t15, 10
  %t17 = load i32, ptr %v65, align 4
  %t18 = add nsw i32 %t16, %t17
  store i32 %t18, ptr %v63, align 4
  br label %L7
L7:
  %t19 = load ptr, ptr %m2, align 8
  %t20 = getelementptr inbounds i8, ptr %t19, i64 4
  store ptr %t20, ptr %m2, align 8
  br label %L5
L8:
  %t21 = load i32, ptr %v63, align 4
  %t22 = mul nsw i32 %t21, 2
  %t23 = load ptr, ptr %v64, align 8
  %t24 = call i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr %t23)
  %t25 = trunc i64 %t24 to i32
  %t26 = add nsw i32 %t22, %t25
  store i32 %t26, ptr %v63, align 4
  br label %L3
L3:
  %t27 = load ptr, ptr %m0, align 8
  %t28 = getelementptr inbounds i8, ptr %t27, i64 16
  store ptr %t28, ptr %m0, align 8
  br label %L1
L4:
  %t29 = load i32, ptr %v63, align 4
  %t30 = trunc i64 4 to i32
  %t31 = add nsw i32 %t29, %t30
  ret i32 %t31
}

$"??$rows@H@@YAHU?$initializer_list@U?$initializer_list@H@std@@@std@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$rows@N@@YAHU?$initializer_list@U?$initializer_list@N@std@@@std@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %v60 = alloca ptr, align 8
  %v63 = alloca i32, align 4
  %v64 = alloca ptr, align 8
  %v65 = alloca double, align 8
  store ptr %a0, ptr %v60, align 8
  store i32 0, ptr %v63, align 4
  %t0 = load ptr, ptr %v60, align 8
  %t1 = call ptr @"?begin@?$initializer_list@U?$initializer_list@N@std@@@std@@QEBAPEBU?$initializer_list@N@2@XZ"(ptr %t0)
  store ptr %t1, ptr %m0, align 8
  %t2 = call ptr @"?end@?$initializer_list@U?$initializer_list@N@std@@@std@@QEBAPEBU?$initializer_list@N@2@XZ"(ptr %t0)
  store ptr %t2, ptr %m1, align 8
  br label %L1
L1:
  %t3 = load ptr, ptr %m0, align 8
  %t4 = load ptr, ptr %m1, align 8
  %t5 = icmp ne ptr %t3, %t4
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = load ptr, ptr %m0, align 8
  store ptr %t6, ptr %v64, align 8
  %t7 = load ptr, ptr %v64, align 8
  %t8 = call ptr @"?begin@?$initializer_list@N@std@@QEBAPEBNXZ"(ptr %t7)
  store ptr %t8, ptr %m2, align 8
  %t9 = call ptr @"?end@?$initializer_list@N@std@@QEBAPEBNXZ"(ptr %t7)
  store ptr %t9, ptr %m3, align 8
  br label %L5
L5:
  %t10 = load ptr, ptr %m2, align 8
  %t11 = load ptr, ptr %m3, align 8
  %t12 = icmp ne ptr %t10, %t11
  br i1 %t12, label %L6, label %L8
L6:
  %t13 = load ptr, ptr %m2, align 8
  %t14 = load double, ptr %t13, align 8
  store double %t14, ptr %v65, align 8
  %t15 = load i32, ptr %v63, align 4
  %t16 = mul nsw i32 %t15, 10
  %t17 = load double, ptr %v65, align 8
  %t18 = fptosi double %t17 to i32
  %t19 = add nsw i32 %t16, %t18
  store i32 %t19, ptr %v63, align 4
  br label %L7
L7:
  %t20 = load ptr, ptr %m2, align 8
  %t21 = getelementptr inbounds i8, ptr %t20, i64 8
  store ptr %t21, ptr %m2, align 8
  br label %L5
L8:
  %t22 = load i32, ptr %v63, align 4
  %t23 = mul nsw i32 %t22, 2
  %t24 = load ptr, ptr %v64, align 8
  %t25 = call i64 @"?size@?$initializer_list@N@std@@QEBA_KXZ"(ptr %t24)
  %t26 = trunc i64 %t25 to i32
  %t27 = add nsw i32 %t23, %t26
  store i32 %t27, ptr %v63, align 4
  br label %L3
L3:
  %t28 = load ptr, ptr %m0, align 8
  %t29 = getelementptr inbounds i8, ptr %t28, i64 16
  store ptr %t29, ptr %m0, align 8
  br label %L1
L4:
  %t30 = load i32, ptr %v63, align 4
  %t31 = trunc i64 8 to i32
  %t32 = add nsw i32 %t30, %t31
  ret i32 %t32
}

$"??$rows@N@@YAHU?$initializer_list@U?$initializer_list@N@std@@@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@U?$initializer_list@H@std@@@std@@QEBAPEBU?$initializer_list@H@2@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@U?$initializer_list@H@std@@@std@@QEBAPEBU?$initializer_list@H@2@XZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@U?$initializer_list@H@std@@@std@@QEBAPEBU?$initializer_list@H@2@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i64, ptr %t3, align 8
  %t5 = mul i64 %t4, 16
  %t6 = getelementptr inbounds i8, ptr %t1, i64 %t5
  ret ptr %t6
}

$"?end@?$initializer_list@U?$initializer_list@H@std@@@std@@QEBAPEBU?$initializer_list@H@2@XZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@H@std@@QEBAPEBHXZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i64, ptr %t3, align 8
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %t1, i64 %t5
  ret ptr %t6
}

$"?end@?$initializer_list@H@std@@QEBAPEBHXZ" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  ret i64 %t2
}

$"?size@?$initializer_list@H@std@@QEBA_KXZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@U?$initializer_list@N@std@@@std@@QEBAPEBU?$initializer_list@N@2@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@U?$initializer_list@N@std@@@std@@QEBAPEBU?$initializer_list@N@2@XZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@U?$initializer_list@N@std@@@std@@QEBAPEBU?$initializer_list@N@2@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i64, ptr %t3, align 8
  %t5 = mul i64 %t4, 16
  %t6 = getelementptr inbounds i8, ptr %t1, i64 %t5
  ret ptr %t6
}

$"?end@?$initializer_list@U?$initializer_list@N@std@@@std@@QEBAPEBU?$initializer_list@N@2@XZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@N@std@@QEBAPEBNXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@N@std@@QEBAPEBNXZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@N@std@@QEBAPEBNXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i64, ptr %t3, align 8
  %t5 = mul i64 %t4, 8
  %t6 = getelementptr inbounds i8, ptr %t1, i64 %t5
  ret ptr %t6
}

$"?end@?$initializer_list@N@std@@QEBAPEBNXZ" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@N@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  ret i64 %t2
}

$"?size@?$initializer_list@N@std@@QEBA_KXZ" = comdat any

@"static.85.0" = internal global <{ ptr }> <{ ptr @"?inc@@YAHH@Z" }>, align 8

