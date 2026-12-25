target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f1@c_two@@YAHH@Z"(i32 %a0) {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = load i32, ptr %v12, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local double @"?f2@c_two@@YANN@Z"(double %a0) {
L0:
  %v14 = alloca double, align 8
  store double %a0, ptr %v14, align 8
  %t0 = load double, ptr %v14, align 8
  %t1 = sitofp i32 3 to double
  %t2 = fmul double %t0, %t1
  ret double %t2
}

define dso_local i32 @"?run@c_two@@YAHXZ"() {
L0:
  %v25 = alloca [1 x i8], align 1
  %t0 = call ptr @"??BB@c_two@@QEAAA6AHH@ZXZ"(ptr %v25)
  %t1 = call i32 %t0(i32 3)
  %t2 = mul nsw i32 %t1, 100
  %t3 = call ptr @"??BB@c_two@@QEAAP6ANN@ZXZ"(ptr %v25)
  %t4 = call double %t3(double 0x3FF0000000000000)
  %t5 = sitofp i32 2 to double
  %t6 = fmul double %t4, %t5
  %t7 = fptosi double %t6 to i32
  %t8 = add nsw i32 %t2, %t7
  ret i32 %t8
}

define dso_local i32 @"?f1@c_ptrs@@YAHH@Z"(i32 %a0) {
L0:
  %v27 = alloca i32, align 4
  store i32 %a0, ptr %v27, align 4
  %t0 = load i32, ptr %v27, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?f2@c_ptrs@@YAHHH@Z"(i32 %a0, i32 %a1) {
L0:
  %v29 = alloca i32, align 4
  %v30 = alloca i32, align 4
  store i32 %a0, ptr %v29, align 4
  store i32 %a1, ptr %v30, align 4
  %t0 = load i32, ptr %v29, align 4
  %t1 = load i32, ptr %v30, align 4
  %t2 = mul nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?run@c_ptrs@@YAHXZ"() {
L0:
  %v42 = alloca [1 x i8], align 1
  %t0 = call ptr @"??BB@c_ptrs@@QEBAP6AHH@ZXZ"(ptr %v42)
  %t1 = call i32 %t0(i32 3)
  %t2 = mul nsw i32 %t1, 100
  %t3 = call ptr @"??BB@c_ptrs@@QEBAP6AHHH@ZXZ"(ptr %v42)
  %t4 = call i32 %t3(i32 4, i32 5)
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define dso_local i32 @"?g1@c_refs@@YAHD@Z"(i8 %a0) {
L0:
  %v44 = alloca i8, align 1
  store i8 %a0, ptr %v44, align 1
  ret i32 1
}

define dso_local i32 @"?g2@c_refs@@YAH_J@Z"(i64 %a0) {
L0:
  %v46 = alloca i64, align 8
  store i64 %a0, ptr %v46, align 8
  ret i32 2
}

define dso_local i32 @"?run@c_refs@@YAHXZ"() {
L0:
  %v57 = alloca [1 x i8], align 1
  %v58 = alloca i8, align 1
  %v59 = alloca i64, align 8
  %t0 = trunc i32 0 to i8
  store i8 %t0, ptr %v58, align 1
  %t1 = sext i32 0 to i64
  store i64 %t1, ptr %v59, align 8
  %t2 = call ptr @"??BB@c_refs@@QEAAA6AHD@ZXZ"(ptr %v57)
  %t3 = load i8, ptr %v58, align 1
  %t4 = call i32 %t2(i8 %t3)
  %t5 = mul nsw i32 %t4, 10
  %t6 = call ptr @"??BB@c_refs@@QEAAA6AH_J@ZXZ"(ptr %v57)
  %t7 = load i64, ptr %v59, align 8
  %t8 = call i32 %t6(i64 %t7)
  %t9 = add nsw i32 %t5, %t8
  ret i32 %t9
}

define dso_local i32 @"?f1@c_temp@@YAHH@Z"(i32 %a0) {
L0:
  %v61 = alloca i32, align 4
  store i32 %a0, ptr %v61, align 4
  %t0 = load i32, ptr %v61, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?f2@c_temp@@YAHN@Z"(double %a0) {
L0:
  %v63 = alloca double, align 8
  store double %a0, ptr %v63, align 8
  ret i32 9
}

define dso_local i8 @"?make@c_temp@@YA?AUB@1@XZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

define dso_local i32 @"?run@c_temp@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %t0 = call i8 @"?make@c_temp@@YA?AUB@1@XZ"()
  store i8 %t0, ptr %m0, align 1
  %t1 = call ptr @"??BB@c_temp@@QEAAP6AHH@ZXZ"(ptr %m0)
  %t2 = call i32 %t1(i32 3)
  %t3 = mul nsw i32 %t2, 10
  %t4 = call i8 @"?make@c_temp@@YA?AUB@1@XZ"()
  store i8 %t4, ptr %m1, align 1
  %t5 = call ptr @"??BB@c_temp@@QEAAP6AHN@ZXZ"(ptr %m1)
  %t6 = call i32 %t5(double 0x3FF8000000000000)
  %t7 = add nsw i32 %t3, %t6
  ret i32 %t7
}

define dso_local i32 @"?f1@c_template_cls@@YAHH@Z"(i32 %a0) {
L0:
  %v76 = alloca i32, align 4
  store i32 %a0, ptr %v76, align 4
  %t0 = load i32, ptr %v76, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?f2@c_template_cls@@YAHN@Z"(double %a0) {
L0:
  %v78 = alloca double, align 8
  store double %a0, ptr %v78, align 8
  ret i32 9
}

define dso_local i32 @"?run@c_template_cls@@YAHXZ"() {
L0:
  %v91 = alloca [1 x i8], align 1
  %t0 = call ptr @"??B?$B@H@c_template_cls@@QEAAP6AHH@ZXZ"(ptr %v91)
  %t1 = call i32 %t0(i32 3)
  %t2 = mul nsw i32 %t1, 10
  %t3 = call ptr @"??B?$B@H@c_template_cls@@QEAAP6AHN@ZXZ"(ptr %v91)
  %t4 = call i32 %t3(double 0x3FF8000000000000)
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define dso_local i32 @"?g@c_a@@YAHN@Z"(double %a0) {
L0:
  %v97 = alloca double, align 8
  store double %a0, ptr %v97, align 8
  ret i32 6
}

define dso_local i32 @"?run@c_a@@YAHXZ"() {
L0:
  %v106 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0D@c_a@@QEAA@A6AHH@Z@Z"(ptr %v106, ptr @"??$g@H@c_a@@YAHH@Z")
  %t1 = load i32, ptr %v106, align 4
  ret i32 %t1
}

define dso_local i32 @"?g@c_b@@YAHN@Z"(double %a0) {
L0:
  %v112 = alloca double, align 8
  store double %a0, ptr %v112, align 8
  ret i32 6
}

define dso_local i32 @"?run@c_b@@YAHXZ"() {
L0:
  %v121 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0D@c_b@@QEAA@A6AHPEAH@Z@Z"(ptr %v121, ptr @"??$g@H@c_b@@YAHPEAH@Z")
  %t1 = load i32, ptr %v121, align 4
  ret i32 %t1
}

define dso_local i32 @"?g@c_c@@YAHN@Z"(double %a0) {
L0:
  %v127 = alloca double, align 8
  store double %a0, ptr %v127, align 8
  ret i32 6
}

define dso_local i32 @"?run@c_c@@YAHXZ"() {
L0:
  %v138 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0D@c_c@@QEAA@P6AHH@Z0@Z"(ptr %v138, ptr @"??$g@H@c_c@@YAHH@Z", ptr null)
  %t1 = load i32, ptr %v138, align 4
  ret i32 %t1
}

define dso_local i32 @"?f@c_d@@YAHH@Z"(i32 %a0) {
L0:
  %v144 = alloca i32, align 4
  store i32 %a0, ptr %v144, align 4
  %t0 = load i32, ptr %v144, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@c_d@@YAHXZ"() {
L0:
  %v155 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0D@c_d@@QEAA@P6AHH@Z0@Z"(ptr %v155, ptr @"??$g@H@c_d@@YAHH@Z", ptr @"?f@c_d@@YAHH@Z")
  %t1 = load i32, ptr %v155, align 4
  ret i32 %t1
}

define dso_local i32 @"?f@c_o1@@YAHH@Z"(i32 %a0) {
L0:
  %v159 = alloca i32, align 4
  store i32 %a0, ptr %v159, align 4
  %t0 = load i32, ptr %v159, align 4
  ret i32 %t0
}

define dso_local i32 @"?g@c_o1@@YAHN@Z"(double %a0) {
L0:
  %v169 = alloca double, align 8
  store double %a0, ptr %v169, align 8
  ret i32 6
}

define dso_local void @"?z@c_o1@@YAXAEBUC@1@@Z"(ptr %a0) {
L0:
  %v200 = alloca ptr, align 8
  store ptr %a0, ptr %v200, align 8
  ret void
}

define dso_local i32 @"?run@c_o1@@YAHXZ"() {
L0:
  %v217 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0D@c_o1@@QEAA@A6AHPEAH@Z@Z"(ptr %v217, ptr @"??$g@H@c_o1@@YAHPEAH@Z")
  %t1 = load i32, ptr %v217, align 4
  ret i32 %t1
}

define dso_local i32 @"?f@c_o3@@YAHH@Z"(i32 %a0) {
L0:
  %v221 = alloca i32, align 4
  store i32 %a0, ptr %v221, align 4
  %t0 = load i32, ptr %v221, align 4
  ret i32 %t0
}

define dso_local i32 @"?g@c_o3@@YAHN@Z"(double %a0) {
L0:
  %v231 = alloca double, align 8
  store double %a0, ptr %v231, align 8
  ret i32 6
}

define dso_local void @"?z@c_o3@@YAXAEBUC@1@@Z"(ptr %a0) {
L0:
  %v262 = alloca ptr, align 8
  store ptr %a0, ptr %v262, align 8
  ret void
}

define dso_local i32 @"?run@c_o3@@YAHXZ"() {
L0:
  %v279 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0G@c_o3@@QEAA@P6AHH@Z0@Z"(ptr %v279, ptr @"??$g@H@c_o3@@YAHH@Z", ptr @"?f@c_o3@@YAHH@Z")
  %t1 = load i32, ptr %v279, align 4
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v281 = alloca i32, align 4
  store i32 0, ptr %v281, align 4
  %t0 = load i32, ptr %v281, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?run@c_two@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v281, align 4
  %t4 = load i32, ptr %v281, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?run@c_ptrs@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v281, align 4
  %t8 = load i32, ptr %v281, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?run@c_refs@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v281, align 4
  %t12 = load i32, ptr %v281, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?run@c_temp@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v281, align 4
  %t16 = load i32, ptr %v281, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?run@c_template_cls@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v281, align 4
  %t20 = load i32, ptr %v281, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?run@c_a@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v281, align 4
  %t24 = load i32, ptr %v281, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?run@c_b@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v281, align 4
  %t28 = load i32, ptr %v281, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?run@c_c@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v281, align 4
  %t32 = load i32, ptr %v281, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?run@c_d@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v281, align 4
  %t36 = load i32, ptr %v281, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?run@c_o1@@YAHXZ"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v281, align 4
  %t40 = load i32, ptr %v281, align 4
  %t41 = mul i32 %t40, 31
  %t42 = call i32 @"?run@c_o3@@YAHXZ"()
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v281, align 4
  %t44 = load i32, ptr %v281, align 4
  %t45 = urem i32 %t44, 1000000007
  ret i32 %t45
}

define linkonce_odr dso_local ptr @"??BB@c_two@@QEAAA6AHH@ZXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?f1@c_two@@YAHH@Z"
}

$"??BB@c_two@@QEAAA6AHH@ZXZ" = comdat any

define linkonce_odr dso_local ptr @"??BB@c_two@@QEAAP6ANN@ZXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?f2@c_two@@YANN@Z"
}

$"??BB@c_two@@QEAAP6ANN@ZXZ" = comdat any

define linkonce_odr dso_local ptr @"??BB@c_ptrs@@QEBAP6AHH@ZXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?f1@c_ptrs@@YAHH@Z"
}

$"??BB@c_ptrs@@QEBAP6AHH@ZXZ" = comdat any

define linkonce_odr dso_local ptr @"??BB@c_ptrs@@QEBAP6AHHH@ZXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?f2@c_ptrs@@YAHHH@Z"
}

$"??BB@c_ptrs@@QEBAP6AHHH@ZXZ" = comdat any

define linkonce_odr dso_local ptr @"??BB@c_refs@@QEAAA6AHD@ZXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?g1@c_refs@@YAHD@Z"
}

$"??BB@c_refs@@QEAAA6AHD@ZXZ" = comdat any

define linkonce_odr dso_local ptr @"??BB@c_refs@@QEAAA6AH_J@ZXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?g2@c_refs@@YAH_J@Z"
}

$"??BB@c_refs@@QEAAA6AH_J@ZXZ" = comdat any

define linkonce_odr dso_local ptr @"??BB@c_temp@@QEAAP6AHH@ZXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?f1@c_temp@@YAHH@Z"
}

$"??BB@c_temp@@QEAAP6AHH@ZXZ" = comdat any

define linkonce_odr dso_local ptr @"??BB@c_temp@@QEAAP6AHN@ZXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?f2@c_temp@@YAHN@Z"
}

$"??BB@c_temp@@QEAAP6AHN@ZXZ" = comdat any

define linkonce_odr dso_local ptr @"??B?$B@H@c_template_cls@@QEAAP6AHH@ZXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?f1@c_template_cls@@YAHH@Z"
}

$"??B?$B@H@c_template_cls@@QEAAP6AHH@ZXZ" = comdat any

define linkonce_odr dso_local ptr @"??B?$B@H@c_template_cls@@QEAAP6AHN@ZXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?f2@c_template_cls@@YAHN@Z"
}

$"??B?$B@H@c_template_cls@@QEAAP6AHN@ZXZ" = comdat any

define linkonce_odr dso_local i32 @"??$g@H@c_a@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v94 = alloca i32, align 4
  store i32 %a0, ptr %v94, align 4
  %t0 = load i32, ptr %v94, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"??$g@H@c_a@@YAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0D@c_a@@QEAA@A6AHH@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v103 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v103, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v103, align 8
  %t3 = call i32 %t2(i32 2)
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0D@c_a@@QEAA@A6AHH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@H@c_b@@YAHPEAH@Z"(ptr %a0) comdat {
L0:
  %v109 = alloca ptr, align 8
  store ptr %a0, ptr %v109, align 8
  ret i32 5
}

$"??$g@H@c_b@@YAHPEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0D@c_b@@QEAA@A6AHPEAH@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v118 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v118, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v118, align 8
  %t3 = call i32 %t2(ptr null)
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0D@c_b@@QEAA@A6AHPEAH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@H@c_c@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v124 = alloca i32, align 4
  store i32 %a0, ptr %v124, align 4
  %t0 = load i32, ptr %v124, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"??$g@H@c_c@@YAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0D@c_c@@QEAA@P6AHH@Z0@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v134 = alloca ptr, align 8
  %v135 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v134, align 8
  store ptr %a1, ptr %v135, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v134, align 8
  %t3 = call i32 %t2(i32 2)
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0D@c_c@@QEAA@P6AHH@Z0@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@H@c_d@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v141 = alloca i32, align 4
  store i32 %a0, ptr %v141, align 4
  %t0 = load i32, ptr %v141, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"??$g@H@c_d@@YAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0D@c_d@@QEAA@P6AHH@Z0@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v151 = alloca ptr, align 8
  %v152 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v151, align 8
  store ptr %a1, ptr %v152, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v151, align 8
  %t3 = call i32 %t2(i32 2)
  %t4 = load ptr, ptr %v152, align 8
  %t5 = call i32 %t4(i32 1)
  %t6 = add nsw i32 %t3, %t5
  store i32 %t6, ptr %t1, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0D@c_d@@QEAA@P6AHH@Z0@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@H@c_o1@@YAHPEAH@Z"(ptr %a0) comdat {
L0:
  %v166 = alloca ptr, align 8
  store ptr %a0, ptr %v166, align 8
  ret i32 5
}

$"??$g@H@c_o1@@YAHPEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0D@c_o1@@QEAA@A6AHPEAH@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v189 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v189, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v189, align 8
  %t3 = call i32 %t2(ptr null)
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0D@c_o1@@QEAA@A6AHPEAH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@H@c_o3@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v224 = alloca i32, align 4
  store i32 %a0, ptr %v224, align 4
  %t0 = load i32, ptr %v224, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"??$g@H@c_o3@@YAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0G@c_o3@@QEAA@P6AHH@Z0@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v275 = alloca ptr, align 8
  %v276 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v275, align 8
  store ptr %a1, ptr %v276, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v275, align 8
  %t3 = call i32 %t2(i32 1)
  %t4 = mul nsw i32 %t3, 10
  %t5 = load ptr, ptr %v276, align 8
  %t6 = call i32 %t5(i32 2)
  %t7 = add nsw i32 %t4, %t6
  store i32 %t7, ptr %t1, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0G@c_o3@@QEAA@P6AHH@Z0@Z" = comdat any

