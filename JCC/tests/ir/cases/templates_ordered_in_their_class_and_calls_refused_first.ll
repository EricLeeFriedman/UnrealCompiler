target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f@n0@@YAHU?$pair@PEAH_N@1@H@Z"(ptr %a0, i32 %a1) {
L0:
  %v35 = alloca ptr, align 8
  %v36 = alloca i32, align 4
  store ptr %a0, ptr %v35, align 8
  store i32 %a1, ptr %v36, align 4
  %t0 = load ptr, ptr %v35, align 8
  %t1 = call i32 @"??$collect@H@?$node@H@n0@@SAHAEBU?$pair@PEAH_N@1@AEAH@Z"(ptr %t0, ptr %v36)
  ret i32 %t1
}

define dso_local i32 @"?run@n0@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  %t0 = call i32 @"?f@n0@@YAHU?$pair@PEAH_N@1@H@Z"(ptr %m0, i32 1)
  ret i32 %t0
}

define dso_local i32 @"?f@n1@@YAHU?$pair@PEAH_N@1@H@Z"(ptr %a0, i32 %a1) {
L0:
  %v63 = alloca ptr, align 8
  %v64 = alloca i32, align 4
  store ptr %a0, ptr %v63, align 8
  store i32 %a1, ptr %v64, align 4
  %t0 = load ptr, ptr %v63, align 8
  %t1 = call i32 @"??$collect@H@?$node@H@n1@@SAHAEBU?$pair@PEAH_N@1@AEAH@Z"(ptr %t0, ptr %v64)
  ret i32 %t1
}

define dso_local i32 @"?run@n1@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  %t0 = call i32 @"?f@n1@@YAHU?$pair@PEAH_N@1@H@Z"(ptr %m0, i32 1)
  ret i32 %t0
}

define dso_local i32 @"?run@n2@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"?go@?$node@H@n2@@QEAAHXZ"(ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?run@n3@@YAHXZ"() {
L0:
  %v119 = alloca i32, align 4
  store i32 1, ptr %v119, align 4
  %t0 = call i32 @"??$collect@H@?$node@H@n3@@SAHPEAHAEAH@Z"(ptr %v119, ptr %v119)
  ret i32 %t0
}

define dso_local i32 @"?run@n4@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %v147 = alloca i32, align 4
  store i32 1, ptr %v147, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  %t0 = call i32 @"??$collect@H@?$node@H@n4@@SAHAEBU?$pair@Uin@?$node@H@n4@@_N@1@AEAH@Z"(ptr %m0, ptr %v147)
  ret i32 %t0
}

define dso_local i32 @"?f@n5@@YAHU?$pair@PEAH_N@1@H@Z"(ptr %a0, i32 %a1) {
L0:
  %v172 = alloca ptr, align 8
  %v173 = alloca i32, align 4
  store ptr %a0, ptr %v172, align 8
  store i32 %a1, ptr %v173, align 4
  %t0 = load ptr, ptr %v172, align 8
  %t1 = call i32 @"??$collect@H@?$node@H@n5@@SAHAEBU?$pair@PEAH_N@1@AEAH@Z"(ptr %t0, ptr %v173)
  ret i32 %t1
}

define dso_local i32 @"?run@n5@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  %t0 = call i32 @"?f@n5@@YAHU?$pair@PEAH_N@1@H@Z"(ptr %m0, i32 1)
  ret i32 %t0
}

define dso_local i32 @"?f@n6@@YAHU?$pair@PEAH_N@1@H@Z"(ptr %a0, i32 %a1) {
L0:
  %v202 = alloca ptr, align 8
  %v203 = alloca i32, align 4
  store ptr %a0, ptr %v202, align 8
  store i32 %a1, ptr %v203, align 4
  %t0 = load ptr, ptr %v202, align 8
  %t1 = call i32 @"??$collect@H@?$node@H@n6@@SAHAEBU?$pair@PEAH_N@1@AEAH@Z"(ptr %t0, ptr %v203)
  ret i32 %t1
}

define dso_local i32 @"?run@n6@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  %t0 = call i32 @"?f@n6@@YAHU?$pair@PEAH_N@1@H@Z"(ptr %m0, i32 1)
  ret i32 %t0
}

define dso_local i32 @"?run@n7@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %m0, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m1, i8 0, i64 16, i1 false)
  %t1 = call i32 @"??$g@H@n7@@YAHAEBU?$pair@PEAH_N@0@U?$node@H@0@H@Z"(ptr %m1, i32 %t0, i32 3)
  ret i32 %t1
}

define dso_local i32 @"?run@n8@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 8 %m1, i8 0, i64 16, i1 false)
  %t0 = call i32 @"??$g@H@?$base@H@n8@@QEAAHAEBU?$pair@PEAH_N@1@H@Z"(ptr %m0, ptr %m1, i32 3)
  %t1 = call i32 @"?go@?$node@H@n8@@QEAAHXZ"(ptr %m2)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define dso_local i32 @"?run@n9@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v293 = alloca i32, align 4
  %v294 = alloca i32, align 4
  store i32 1, ptr %v293, align 4
  store i32 2, ptr %v294, align 4
  store i32 4, ptr %m0, align 4
  store i32 3, ptr %m1, align 4
  %t0 = call i32 @"??$f@H@?$node@H@n9@@SAHAEBH$$QEAH@Z"(ptr %m1, ptr %m0)
  %t1 = load i32, ptr %v293, align 4
  %t2 = call i32 @"??$g@D@?$node@H@n9@@SAHHD@Z"(i32 %t1, i8 99)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t0, %t3
  %t5 = load i32, ptr %v293, align 4
  %t6 = call i32 @"??$g@H@?$node@D@n9@@SAHHPEAH@Z"(i32 %t5, ptr %v293)
  %t7 = mul nsw i32 %t6, 1000
  %t8 = add nsw i32 %t4, %t7
  ret i32 %t8
}

define dso_local i32 @"?run@n10@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m1, i8 0, i64 16, i1 false)
  %t0 = call ptr @"??$?0H@?$node@H@n10@@QEAA@AEBU?$pair@PEAH_N@1@H@Z"(ptr %m0, ptr %m1, i32 3)
  %t1 = load i32, ptr %m0, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m3, i8 0, i64 16, i1 false)
  %t2 = call ptr @"??$?0H@?$node@H@n10@@QEAA@AEBU?$pair@PEAH_N@1@H@Z"(ptr %m2, ptr %m3, i32 3)
  %t3 = call i32 @"??$?HH@?$node@H@n10@@QEAAHPEAH@Z"(ptr %m2, ptr null)
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

define dso_local i32 @"?run@n11@@YAHXZ"() {
L0:
  %t0 = mul nsw i32 5, 10
  %t1 = add nsw i32 %t0, 2
  ret i32 %t1
}

define dso_local i32 @"?run@n12@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f@H@n12@@YA?A_PHH@Z"(i32 3, i32 4)
  ret i32 %t0
}

define dso_local i32 @"?run@n13@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m1, align 1
  %t1 = call i32 @"??$?RH@S@n13@@QEBA?A_PHU01@@Z"(ptr %m0, i32 3, i8 %t0)
  ret i32 %t1
}

define dso_local i32 @"?run@n14@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f@HH@n14@@YA?A_PHHH@Z"(i32 3, i32 4, i32 5)
  ret i32 %t0
}

define dso_local i32 @"?run@n15@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f@H@n15@@YA?A_PHH@Z"(i32 3, i32 4)
  ret i32 %t0
}

define dso_local i32 @"?f@n16@@YAHH@Z"(i32 %a0) {
L0:
  %v448 = alloca i32, align 4
  store i32 %a0, ptr %v448, align 4
  %t0 = load i32, ptr %v448, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?run@n16@@YAHXZ"() {
L0:
  %t0 = call i32 @"?f@n16@@YAHH@Z"(i32 3)
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v452 = alloca i32, align 4
  store i32 7, ptr %v452, align 4
  %t0 = load i32, ptr %v452, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?run@n0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v452, align 4
  %t4 = load i32, ptr %v452, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?run@n1@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v452, align 4
  %t8 = load i32, ptr %v452, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?run@n2@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v452, align 4
  %t12 = load i32, ptr %v452, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?run@n3@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v452, align 4
  %t16 = load i32, ptr %v452, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?run@n4@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v452, align 4
  %t20 = load i32, ptr %v452, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?run@n5@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v452, align 4
  %t24 = load i32, ptr %v452, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?run@n6@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v452, align 4
  %t28 = load i32, ptr %v452, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?run@n7@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v452, align 4
  %t32 = load i32, ptr %v452, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?run@n8@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v452, align 4
  %t36 = load i32, ptr %v452, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?run@n9@@YAHXZ"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v452, align 4
  %t40 = load i32, ptr %v452, align 4
  %t41 = mul i32 %t40, 31
  %t42 = call i32 @"?run@n10@@YAHXZ"()
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v452, align 4
  %t44 = load i32, ptr %v452, align 4
  %t45 = mul i32 %t44, 31
  %t46 = call i32 @"?run@n11@@YAHXZ"()
  %t47 = add i32 %t45, %t46
  store i32 %t47, ptr %v452, align 4
  %t48 = load i32, ptr %v452, align 4
  %t49 = mul i32 %t48, 31
  %t50 = call i32 @"?run@n12@@YAHXZ"()
  %t51 = add i32 %t49, %t50
  store i32 %t51, ptr %v452, align 4
  %t52 = load i32, ptr %v452, align 4
  %t53 = mul i32 %t52, 31
  %t54 = call i32 @"?run@n13@@YAHXZ"()
  %t55 = add i32 %t53, %t54
  store i32 %t55, ptr %v452, align 4
  %t56 = load i32, ptr %v452, align 4
  %t57 = mul i32 %t56, 31
  %t58 = call i32 @"?run@n14@@YAHXZ"()
  %t59 = add i32 %t57, %t58
  store i32 %t59, ptr %v452, align 4
  %t60 = load i32, ptr %v452, align 4
  %t61 = mul i32 %t60, 31
  %t62 = call i32 @"?run@n15@@YAHXZ"()
  %t63 = add i32 %t61, %t62
  store i32 %t63, ptr %v452, align 4
  %t64 = load i32, ptr %v452, align 4
  %t65 = mul i32 %t64, 31
  %t66 = call i32 @"?run@n16@@YAHXZ"()
  %t67 = add i32 %t65, %t66
  store i32 %t67, ptr %v452, align 4
  %t68 = load i32, ptr %v452, align 4
  ret i32 %t68
}

define linkonce_odr dso_local i32 @"??$collect@H@?$node@H@n0@@SAHAEBU?$pair@PEAH_N@1@AEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v25 = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  store ptr %a1, ptr %v26, align 8
  ret i32 1
}

$"??$collect@H@?$node@H@n0@@SAHAEBU?$pair@PEAH_N@1@AEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$collect@H@?$node@H@n1@@SAHAEBU?$pair@PEAH_N@1@AEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v53 = alloca ptr, align 8
  %v54 = alloca ptr, align 8
  store ptr %a0, ptr %v53, align 8
  store ptr %a1, ptr %v54, align 8
  ret i32 1
}

$"??$collect@H@?$node@H@n1@@SAHAEBU?$pair@PEAH_N@1@AEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"?go@?$node@H@n2@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  %t1 = call i32 @"??$collect@H@?$node@H@n2@@QEAAHAEBU?$pair@PEAH_N@1@H@Z"(ptr %t0, ptr %m0, i32 3)
  ret i32 %t1
}

$"?go@?$node@H@n2@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$collect@H@?$node@H@n3@@SAHPEAHAEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v108 = alloca ptr, align 8
  %v109 = alloca ptr, align 8
  store ptr %a0, ptr %v108, align 8
  store ptr %a1, ptr %v109, align 8
  ret i32 1
}

$"??$collect@H@?$node@H@n3@@SAHPEAHAEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$collect@H@?$node@H@n4@@SAHAEBU?$pair@Uin@?$node@H@n4@@_N@1@AEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v136 = alloca ptr, align 8
  %v137 = alloca ptr, align 8
  store ptr %a0, ptr %v136, align 8
  store ptr %a1, ptr %v137, align 8
  ret i32 1
}

$"??$collect@H@?$node@H@n4@@SAHAEBU?$pair@Uin@?$node@H@n4@@_N@1@AEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$collect@H@?$node@H@n5@@SAHAEBU?$pair@PEAH_N@1@AEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v162 = alloca ptr, align 8
  %v163 = alloca ptr, align 8
  store ptr %a0, ptr %v162, align 8
  store ptr %a1, ptr %v163, align 8
  ret i32 1
}

$"??$collect@H@?$node@H@n5@@SAHAEBU?$pair@PEAH_N@1@AEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$collect@H@?$node@H@n6@@SAHAEBU?$pair@PEAH_N@1@AEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v192 = alloca ptr, align 8
  %v193 = alloca ptr, align 8
  store ptr %a0, ptr %v192, align 8
  store ptr %a1, ptr %v193, align 8
  ret i32 1
}

$"??$collect@H@?$node@H@n6@@SAHAEBU?$pair@PEAH_N@1@AEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@H@n7@@YAHAEBU?$pair@PEAH_N@0@U?$node@H@0@H@Z"(ptr %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v221 = alloca ptr, align 8
  %v222 = alloca [4 x i8], align 4
  %v223 = alloca i32, align 4
  store ptr %a0, ptr %v221, align 8
  store i32 %a1, ptr %v222, align 4
  store i32 %a2, ptr %v223, align 4
  ret i32 1
}

$"??$g@H@n7@@YAHAEBU?$pair@PEAH_N@0@U?$node@H@0@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@H@?$base@H@n8@@QEAAHAEBU?$pair@PEAH_N@1@H@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v248 = alloca ptr, align 8
  %v249 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v248, align 8
  store i32 %a1, ptr %v249, align 4
  ret i32 1
}

$"??$g@H@?$base@H@n8@@QEAAHAEBU?$pair@PEAH_N@1@H@Z" = comdat any

define linkonce_odr dso_local i32 @"?go@?$node@H@n8@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  %t1 = call i32 @"??$g@H@?$base@H@n8@@QEAAHAEBU?$pair@PEAH_N@1@H@Z"(ptr %t0, ptr %m0, i32 1)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = trunc i32 1 to i8
  call void @llvm.memset.p0.i64(ptr align 8 %m1, i8 0, i64 16, i1 false)
  %t4 = call i32 @"??$g@D@?$base@H@n8@@QEAAHAEBU?$pair@PEAH_N@1@D@Z"(ptr %t2, ptr %m1, i8 %t3)
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t1, %t5
  ret i32 %t6
}

$"?go@?$node@H@n8@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@H@?$node@H@n9@@SAHAEBH$$QEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v272 = alloca ptr, align 8
  %v273 = alloca ptr, align 8
  store ptr %a0, ptr %v272, align 8
  store ptr %a1, ptr %v273, align 8
  ret i32 1
}

$"??$f@H@?$node@H@n9@@SAHAEBH$$QEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@D@?$node@H@n9@@SAHHD@Z"(i32 %a0, i8 %a1) comdat {
L0:
  %v283 = alloca i32, align 4
  %v284 = alloca i8, align 1
  store i32 %a0, ptr %v283, align 4
  store i8 %a1, ptr %v284, align 1
  ret i32 1
}

$"??$g@D@?$node@H@n9@@SAHHD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@H@?$node@D@n9@@SAHHPEAH@Z"(i32 %a0, ptr %a1) comdat {
L0:
  %v288 = alloca i32, align 4
  %v289 = alloca ptr, align 8
  store i32 %a0, ptr %v288, align 4
  store ptr %a1, ptr %v289, align 8
  ret i32 3
}

$"??$g@H@?$node@D@n9@@SAHHPEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0H@?$node@H@n10@@QEAA@AEBU?$pair@PEAH_N@1@H@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v310 = alloca ptr, align 8
  %v311 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v310, align 8
  store i32 %a1, ptr %v311, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0H@?$node@H@n10@@QEAA@AEBU?$pair@PEAH_N@1@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?HH@?$node@H@n10@@QEAAHPEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v322 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v322, align 8
  ret i32 1
}

$"??$?HH@?$node@H@n10@@QEAAHPEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@H@n12@@YA?A_PHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v400 = alloca i32, align 4
  %v401 = alloca i32, align 4
  store i32 %a0, ptr %v400, align 4
  store i32 %a1, ptr %v401, align 4
  %t0 = load i32, ptr %v401, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"??$f@H@n12@@YA?A_PHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?RH@S@n13@@QEBA?A_PHU01@@Z"(ptr %this, i32 %a0, i8 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v414 = alloca i32, align 4
  %v415 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v414, align 4
  store i8 %a1, ptr %v415, align 1
  ret i32 7
}

$"??$?RH@S@n13@@QEBA?A_PHU01@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@HH@n14@@YA?A_PHHH@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v426 = alloca i32, align 4
  %v454 = alloca i32, align 4
  %v455 = alloca i32, align 4
  store i32 %a0, ptr %v426, align 4
  store i32 %a1, ptr %v454, align 4
  store i32 %a2, ptr %v455, align 4
  %t0 = load i32, ptr %v426, align 4
  %t1 = load i32, ptr %v454, align 4
  %t2 = add nsw i32 %t0, %t1
  %t3 = load i32, ptr %v455, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

$"??$f@HH@n14@@YA?A_PHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@H@n15@@YA?A_PHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v438 = alloca i32, align 4
  %v439 = alloca i32, align 4
  store i32 %a0, ptr %v438, align 4
  store i32 %a1, ptr %v439, align 4
  %t0 = load i32, ptr %v439, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"??$f@H@n15@@YA?A_PHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$collect@H@?$node@H@n2@@QEAAHAEBU?$pair@PEAH_N@1@H@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v81 = alloca ptr, align 8
  %v82 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v81, align 8
  store i32 %a1, ptr %v82, align 4
  ret i32 1
}

$"??$collect@H@?$node@H@n2@@QEAAHAEBU?$pair@PEAH_N@1@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@D@?$base@H@n8@@QEAAHAEBU?$pair@PEAH_N@1@D@Z"(ptr %this, ptr %a0, i8 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v248 = alloca ptr, align 8
  %v249 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v248, align 8
  store i8 %a1, ptr %v249, align 1
  ret i32 1
}

$"??$g@D@?$base@H@n8@@QEAAHAEBU?$pair@PEAH_N@1@D@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

