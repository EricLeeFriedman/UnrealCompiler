target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?variable@@3HA" = dso_local global i32 5, align 4

define dso_local i32 @"?f@@YAHJ@Z"(i32 %a0) {
L0:
  %v11 = alloca i32, align 4
  store i32 %a0, ptr %v11, align 4
  ret i32 1
}

define dso_local i32 @"?h@n@@YAHJ@Z"(i32 %a0) {
L0:
  %v14 = alloca i32, align 4
  store i32 %a0, ptr %v14, align 4
  ret i32 1
}

define dso_local i32 @"??Hn@@YAHUS@0@J@Z"(i8 %a0, i32 %a1) {
L0:
  %v18 = alloca [1 x i8], align 1
  %v19 = alloca i32, align 4
  store i8 %a0, ptr %v18, align 1
  store i32 %a1, ptr %v19, align 4
  ret i32 1
}

define dso_local i32 @"?outside@?$X@D@@QEAAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"?f@@YAHJ@Z"(i32 1)
  %t1 = add nsw i32 %t0, 30
  ret i32 %t1
}

define dso_local i32 @"?f@@YAHH@Z"(i32 %a0) {
L0:
  %v103 = alloca i32, align 4
  store i32 %a0, ptr %v103, align 4
  ret i32 2
}

define dso_local i32 @"?h@n@@YAHH@Z"(i32 %a0) {
L0:
  %v106 = alloca i32, align 4
  store i32 %a0, ptr %v106, align 4
  ret i32 2
}

define dso_local i32 @"??Hn@@YAHUS@0@H@Z"(i8 %a0, i32 %a1) {
L0:
  %v108 = alloca [1 x i8], align 1
  %v109 = alloca i32, align 4
  store i8 %a0, ptr %v108, align 1
  store i32 %a1, ptr %v109, align 4
  ret i32 2
}

define dso_local i32 @"?c_function@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$function@H@@YAHH@Z"(i32 1)
  ret i32 %t0
}

define dso_local i32 @"?c_operators@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$operators@H@@YAHH@Z"(i32 1)
  ret i32 %t0
}

define dso_local i32 @"?c_only_later@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$only_later@D@@YAHD@Z"(i8 99)
  ret i32 %t0
}

define dso_local i32 @"?c_members@@YAHXZ"() {
L0:
  %v115 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0?$X@H@@QEAA@H@Z"(ptr %v115, i32 3)
  %t1 = load i32, ptr %v115, align 4
  %t2 = mul nsw i32 %t1, 1000
  %t3 = call i32 @"?member@?$X@H@@QEAAHXZ"(ptr %v115)
  %t4 = mul nsw i32 %t3, 100
  %t5 = add nsw i32 %t2, %t4
  %t6 = call i32 @"?outside@?$X@H@@QEAAHXZ"(ptr %v115)
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

define dso_local i32 @"?c_members_outside@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %t0 = call ptr @"??0?$X@H@@QEAA@H@Z"(ptr %m0, i32 0)
  %t1 = call i32 @"??$both@H@?$X@H@@QEAAHH@Z"(ptr %m0, i32 1)
  %t2 = call i32 @"?inside@In@?$X@H@@QEAAHXZ"(ptr %m1)
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define dso_local i32 @"?c_specializations@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %t0 = trunc i32 1 to i8
  %t1 = call ptr @"??0?$X@D@@QEAA@D@Z"(ptr %m0, i8 %t0)
  %t2 = call i32 @"?outside@?$X@D@@QEAAHXZ"(ptr %m0)
  %t3 = mul nsw i32 %t2, 100
  %t4 = call i32 @"?m@?$Y@D@@QEAAHXZ"(ptr %m1)
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?m@?$Y@H@@QEAAHXZ"(ptr %m2)
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

define dso_local i32 @"?c_at_once@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$deduced@H@@YA?A_PH@Z"(i32 1)
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"??$constant@H@@YAHH@Z"(i32 1)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"??$written@H@@YAHH@Z"(i32 1)
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define dso_local i32 @"?c_inside@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$lambda@H@@YAHH@Z"(i32 1)
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"??$local@H@@YAHH@Z"(i32 1)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v121 = alloca i32, align 4
  store i32 0, ptr %v121, align 4
  %t0 = load i32, ptr %v121, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_function@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v121, align 4
  %t4 = load i32, ptr %v121, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_operators@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v121, align 4
  %t8 = load i32, ptr %v121, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_only_later@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v121, align 4
  %t12 = load i32, ptr %v121, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_members@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v121, align 4
  %t16 = load i32, ptr %v121, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_members_outside@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v121, align 4
  %t20 = load i32, ptr %v121, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_specializations@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v121, align 4
  %t24 = load i32, ptr %v121, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_at_once@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v121, align 4
  %t28 = load i32, ptr %v121, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?c_inside@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v121, align 4
  %t32 = load i32, ptr %v121, align 4
  %t33 = and i32 %t32, 2147483647
  ret i32 %t33
}

define linkonce_odr dso_local i32 @"??$function@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v22 = alloca i32, align 4
  store i32 %a0, ptr %v22, align 4
  %t0 = call i32 @"?f@@YAHH@Z"(i32 1)
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"?h@n@@YAHH@Z"(i32 1)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$function@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$operators@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v26 = alloca i32, align 4
  %v122 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v26, align 4
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??Hn@@YAHUS@0@H@Z"(i8 %t0, i32 1)
  ret i32 %t1
}

$"??$operators@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$only_later@D@@YAHD@Z"(i8 %a0) comdat {
L0:
  %v30 = alloca i8, align 1
  %v123 = alloca [4 x i8], align 4
  store i8 %a0, ptr %v30, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v123, i8 0, i64 4, i1 false)
  store i32 3, ptr %v123, align 4
  %t0 = load i32, ptr %v123, align 4
  %t1 = load i32, ptr @"?variable@@3HA", align 4
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"??$later@D@@YAHH@Z"(i32 1)
  %t4 = add nsw i32 %t2, %t3
  %t5 = add nsw i32 %t4, 3
  %t6 = sext i32 %t5 to i64
  %t7 = add i64 %t6, 3
  %t8 = trunc i64 %t7 to i32
  ret i32 %t8
}

$"??$only_later@D@@YAHD@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$X@H@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v38, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v38, align 4
  %t3 = call i32 @"?f@@YAHH@Z"(i32 1)
  %t4 = add nsw i32 %t2, %t3
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$X@H@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"?member@?$X@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"?f@@YAHH@Z"(i32 1)
  ret i32 %t0
}

$"?member@?$X@H@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?outside@?$X@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"?f@@YAHH@Z"(i32 1)
  %t1 = add nsw i32 %t0, 10
  ret i32 %t1
}

$"?outside@?$X@H@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$both@H@?$X@H@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v53 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v53, align 4
  %t0 = call i32 @"?f@@YAHH@Z"(i32 1)
  %t1 = add nsw i32 %t0, 20
  ret i32 %t1
}

$"??$both@H@?$X@H@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?inside@In@?$X@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"?f@@YAHH@Z"(i32 1)
  ret i32 %t0
}

$"?inside@In@?$X@H@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$X@D@@QEAA@D@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v38, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i8, ptr %v38, align 1
  %t3 = call i32 @"?f@@YAHH@Z"(i32 1)
  %t4 = sext i8 %t2 to i32
  %t5 = add nsw i32 %t4, %t3
  %t6 = trunc i32 %t5 to i8
  store i8 %t6, ptr %t1, align 1
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0?$X@D@@QEAA@D@Z" = comdat any

define linkonce_odr dso_local i32 @"?m@?$Y@D@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"?f@@YAHH@Z"(i32 1)
  ret i32 %t0
}

$"?m@?$Y@D@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?m@?$Y@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"?f@@YAHJ@Z"(i32 1)
  ret i32 %t0
}

$"?m@?$Y@H@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$deduced@H@@YA?A_PH@Z"(i32 %a0) comdat {
L0:
  %v66 = alloca i32, align 4
  store i32 %a0, ptr %v66, align 4
  %t0 = call i32 @"?f@@YAHJ@Z"(i32 1)
  ret i32 %t0
}

$"??$deduced@H@@YA?A_PH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$constant@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v70 = alloca i32, align 4
  store i32 %a0, ptr %v70, align 4
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  %t0 = call i32 @"?f@@YAHJ@Z"(i32 1)
  br label %L3
L3:
  %t1 = phi i32 [ 1, %L1 ], [ %t0, %L2 ]
  %t2 = sext i32 %t1 to i64
  %t3 = add i64 4, %t2
  %t4 = trunc i64 %t3 to i32
  ret i32 %t4
}

$"??$constant@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$written@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v74 = alloca i32, align 4
  store i32 %a0, ptr %v74, align 4
  %t0 = call i32 @"?f@@YAHH@Z"(i32 1)
  ret i32 %t0
}

$"??$written@H@@YAHH@Z" = comdat any

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v78 = alloca ptr, align 8
  %v125 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v78, align 8
  store i32 %a0, ptr %v125, align 4
  %t0 = call i32 @"?f@@YAHH@Z"(i32 1)
  %t1 = load i32, ptr %v125, align 4
  %t2 = add nsw i32 %t0, %t1
  %t3 = load ptr, ptr %v78, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"??$lambda@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v78 = alloca i32, align 4
  %v124 = alloca [8 x i8], align 8
  store i32 %a0, ptr %v78, align 4
  store ptr %v78, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v124, ptr align 8 %m0, i64 8, i1 false)
  %t0 = call i32 @"lambda.1"(ptr %v124, i32 1)
  ret i32 %t0
}

$"??$lambda@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$local@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v82 = alloca i32, align 4
  store i32 %a0, ptr %v82, align 4
  %t0 = call i32 @"?m@L@?1???$local@H@@YAHH@Z@QEAAHXZ"(ptr %m0)
  ret i32 %t0
}

$"??$local@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$later@D@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v100 = alloca i32, align 4
  store i32 %a0, ptr %v100, align 4
  ret i32 7
}

$"??$later@D@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?m@L@?1???$local@H@@YAHH@Z@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"?f@@YAHH@Z"(i32 1)
  ret i32 %t0
}

$"?m@L@?1???$local@H@@YAHH@Z@QEAAHXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

