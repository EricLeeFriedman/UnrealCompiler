target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v65 = alloca i32, align 4
  store i32 %a0, ptr %v65, align 4
  ret i32 30
}

define dso_local i32 @"?c_a@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 8
  %v64 = alloca [1 x i8], align 1
  %v66 = alloca i32, align 4
  store i32 0, ptr %v66, align 4
  %t0 = call i32 @"??RA@@QEBAHH@Z"(ptr %v64, i32 1)
  %t1 = getelementptr inbounds i8, ptr %v64, i64 1
  %t2 = call i32 @"lambda.0"(ptr %t1, i32 1)
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t0, %t3
  %t5 = call i32 @"??$?RH@A@@QEBAHPEAH@Z"(ptr %v64, ptr %v66)
  %t6 = mul nsw i32 %t5, 10000
  %t7 = add nsw i32 %t4, %t6
  store double 0x3FF8000000000000, ptr %m1, align 8
  %t8 = call i32 @"??$?RN@A@@QEBAHAEBN@Z"(ptr %v64, ptr %m1)
  %t9 = mul nsw i32 %t8, 1000000
  %t10 = add nsw i32 %t7, %t9
  ret i32 %t10
}

define internal i32 @"lambda.2"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v69 = alloca i32, align 4
  %v70 = alloca i32, align 4
  store i32 %a0, ptr %v69, align 4
  store i32 %a1, ptr %v70, align 4
  ret i32 31
}

define dso_local i32 @"?c_b@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v68 = alloca [1 x i8], align 1
  %t0 = getelementptr inbounds i8, ptr %v68, i64 1
  %t1 = call i32 @"lambda.2"(ptr %t0, i32 1, i32 2)
  %t2 = call i32 @"??$?RHJ@B@@QEBAHHJ@Z"(ptr %v68, i32 1, i32 2)
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"??$?RH@B@@QEAAHH@Z"(ptr %v68, i32 4)
  %t6 = mul nsw i32 %t5, 10000
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define internal i32 @"lambda.4"(ptr %closure, i32 %a0) {
L0:
  %v73 = alloca i32, align 4
  store i32 %a0, ptr %v73, align 4
  ret i32 32
}

define dso_local i32 @"?c_c@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v72 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$?RD@C@@QEBAHD@Z"(ptr %v72, i8 97)
  %t1 = getelementptr inbounds i8, ptr %v72, i64 1
  %t2 = call i32 @"lambda.4"(ptr %t1, i32 1)
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t0, %t3
  ret i32 %t4
}

define internal i32 @"lambda.6"(ptr %closure, ptr %a0) {
L0:
  %v78 = alloca ptr, align 8
  store ptr %a0, ptr %v78, align 8
  ret i32 34
}

define internal i32 @"lambda.7"(ptr %closure, i32 %a0, i8 %a1) {
L0:
  %v76 = alloca i32, align 4
  %v77 = alloca i8, align 1
  store i32 %a0, ptr %v76, align 4
  store i8 %a1, ptr %v77, align 1
  ret i32 33
}

define dso_local i32 @"?c_d@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v75 = alloca [2 x i8], align 1
  %v79 = alloca i32, align 4
  %v80 = alloca i32, align 4
  store i32 0, ptr %v79, align 4
  store i32 0, ptr %v80, align 4
  %t0 = call i32 @"??$?RN@?$D@H@@QEBAHNH@Z"(ptr %v75, double 0x3FF0000000000000, i32 2)
  %t1 = call i32 @"??R?$D@H@@QEBAHPEAH@Z"(ptr %v75, ptr %v79)
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  %t4 = getelementptr inbounds i8, ptr %v75, i64 2
  %t5 = call i32 @"lambda.6"(ptr %t4, ptr %v80)
  %t6 = mul nsw i32 %t5, 10000
  %t7 = add nsw i32 %t3, %t6
  %t8 = getelementptr inbounds i8, ptr %v75, i64 1
  %t9 = call i32 @"lambda.7"(ptr %t8, i32 1, i8 99)
  %t10 = mul nsw i32 %t9, 1000000
  %t11 = add nsw i32 %t7, %t10
  ret i32 %t11
}

define internal i32 @"lambda.9"(ptr %closure) {
L0:
  ret i32 35
}

define dso_local i32 @"?c_e@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v88 = alloca [1 x i8], align 1
  %t0 = call i32 @"??RE@@QEBAHHH@Z"(ptr %v88, i32 1, i32 2)
  %t1 = call i32 @"??RA@@QEBAHH@Z"(ptr %v88, i32 1)
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  %t4 = getelementptr inbounds i8, ptr %v88, i64 1
  %t5 = call i32 @"lambda.9"(ptr %t4)
  %t6 = mul nsw i32 %t5, 10000
  %t7 = add nsw i32 %t3, %t6
  ret i32 %t7
}

define internal i32 @"lambda.10"(ptr %closure, ptr %a0) {
L0:
  %v102 = alloca ptr, align 8
  store ptr %a0, ptr %v102, align 8
  ret i32 36
}

define internal i32 @"lambda.11"(ptr %closure, ptr %a0) {
L0:
  %v103 = alloca ptr, align 8
  store ptr %a0, ptr %v103, align 8
  ret i32 36
}

define dso_local i32 @"?c_f@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v101 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$?RH@F@@QEGBAHH@Z"(ptr %v101, i32 1)
  %t1 = getelementptr inbounds i8, ptr %v101, i64 1
  %t2 = call i32 @"lambda.10"(ptr %t1, ptr @.str.0)
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t0, %t3
  %t5 = call i32 @"??$?RH@F@@QEHAAHH@Z"(ptr %m1, i32 2)
  %t6 = mul nsw i32 %t5, 10000
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define internal i32 @"lambda.12"(ptr %closure, ...) {
L0:
  ret i32 37
}

define dso_local i32 @"?c_g@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %v114 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 3, ptr %m1, align 4
  %t0 = load i32, ptr %m1, align 4
  %t1 = call i32 @"??$?RUM@@@G@@QEBAHUM@@@Z"(ptr %v114, i32 %t0)
  %t2 = getelementptr inbounds i8, ptr %v114, i64 1
  %t3 = call i32 (ptr, ...) @"lambda.12"(ptr %t2, i32 1)
  %t4 = mul nsw i32 %t3, 100
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

define internal i32 @"lambda.14"(ptr %closure, i32 %a0) {
L0:
  %v117 = alloca i32, align 4
  store i32 %a0, ptr %v117, align 4
  ret i32 38
}

define dso_local i32 @"?c_h@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v116 = alloca [1 x i8], align 1
  %t0 = getelementptr inbounds i8, ptr %v116, i64 1
  %t1 = call i32 @"lambda.14"(ptr %t0, i32 1)
  ret i32 %t1
}

define dso_local i32 @"?c_i@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$go@H@@YAHH@Z"(i32 1)
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"??$go@D@@YAHD@Z"(i8 99)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"lambda.15"(ptr %closure, ptr %a0) {
L0:
  %v148 = alloca ptr, align 8
  store ptr %a0, ptr %v148, align 8
  ret i32 6
}

define dso_local i32 @"?c_j@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v147 = alloca [1 x i8], align 1
  %v149 = alloca ptr, align 8
  %v150 = alloca i32, align 4
  store ptr %v147, ptr %v149, align 8
  store i32 0, ptr %v150, align 4
  %t0 = call i32 @"??$ask@AEAU?$Ov@UR1@@V<lambda_1>@?1??c_j@@YAHXZ@@@H@@YAHAEAU?$Ov@UR1@@V<lambda_1>@?1??c_j@@YAHXZ@@@H@Z"(ptr %v147, i32 1)
  %t1 = mul nsw i32 %t0, 100000
  %t2 = call i32 @"??$ask@U?$Ov@UR1@@V<lambda_1>@?1??c_j@@YAHXZ@@@H@@YAH$$QEAU?$Ov@UR1@@V<lambda_1>@?1??c_j@@YAHXZ@@@H@Z"(ptr %v147, i32 1)
  %t3 = mul nsw i32 %t2, 10000
  %t4 = add nsw i32 %t1, %t3
  %t5 = load ptr, ptr %v149, align 8
  %t6 = call i32 @"??$ask@AEBU?$Ov@UR1@@V<lambda_1>@?1??c_j@@YAHXZ@@@H@@YAHAEBU?$Ov@UR1@@V<lambda_1>@?1??c_j@@YAHXZ@@@H@Z"(ptr %t5, i32 1)
  %t7 = mul nsw i32 %t6, 1000
  %t8 = add nsw i32 %t4, %t7
  %t9 = call i32 @"??$ask@AEAU?$Ov@UR1@@V<lambda_1>@?1??c_j@@YAHXZ@@@PEAH@@YAHAEAU?$Ov@UR1@@V<lambda_1>@?1??c_j@@YAHXZ@@@PEAH@Z"(ptr %v147, ptr %v150)
  %t10 = mul nsw i32 %t9, 100
  %t11 = add nsw i32 %t8, %t10
  %t12 = call i32 @"??$ask@U?$Ov@UR1@@V<lambda_1>@?1??c_j@@YAHXZ@@@PEAH@@YAH$$QEAU?$Ov@UR1@@V<lambda_1>@?1??c_j@@YAHXZ@@@PEAH@Z"(ptr %v147, ptr %v150)
  %t13 = mul nsw i32 %t12, 10
  %t14 = add nsw i32 %t11, %t13
  %t15 = load ptr, ptr %v149, align 8
  %t16 = call i32 @"??$ask@AEBU?$Ov@UR1@@V<lambda_1>@?1??c_j@@YAHXZ@@@PEAH@@YAHAEBU?$Ov@UR1@@V<lambda_1>@?1??c_j@@YAHXZ@@@PEAH@Z"(ptr %t15, ptr %v150)
  %t17 = add nsw i32 %t14, %t16
  ret i32 %t17
}

define dso_local i32 @"?c_k@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v156 = alloca [1 x i8], align 1
  %v158 = alloca ptr, align 8
  store ptr %v156, ptr %v158, align 8
  %t0 = call i32 @"??$ask@AEAU?$Ov@UR2@@V<lambda_1>@?1??c_k@@YAHXZ@@@H@@YAHAEAU?$Ov@UR2@@V<lambda_1>@?1??c_k@@YAHXZ@@@H@Z"(ptr %v156, i32 1)
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"??$ask@U?$Ov@UR2@@V<lambda_1>@?1??c_k@@YAHXZ@@@H@@YAH$$QEAU?$Ov@UR2@@V<lambda_1>@?1??c_k@@YAHXZ@@@H@Z"(ptr %v156, i32 1)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = load ptr, ptr %v158, align 8
  %t6 = call i32 @"??$ask@AEBU?$Ov@UR2@@V<lambda_1>@?1??c_k@@YAHXZ@@@H@@YAHAEBU?$Ov@UR2@@V<lambda_1>@?1??c_k@@YAHXZ@@@H@Z"(ptr %t5, i32 1)
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v160 = alloca i32, align 4
  store i32 0, ptr %v160, align 4
  %t0 = load i32, ptr %v160, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_a@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v160, align 4
  %t4 = load i32, ptr %v160, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_b@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v160, align 4
  %t8 = load i32, ptr %v160, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_c@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v160, align 4
  %t12 = load i32, ptr %v160, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_d@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v160, align 4
  %t16 = load i32, ptr %v160, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_e@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v160, align 4
  %t20 = load i32, ptr %v160, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_f@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v160, align 4
  %t24 = load i32, ptr %v160, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_g@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v160, align 4
  %t28 = load i32, ptr %v160, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?c_h@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v160, align 4
  %t32 = load i32, ptr %v160, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?c_i@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v160, align 4
  %t36 = load i32, ptr %v160, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?c_j@@YAHXZ"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v160, align 4
  %t40 = load i32, ptr %v160, align 4
  %t41 = mul i32 %t40, 31
  %t42 = call i32 @"?c_k@@YAHXZ"()
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v160, align 4
  %t44 = load i32, ptr %v160, align 4
  %t45 = and i32 %t44, 2147483647
  ret i32 %t45
}

define linkonce_odr dso_local i32 @"??RA@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v26, align 4
  ret i32 2
}

$"??RA@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?RH@A@@QEBAHPEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  ret i32 3
}

$"??$?RH@A@@QEBAHPEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?RN@A@@QEBAHAEBN@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v23, align 8
  ret i32 1
}

$"??$?RN@A@@QEBAHAEBN@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?RHJ@B@@QEBAHHJ@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca i32, align 4
  %v37 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v36, align 4
  store i32 %a1, ptr %v37, align 4
  ret i32 4
}

$"??$?RHJ@B@@QEBAHHJ@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?RH@B@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v41 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v41, align 4
  ret i32 5
}

$"??$?RH@B@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?RD@C@@QEBAHD@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v49 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v49, align 1
  ret i32 6
}

$"??$?RD@C@@QEBAHD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?RN@?$D@H@@QEBAHNH@Z"(ptr %this, double %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v57 = alloca double, align 8
  %v58 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v57, align 8
  store i32 %a1, ptr %v58, align 4
  %t0 = trunc i64 4 to i32
  %t1 = add nsw i32 7, %t0
  ret i32 %t1
}

$"??$?RN@?$D@H@@QEBAHNH@Z" = comdat any

define linkonce_odr dso_local i32 @"??R?$D@H@@QEBAHPEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v61 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v61, align 8
  ret i32 20
}

$"??R?$D@H@@QEBAHPEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??RE@@QEBAHHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v84 = alloca i32, align 4
  %v85 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v84, align 4
  store i32 %a1, ptr %v85, align 4
  ret i32 8
}

$"??RE@@QEBAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?RH@F@@QEGBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v97 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v97, align 4
  ret i32 10
}

$"??$?RH@F@@QEGBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?RH@F@@QEHAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v93 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v93, align 4
  ret i32 9
}

$"??$?RH@F@@QEHAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?RUM@@@G@@QEBAHUM@@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v107 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v107, align 4
  %t0 = load i32, ptr %v107, align 4
  ret i32 %t0
}

$"??$?RUM@@@G@@QEBAHUM@@@Z" = comdat any

define internal i32 @"lambda.17"(ptr %closure, ptr %a0) {
L0:
  %v119 = alloca ptr, align 8
  %v122 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v119, align 8
  store ptr %a0, ptr %v122, align 8
  ret i32 39
}

define linkonce_odr dso_local i32 @"??$go@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v119 = alloca i32, align 4
  store i32 %a0, ptr %v119, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v119, align 4
  store i32 %t0, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 4, i1 false)
  %t1 = call i32 @"lambda.17"(ptr %m0, ptr %v119)
  ret i32 %t1
}

$"??$go@H@@YAHH@Z" = comdat any

define internal i32 @"lambda.18"(ptr %closure, ptr %a0) {
L0:
  %v119 = alloca ptr, align 8
  %v122 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v119, align 8
  store ptr %a0, ptr %v122, align 8
  ret i32 39
}

define linkonce_odr dso_local i32 @"??$go@D@@YAHD@Z"(i8 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v119 = alloca i8, align 1
  store i8 %a0, ptr %v119, align 1
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 1, i1 false)
  %t0 = load i8, ptr %v119, align 1
  store i8 %t0, ptr %m1, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t1 = call i32 @"lambda.18"(ptr %m0, ptr %v119)
  ret i32 %t1
}

$"??$go@D@@YAHD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ask@AEAU?$Ov@UR1@@V<lambda_1>@?1??c_j@@YAHXZ@@@H@@YAHAEAU?$Ov@UR1@@V<lambda_1>@?1??c_j@@YAHXZ@@@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v142 = alloca ptr, align 8
  %v143 = alloca i32, align 4
  store ptr %a0, ptr %v142, align 8
  store i32 %a1, ptr %v143, align 4
  %t0 = load ptr, ptr %v142, align 8
  %t1 = load i32, ptr %v143, align 4
  %t2 = call i32 @"??RR1@@QEGAAHH@Z"(ptr %t0, i32 %t1)
  ret i32 %t2
}

$"??$ask@AEAU?$Ov@UR1@@V<lambda_1>@?1??c_j@@YAHXZ@@@H@@YAHAEAU?$Ov@UR1@@V<lambda_1>@?1??c_j@@YAHXZ@@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ask@U?$Ov@UR1@@V<lambda_1>@?1??c_j@@YAHXZ@@@H@@YAH$$QEAU?$Ov@UR1@@V<lambda_1>@?1??c_j@@YAHXZ@@@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v142 = alloca ptr, align 8
  %v143 = alloca i32, align 4
  store ptr %a0, ptr %v142, align 8
  store i32 %a1, ptr %v143, align 4
  %t0 = load ptr, ptr %v142, align 8
  %t1 = load i32, ptr %v143, align 4
  %t2 = call i32 @"??RR1@@QEHAAHH@Z"(ptr %t0, i32 %t1)
  ret i32 %t2
}

$"??$ask@U?$Ov@UR1@@V<lambda_1>@?1??c_j@@YAHXZ@@@H@@YAH$$QEAU?$Ov@UR1@@V<lambda_1>@?1??c_j@@YAHXZ@@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ask@AEBU?$Ov@UR1@@V<lambda_1>@?1??c_j@@YAHXZ@@@H@@YAHAEBU?$Ov@UR1@@V<lambda_1>@?1??c_j@@YAHXZ@@@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v142 = alloca ptr, align 8
  %v143 = alloca i32, align 4
  store ptr %a0, ptr %v142, align 8
  store i32 %a1, ptr %v143, align 4
  %t0 = load ptr, ptr %v142, align 8
  %t1 = load i32, ptr %v143, align 4
  %t2 = call i32 @"??RR1@@QEGBAHH@Z"(ptr %t0, i32 %t1)
  ret i32 %t2
}

$"??$ask@AEBU?$Ov@UR1@@V<lambda_1>@?1??c_j@@YAHXZ@@@H@@YAHAEBU?$Ov@UR1@@V<lambda_1>@?1??c_j@@YAHXZ@@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ask@AEAU?$Ov@UR1@@V<lambda_1>@?1??c_j@@YAHXZ@@@PEAH@@YAHAEAU?$Ov@UR1@@V<lambda_1>@?1??c_j@@YAHXZ@@@PEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v142 = alloca ptr, align 8
  %v143 = alloca ptr, align 8
  store ptr %a0, ptr %v142, align 8
  store ptr %a1, ptr %v143, align 8
  %t0 = load ptr, ptr %v142, align 8
  %t1 = load ptr, ptr %v143, align 8
  %t2 = call i32 @"??$?RH@R1@@QEGAAHPEAH@Z"(ptr %t0, ptr %t1)
  ret i32 %t2
}

$"??$ask@AEAU?$Ov@UR1@@V<lambda_1>@?1??c_j@@YAHXZ@@@PEAH@@YAHAEAU?$Ov@UR1@@V<lambda_1>@?1??c_j@@YAHXZ@@@PEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ask@U?$Ov@UR1@@V<lambda_1>@?1??c_j@@YAHXZ@@@PEAH@@YAH$$QEAU?$Ov@UR1@@V<lambda_1>@?1??c_j@@YAHXZ@@@PEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v142 = alloca ptr, align 8
  %v143 = alloca ptr, align 8
  store ptr %a0, ptr %v142, align 8
  store ptr %a1, ptr %v143, align 8
  %t0 = load ptr, ptr %v142, align 8
  %t1 = load ptr, ptr %v143, align 8
  %t2 = call i32 @"??$?RH@R1@@QEHBAHPEAH@Z"(ptr %t0, ptr %t1)
  ret i32 %t2
}

$"??$ask@U?$Ov@UR1@@V<lambda_1>@?1??c_j@@YAHXZ@@@PEAH@@YAH$$QEAU?$Ov@UR1@@V<lambda_1>@?1??c_j@@YAHXZ@@@PEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ask@AEBU?$Ov@UR1@@V<lambda_1>@?1??c_j@@YAHXZ@@@PEAH@@YAHAEBU?$Ov@UR1@@V<lambda_1>@?1??c_j@@YAHXZ@@@PEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v142 = alloca ptr, align 8
  %v143 = alloca ptr, align 8
  store ptr %a0, ptr %v142, align 8
  store ptr %a1, ptr %v143, align 8
  ret i32 9
}

$"??$ask@AEBU?$Ov@UR1@@V<lambda_1>@?1??c_j@@YAHXZ@@@PEAH@@YAHAEBU?$Ov@UR1@@V<lambda_1>@?1??c_j@@YAHXZ@@@PEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ask@AEAU?$Ov@UR2@@V<lambda_1>@?1??c_k@@YAHXZ@@@H@@YAHAEAU?$Ov@UR2@@V<lambda_1>@?1??c_k@@YAHXZ@@@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v142 = alloca ptr, align 8
  %v143 = alloca i32, align 4
  store ptr %a0, ptr %v142, align 8
  store i32 %a1, ptr %v143, align 4
  %t0 = load ptr, ptr %v142, align 8
  %t1 = load i32, ptr %v143, align 4
  %t2 = call i32 @"??RR2@@QEGAAHH@Z"(ptr %t0, i32 %t1)
  ret i32 %t2
}

$"??$ask@AEAU?$Ov@UR2@@V<lambda_1>@?1??c_k@@YAHXZ@@@H@@YAHAEAU?$Ov@UR2@@V<lambda_1>@?1??c_k@@YAHXZ@@@H@Z" = comdat any

define internal i32 @"lambda.19"(ptr %closure, i32 %a0) {
L0:
  %v157 = alloca i32, align 4
  store i32 %a0, ptr %v157, align 4
  ret i32 7
}

define linkonce_odr dso_local i32 @"??$ask@U?$Ov@UR2@@V<lambda_1>@?1??c_k@@YAHXZ@@@H@@YAH$$QEAU?$Ov@UR2@@V<lambda_1>@?1??c_k@@YAHXZ@@@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v142 = alloca ptr, align 8
  %v143 = alloca i32, align 4
  store ptr %a0, ptr %v142, align 8
  store i32 %a1, ptr %v143, align 4
  %t0 = load ptr, ptr %v142, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 1
  %t2 = load i32, ptr %v143, align 4
  %t3 = call i32 @"lambda.19"(ptr %t1, i32 %t2)
  ret i32 %t3
}

$"??$ask@U?$Ov@UR2@@V<lambda_1>@?1??c_k@@YAHXZ@@@H@@YAH$$QEAU?$Ov@UR2@@V<lambda_1>@?1??c_k@@YAHXZ@@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ask@AEBU?$Ov@UR2@@V<lambda_1>@?1??c_k@@YAHXZ@@@H@@YAHAEBU?$Ov@UR2@@V<lambda_1>@?1??c_k@@YAHXZ@@@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v142 = alloca ptr, align 8
  %v143 = alloca i32, align 4
  store ptr %a0, ptr %v142, align 8
  store i32 %a1, ptr %v143, align 4
  %t0 = load ptr, ptr %v142, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 1
  %t2 = load i32, ptr %v143, align 4
  %t3 = call i32 @"lambda.19"(ptr %t1, i32 %t2)
  ret i32 %t3
}

$"??$ask@AEBU?$Ov@UR2@@V<lambda_1>@?1??c_k@@YAHXZ@@@H@@YAHAEBU?$Ov@UR2@@V<lambda_1>@?1??c_k@@YAHXZ@@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??RR1@@QEGAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v126 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v126, align 4
  ret i32 1
}

$"??RR1@@QEGAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??RR1@@QEHAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v128 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v128, align 4
  ret i32 2
}

$"??RR1@@QEHAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??RR1@@QEGBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v130 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v130, align 4
  ret i32 3
}

$"??RR1@@QEGBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?RH@R1@@QEGAAHPEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v133 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v133, align 8
  ret i32 4
}

$"??$?RH@R1@@QEGAAHPEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?RH@R1@@QEHBAHPEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v137 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v137, align 8
  ret i32 5
}

$"??$?RH@R1@@QEHBAHPEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??RR2@@QEGAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v153 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v153, align 4
  ret i32 1
}

$"??RR2@@QEGAAHH@Z" = comdat any

@.str.0 = private unnamed_addr constant [1 x i8] c"\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

