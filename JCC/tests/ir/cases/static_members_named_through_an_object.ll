target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?n@c2@@3HA" = dso_local global i32 0, align 4

@"?n@c3@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@c0@@YAHXZ"() {
L0:
  %v26 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$f@HH@c0@@YAHP6AHH@ZH@Z"(ptr @"??$s@H@C@c0@@SAHH@Z", i32 1)
  %t1 = call i32 @"??$f@HN@c0@@YAHP6AHN@ZN@Z"(ptr @"??$s@N@C@c0@@SAHN@Z", double 0x3FF0000000000000)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define dso_local i32 @"?run@c1@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v37 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$f@P6AHH@Z@c1@@YAHP6AHH@Z@Z"(ptr @"?s@C@c1@@SAHH@Z")
  %t1 = call i32 @"??$f@P6AHH@Z@c1@@YAHP6AHH@Z@Z"(ptr @"?s@C@c1@@SAHH@Z")
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$f@P6AHH@Z@c1@@YAHP6AHH@Z@Z"(ptr @"?s@C@c1@@SAHH@Z")
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define dso_local i32 @"?run@c2@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v54 = alloca [4 x i8], align 4
  %v55 = alloca [4 x i8], align 4
  %v56 = alloca ptr, align 8
  %v57 = alloca [4 x i8], align 4
  %v58 = alloca [4 x i8], align 4
  %v60 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr @"?n@c2@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?n@c2@@3HA", align 4
  %t2 = load i32, ptr @"?n@c2@@3HA", align 4
  store i32 %t2, ptr %m0, align 4
  %t3 = call ptr @"??0Fn@c2@@QEAA@P6AHH@Z@Z"(ptr %v54, ptr @"??$s@H@C@c2@@SAHH@Z")
  %t4 = load i32, ptr @"?n@c2@@3HA", align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr @"?n@c2@@3HA", align 4
  %t6 = load i32, ptr @"?n@c2@@3HA", align 4
  store i32 %t6, ptr %v55, align 4
  store ptr %v55, ptr %v56, align 8
  %t7 = load ptr, ptr %v56, align 8
  %t8 = call ptr @"??0Fn@c2@@QEAA@P6AHH@Z@Z"(ptr %v57, ptr @"??$s@H@C@c2@@SAHH@Z")
  %t9 = load i32, ptr @"?n@c2@@3HA", align 4
  %t10 = add nsw i32 %t9, 1
  store i32 %t10, ptr @"?n@c2@@3HA", align 4
  %t11 = load ptr, ptr %v56, align 8
  %t12 = call ptr @"??0Fn@c2@@QEAA@P6AHH@Z@Z"(ptr %v58, ptr @"??$s@H@C@c2@@SAHH@Z")
  %t13 = load i32, ptr @"?n@c2@@3HA", align 4
  %t14 = add nsw i32 %t13, 5
  store i32 %t14, ptr @"?n@c2@@3HA", align 4
  store ptr @"??$s@H@C@c2@@SAHH@Z", ptr %v60, align 8
  %t15 = load i32, ptr %v54, align 4
  %t16 = load i32, ptr %v57, align 4
  %t17 = mul nsw i32 %t16, 10
  %t18 = add nsw i32 %t15, %t17
  %t19 = load i32, ptr %v58, align 4
  %t20 = mul nsw i32 %t19, 100
  %t21 = add nsw i32 %t18, %t20
  %t22 = load ptr, ptr %v60, align 8
  %t23 = call i32 %t22(i32 1)
  %t24 = mul nsw i32 %t23, 1000
  %t25 = add nsw i32 %t21, %t24
  %t26 = load i32, ptr @"?n@c2@@3HA", align 4
  %t27 = mul nsw i32 %t26, 10000
  %t28 = add nsw i32 %t25, %t27
  ret i32 %t28
}

define dso_local i32 @"?run@c3@@YAHXZ"() {
L0:
  %v69 = alloca [4 x i8], align 4
  %v70 = alloca ptr, align 8
  %v71 = alloca ptr, align 8
  %v73 = alloca ptr, align 8
  %t0 = load i32, ptr @"?n@c3@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?n@c3@@3HA", align 4
  %t2 = load i32, ptr @"?n@c3@@3HA", align 4
  store i32 %t2, ptr %v69, align 4
  %t3 = load i32, ptr @"?n@c3@@3HA", align 4
  %t4 = add nsw i32 %t3, 5
  store i32 %t4, ptr @"?n@c3@@3HA", align 4
  store ptr @"?s@C@c3@@SAHH@Z", ptr %v70, align 8
  %t5 = load i32, ptr @"?n@c3@@3HA", align 4
  %t6 = add nsw i32 %t5, 5
  store i32 %t6, ptr @"?n@c3@@3HA", align 4
  store ptr @"?s@C@c3@@SAHH@Z", ptr %v71, align 8
  %t7 = load i32, ptr @"?n@c3@@3HA", align 4
  %t8 = add nsw i32 %t7, 5
  store i32 %t8, ptr @"?n@c3@@3HA", align 4
  store ptr @"?s@C@c3@@SAHH@Z", ptr %v73, align 8
  %t9 = load ptr, ptr %v70, align 8
  %t10 = call i32 %t9(i32 1)
  %t11 = load ptr, ptr %v71, align 8
  %t12 = call i32 %t11(i32 1)
  %t13 = mul nsw i32 %t12, 10
  %t14 = add nsw i32 %t10, %t13
  %t15 = load ptr, ptr %v73, align 8
  %t16 = call i32 %t15(i32 1)
  %t17 = mul nsw i32 %t16, 100
  %t18 = add nsw i32 %t14, %t17
  %t19 = load i32, ptr @"?n@c3@@3HA", align 4
  %t20 = mul nsw i32 %t19, 1000
  %t21 = add nsw i32 %t18, %t20
  ret i32 %t21
}

define dso_local i32 @"?run@c4@@YAHXZ"() {
L0:
  %v85 = alloca [1 x i8], align 1
  %v87 = alloca ptr, align 8
  %v89 = alloca ptr, align 8
  store ptr @"?s@B@c4@@SAHH@Z", ptr %v87, align 8
  store ptr @"?s@C@c4@@SAHN@Z", ptr %v89, align 8
  %t0 = load ptr, ptr %v87, align 8
  %t1 = call i32 %t0(i32 1)
  %t2 = load ptr, ptr %v89, align 8
  %t3 = sitofp i32 1 to double
  %t4 = call i32 %t2(double %t3)
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t1, %t5
  ret i32 %t6
}

define dso_local i32 @"?run@c5@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$fwd@A6AHH@Z@c5@@YAHA6AHH@Z@Z"(ptr @"??$s@H@C@c5@@SAHH@Z")
  %t1 = call i32 @"??$fwd@A6AHD@Z@c5@@YAHA6AHD@Z@Z"(ptr @"??$s@D@C@c5@@SAHD@Z")
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$apply@P6AHN@ZH@c5@@YAHP6AHN@ZH@Z"(ptr @"??$s@N@C@c5@@SAHN@Z", i32 1)
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$apply@P6AHN@ZH@c5@@YAHP6AHN@ZH@Z"(ptr @"??$s@N@C@c5@@SAHN@Z", i32 1)
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define dso_local i32 @"?run@c6@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [1 x i8], align 1
  %v130 = alloca [1 x i8], align 1
  %t0 = call ptr @"??$?0H@FnT@c6@@QEAA@P6AHH@Z@Z"(ptr %m0, ptr @"?s@A@c6@@SAHH@Z")
  %t1 = load i32, ptr %m0, align 4
  %t2 = call ptr @"??$?0H@FnT@c6@@QEAA@P6AHH@Z@Z"(ptr %m1, ptr @"?s@A@c6@@SAHH@Z")
  %t3 = load i32, ptr %m1, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

define dso_local i32 @"?run@c7@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = icmp ne ptr @"??$s@PEAD@C@c7@@SAHPEAD@Z", null
  %t1 = zext i1 %t0 to i32
  ret i32 %t1
}

define dso_local i32 @"?run@c8@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v151 = alloca i32, align 4
  %v153 = alloca ptr, align 8
  %v155 = alloca ptr, align 8
  store i32 1, ptr %v151, align 4
  %t0 = load i32, ptr %v151, align 4
  %t1 = icmp ne i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi ptr [ @"??$s@H@C@c8@@SAHH@Z", %L1 ], [ null, %L2 ]
  store ptr %t2, ptr %v153, align 8
  %t3 = load i32, ptr %v151, align 4
  %t4 = icmp ne i32 %t3, 0
  br i1 %t4, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t5 = phi ptr [ @"??$s@H@C@c8@@SAHH@Z", %L4 ], [ null, %L5 ]
  store ptr %t5, ptr %v155, align 8
  %t6 = load ptr, ptr %v153, align 8
  %t7 = call i32 %t6(i32 1)
  %t8 = load ptr, ptr %v155, align 8
  %t9 = call i32 %t8(i32 1)
  %t10 = mul nsw i32 %t9, 10
  %t11 = add nsw i32 %t7, %t10
  ret i32 %t11
}

define dso_local i32 @"?run@c9@@YAHXZ"() {
L0:
  %v170 = alloca [1 x i8], align 1
  %v173 = alloca ptr, align 8
  store ptr @"??$m@HH@C@c9@@SAHHH@Z", ptr %v173, align 8
  %t0 = call i32 @"??$m@H@C@c9@@QEAAHH@Z"(ptr %v170, i32 1)
  %t1 = call i32 @"??$m@HH@C@c9@@SAHHH@Z"(i32 1, i32 1)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = load ptr, ptr %v173, align 8
  %t5 = call i32 %t4(i32 1, i32 1)
  %t6 = mul nsw i32 %t5, 100
  %t7 = add nsw i32 %t3, %t6
  ret i32 %t7
}

define dso_local i32 @"?run@c10@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"?go@?$C@F@c10@@QEAAHXZ"(ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?run@c11@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$s@H@C@c11@@SAHH@Z"(i32 1)
  %t1 = mul nsw i32 %t0, 100
  ret i32 %t1
}

define dso_local i32 @"?run@c12@@YAHXZ"() {
L0:
  %v217 = alloca [1 x i8], align 1
  %v220 = alloca ptr, align 8
  store ptr @"??$m@HH@C@c12@@SAHHH@Z", ptr %v220, align 8
  %t0 = load ptr, ptr %v220, align 8
  %t1 = call i32 %t0(i32 1, i32 1)
  %t2 = mul nsw i32 %t1, 100
  ret i32 %t2
}

define dso_local i32 @"?run@c13@@YAHXZ"() {
L0:
  %v235 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$m@H@C@c13@@QEAAHH@Z"(ptr %v235, i32 1)
  %t1 = call i32 @"??$m@HH@C@c13@@SAHHH@Z"(i32 1, i32 1)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v237 = alloca i32, align 4
  store i32 0, ptr %v237, align 4
  %t0 = load i32, ptr %v237, align 4
  %t1 = mul nsw i32 %t0, 31
  %t2 = call i32 @"?run@c0@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v237, align 4
  %t4 = load i32, ptr %v237, align 4
  %t5 = mul nsw i32 %t4, 31
  %t6 = call i32 @"?run@c1@@YAHXZ"()
  %t7 = add nsw i32 %t5, %t6
  store i32 %t7, ptr %v237, align 4
  %t8 = load i32, ptr %v237, align 4
  %t9 = mul nsw i32 %t8, 31
  %t10 = call i32 @"?run@c2@@YAHXZ"()
  %t11 = add nsw i32 %t9, %t10
  store i32 %t11, ptr %v237, align 4
  %t12 = load i32, ptr %v237, align 4
  %t13 = mul nsw i32 %t12, 31
  %t14 = call i32 @"?run@c3@@YAHXZ"()
  %t15 = add nsw i32 %t13, %t14
  store i32 %t15, ptr %v237, align 4
  %t16 = load i32, ptr %v237, align 4
  %t17 = mul nsw i32 %t16, 31
  %t18 = call i32 @"?run@c4@@YAHXZ"()
  %t19 = add nsw i32 %t17, %t18
  store i32 %t19, ptr %v237, align 4
  %t20 = load i32, ptr %v237, align 4
  %t21 = mul nsw i32 %t20, 31
  %t22 = call i32 @"?run@c5@@YAHXZ"()
  %t23 = add nsw i32 %t21, %t22
  store i32 %t23, ptr %v237, align 4
  %t24 = load i32, ptr %v237, align 4
  %t25 = mul nsw i32 %t24, 31
  %t26 = call i32 @"?run@c6@@YAHXZ"()
  %t27 = add nsw i32 %t25, %t26
  store i32 %t27, ptr %v237, align 4
  %t28 = load i32, ptr %v237, align 4
  %t29 = mul nsw i32 %t28, 31
  %t30 = call i32 @"?run@c7@@YAHXZ"()
  %t31 = add nsw i32 %t29, %t30
  store i32 %t31, ptr %v237, align 4
  %t32 = load i32, ptr %v237, align 4
  %t33 = mul nsw i32 %t32, 31
  %t34 = call i32 @"?run@c8@@YAHXZ"()
  %t35 = add nsw i32 %t33, %t34
  store i32 %t35, ptr %v237, align 4
  %t36 = load i32, ptr %v237, align 4
  %t37 = mul nsw i32 %t36, 31
  %t38 = call i32 @"?run@c9@@YAHXZ"()
  %t39 = add nsw i32 %t37, %t38
  store i32 %t39, ptr %v237, align 4
  %t40 = load i32, ptr %v237, align 4
  %t41 = mul nsw i32 %t40, 31
  %t42 = call i32 @"?run@c10@@YAHXZ"()
  %t43 = add nsw i32 %t41, %t42
  store i32 %t43, ptr %v237, align 4
  %t44 = load i32, ptr %v237, align 4
  %t45 = mul nsw i32 %t44, 31
  %t46 = call i32 @"?run@c11@@YAHXZ"()
  %t47 = add nsw i32 %t45, %t46
  store i32 %t47, ptr %v237, align 4
  %t48 = load i32, ptr %v237, align 4
  %t49 = mul nsw i32 %t48, 31
  %t50 = call i32 @"?run@c12@@YAHXZ"()
  %t51 = add nsw i32 %t49, %t50
  store i32 %t51, ptr %v237, align 4
  %t52 = load i32, ptr %v237, align 4
  %t53 = mul nsw i32 %t52, 31
  %t54 = call i32 @"?run@c13@@YAHXZ"()
  %t55 = add nsw i32 %t53, %t54
  store i32 %t55, ptr %v237, align 4
  %t56 = load i32, ptr %v237, align 4
  ret i32 %t56
}

define linkonce_odr dso_local i32 @"??$s@H@C@c0@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v15 = alloca i32, align 4
  store i32 %a0, ptr %v15, align 4
  %t0 = trunc i64 4 to i32
  ret i32 %t0
}

$"??$s@H@C@c0@@SAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@HH@c0@@YAHP6AHH@ZH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v21 = alloca ptr, align 8
  %v22 = alloca i32, align 4
  store ptr %a0, ptr %v21, align 8
  store i32 %a1, ptr %v22, align 4
  %t0 = load ptr, ptr %v21, align 8
  %t1 = load i32, ptr %v22, align 4
  %t2 = call i32 %t0(i32 %t1)
  ret i32 %t2
}

$"??$f@HH@c0@@YAHP6AHH@ZH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$s@N@C@c0@@SAHN@Z"(double %a0) comdat {
L0:
  %v15 = alloca double, align 8
  store double %a0, ptr %v15, align 8
  %t0 = trunc i64 8 to i32
  ret i32 %t0
}

$"??$s@N@C@c0@@SAHN@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@HN@c0@@YAHP6AHN@ZN@Z"(ptr %a0, double %a1) comdat {
L0:
  %v21 = alloca ptr, align 8
  %v22 = alloca double, align 8
  store ptr %a0, ptr %v21, align 8
  store double %a1, ptr %v22, align 8
  %t0 = load ptr, ptr %v21, align 8
  %t1 = load double, ptr %v22, align 8
  %t2 = call i32 %t0(double %t1)
  ret i32 %t2
}

$"??$f@HN@c0@@YAHP6AHN@ZN@Z" = comdat any

define linkonce_odr dso_local i32 @"?s@C@c1@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v30 = alloca i32, align 4
  store i32 %a0, ptr %v30, align 4
  ret i32 3
}

$"?s@C@c1@@SAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@P6AHH@Z@c1@@YAHP6AHH@Z@Z"(ptr %a0) comdat {
L0:
  %v33 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  %t1 = call i32 %t0(i32 1)
  ret i32 %t1
}

$"??$f@P6AHH@Z@c1@@YAHP6AHH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$s@H@C@c2@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v44 = alloca i32, align 4
  store i32 %a0, ptr %v44, align 4
  %t0 = trunc i64 4 to i32
  ret i32 %t0
}

$"??$s@H@C@c2@@SAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Fn@c2@@QEAA@P6AHH@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v51 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v51, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v51, align 8
  %t3 = call i32 %t2(i32 1)
  %t4 = load ptr, ptr %this.addr, align 8
  store i32 %t3, ptr %t4, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Fn@c2@@QEAA@P6AHH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"?s@C@c3@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v66 = alloca i32, align 4
  store i32 %a0, ptr %v66, align 4
  ret i32 3
}

$"?s@C@c3@@SAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?s@B@c4@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v77 = alloca i32, align 4
  store i32 %a0, ptr %v77, align 4
  ret i32 3
}

$"?s@B@c4@@SAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?s@C@c4@@SAHN@Z"(double %a0) comdat {
L0:
  %v82 = alloca double, align 8
  store double %a0, ptr %v82, align 8
  ret i32 4
}

$"?s@C@c4@@SAHN@Z" = comdat any

define linkonce_odr dso_local i32 @"??$s@H@C@c5@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v94 = alloca i32, align 4
  store i32 %a0, ptr %v94, align 4
  %t0 = trunc i64 4 to i32
  ret i32 %t0
}

$"??$s@H@C@c5@@SAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$fwd@A6AHH@Z@c5@@YAHA6AHH@Z@Z"(ptr %a0) comdat {
L0:
  %v100 = alloca ptr, align 8
  store ptr %a0, ptr %v100, align 8
  %t0 = load ptr, ptr %v100, align 8
  %t1 = call i32 %t0(i32 1)
  ret i32 %t1
}

$"??$fwd@A6AHH@Z@c5@@YAHA6AHH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$s@D@C@c5@@SAHD@Z"(i8 %a0) comdat {
L0:
  %v94 = alloca i8, align 1
  store i8 %a0, ptr %v94, align 1
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$s@D@C@c5@@SAHD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$fwd@A6AHD@Z@c5@@YAHA6AHD@Z@Z"(ptr %a0) comdat {
L0:
  %v100 = alloca ptr, align 8
  store ptr %a0, ptr %v100, align 8
  %t0 = load ptr, ptr %v100, align 8
  %t1 = trunc i32 1 to i8
  %t2 = call i32 %t0(i8 %t1)
  ret i32 %t2
}

$"??$fwd@A6AHD@Z@c5@@YAHA6AHD@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$s@N@C@c5@@SAHN@Z"(double %a0) comdat {
L0:
  %v94 = alloca double, align 8
  store double %a0, ptr %v94, align 8
  %t0 = trunc i64 8 to i32
  ret i32 %t0
}

$"??$s@N@C@c5@@SAHN@Z" = comdat any

define linkonce_odr dso_local i32 @"??$apply@P6AHN@ZH@c5@@YAHP6AHN@ZH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v105 = alloca ptr, align 8
  %v106 = alloca i32, align 4
  store ptr %a0, ptr %v105, align 8
  store i32 %a1, ptr %v106, align 4
  %t0 = load ptr, ptr %v105, align 8
  %t1 = load i32, ptr %v106, align 4
  %t2 = sitofp i32 %t1 to double
  %t3 = call i32 %t0(double %t2)
  ret i32 %t3
}

$"??$apply@P6AHN@ZH@c5@@YAHP6AHN@ZH@Z" = comdat any

define linkonce_odr dso_local i32 @"?s@A@c6@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v113 = alloca i32, align 4
  store i32 %a0, ptr %v113, align 4
  ret i32 5
}

$"?s@A@c6@@SAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0H@FnT@c6@@QEAA@P6AHH@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v126 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v126, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v126, align 8
  %t3 = call i32 %t2(i32 1)
  %t4 = load ptr, ptr %this.addr, align 8
  store i32 %t3, ptr %t4, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??$?0H@FnT@c6@@QEAA@P6AHH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$s@PEAD@C@c7@@SAHPEAD@Z"(ptr %a0) comdat {
L0:
  %v135 = alloca ptr, align 8
  store ptr %a0, ptr %v135, align 8
  ret i32 5
}

$"??$s@PEAD@C@c7@@SAHPEAD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$s@H@C@c8@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v147 = alloca i32, align 4
  store i32 %a0, ptr %v147, align 4
  ret i32 5
}

$"??$s@H@C@c8@@SAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$m@HH@C@c9@@SAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v165 = alloca i32, align 4
  %v166 = alloca i32, align 4
  store i32 %a0, ptr %v165, align 4
  store i32 %a1, ptr %v166, align 4
  ret i32 6
}

$"??$m@HH@C@c9@@SAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$m@H@C@c9@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v160 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v160, align 4
  ret i32 5
}

$"??$m@H@C@c9@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?go@?$C@F@c10@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call i32 @"??$ap@P6AHD@Z@?$C@F@c10@@QEAAHP6AHD@Z@Z"(ptr %t0, ptr @"??$s@D@?$A@F@c10@@SAHD@Z")
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = call i32 @"??$ap@P6AHH@Z@?$C@F@c10@@QEAAHP6AHH@Z@Z"(ptr %t3, ptr @"??$s@H@?$A@F@c10@@SAHH@Z")
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

$"?go@?$C@F@c10@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$s@H@C@c11@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v198 = alloca i32, align 4
  store i32 %a0, ptr %v198, align 4
  %t0 = trunc i64 4 to i32
  ret i32 %t0
}

$"??$s@H@C@c11@@SAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$m@HH@C@c12@@SAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v212 = alloca i32, align 4
  %v213 = alloca i32, align 4
  store i32 %a0, ptr %v212, align 4
  store i32 %a1, ptr %v213, align 4
  ret i32 6
}

$"??$m@HH@C@c12@@SAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$m@H@C@c13@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v225 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v225, align 4
  ret i32 5
}

$"??$m@H@C@c13@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$m@HH@C@c13@@SAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v230 = alloca i32, align 4
  %v231 = alloca i32, align 4
  store i32 %a0, ptr %v230, align 4
  store i32 %a1, ptr %v231, align 4
  ret i32 6
}

$"??$m@HH@C@c13@@SAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$s@D@?$A@F@c10@@SAHD@Z"(i8 %a0) comdat {
L0:
  %v180 = alloca i8, align 1
  store i8 %a0, ptr %v180, align 1
  %t0 = add i64 1, 2
  %t1 = trunc i64 %t0 to i32
  ret i32 %t1
}

$"??$s@D@?$A@F@c10@@SAHD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ap@P6AHD@Z@?$C@F@c10@@QEAAHP6AHD@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v190 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v190, align 8
  %t0 = load ptr, ptr %v190, align 8
  %t1 = trunc i32 1 to i8
  %t2 = call i32 %t0(i8 %t1)
  ret i32 %t2
}

$"??$ap@P6AHD@Z@?$C@F@c10@@QEAAHP6AHD@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$s@H@?$A@F@c10@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v180 = alloca i32, align 4
  store i32 %a0, ptr %v180, align 4
  %t0 = add i64 4, 2
  %t1 = trunc i64 %t0 to i32
  ret i32 %t1
}

$"??$s@H@?$A@F@c10@@SAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ap@P6AHH@Z@?$C@F@c10@@QEAAHP6AHH@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v190 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v190, align 8
  %t0 = load ptr, ptr %v190, align 8
  %t1 = call i32 %t0(i32 1)
  ret i32 %t1
}

$"??$ap@P6AHH@Z@?$C@F@c10@@QEAAHP6AHH@Z@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

