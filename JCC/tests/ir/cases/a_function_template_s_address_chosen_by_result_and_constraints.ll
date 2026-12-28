target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?plain@@YAHH@Z"(i32 %a0) {
L0:
  %v60 = alloca i32, align 4
  store i32 %a0, ptr %v60, align 4
  ret i32 12
}

define dso_local i32 @"?plain@@YAHPEAUS@@@Z"(ptr %a0) {
L0:
  %v62 = alloca ptr, align 8
  store ptr %a0, ptr %v62, align 8
  ret i32 13
}

define dso_local i32 @"?one@@YAHP6AHH@Z@Z"(ptr %a0) {
L0:
  %v65 = alloca ptr, align 8
  store ptr %a0, ptr %v65, align 8
  %t0 = load ptr, ptr %v65, align 8
  %t1 = call i32 %t0(i32 1)
  %t2 = add nsw i32 %t1, 100
  ret i32 %t2
}

define dso_local i32 @"?one@@YAHP6AHPEAUS@@@Z@Z"(ptr %a0) {
L0:
  %v68 = alloca ptr, align 8
  store ptr %a0, ptr %v68, align 8
  %t0 = load ptr, ptr %v68, align 8
  %t1 = call i32 %t0(ptr null)
  %t2 = add nsw i32 %t1, 200
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v89 = alloca ptr, align 8
  %v91 = alloca ptr, align 8
  %v93 = alloca ptr, align 8
  %v95 = alloca ptr, align 8
  %v96 = alloca i32, align 4
  %v99 = alloca ptr, align 8
  %v101 = alloca ptr, align 8
  %v103 = alloca ptr, align 8
  %v105 = alloca ptr, align 8
  %v107 = alloca ptr, align 8
  %v108 = alloca [1 x i8], align 1
  %v109 = alloca [1 x i8], align 1
  %v111 = alloca ptr, align 8
  %v113 = alloca ptr, align 8
  %v116 = alloca ptr, align 8
  %v117 = alloca [4 x i8], align 4
  %v118 = alloca ptr, align 8
  store ptr @"??$r@H@@YAHH@Z", ptr %v89, align 8
  store ptr @"??$r@H@@YAJH@Z", ptr %v91, align 8
  store ptr @"??$r@PEAUS@@@@YAJPEAUS@@@Z", ptr %v93, align 8
  store ptr @"??$r@D@@YADPEAH@Z", ptr %v95, align 8
  %t0 = load ptr, ptr %v89, align 8
  %t1 = call i32 %t0(i32 1)
  %t2 = load ptr, ptr %v91, align 8
  %t3 = call i32 %t2(i32 1)
  %t4 = mul nsw i32 %t3, 5
  %t5 = add nsw i32 %t1, %t4
  %t6 = load ptr, ptr %v93, align 8
  %t7 = call i32 %t6(ptr null)
  %t8 = mul nsw i32 %t7, 25
  %t9 = add nsw i32 %t5, %t8
  %t10 = load ptr, ptr %v95, align 8
  %t11 = call i8 %t10(ptr null)
  %t12 = sext i8 %t11 to i32
  %t13 = mul nsw i32 %t12, 125
  %t14 = add nsw i32 %t9, %t13
  store i32 %t14, ptr %v96, align 4
  store ptr @"??$k@D@C@@SAHDD@Z", ptr %v99, align 8
  store ptr @"?k@C@@QEAAHD@Z", ptr %v101, align 8
  store ptr @"??$k@H@C@@QEAAHH@Z", ptr %v103, align 8
  store ptr @"??$k@H@C@@QEBAHH@Z", ptr %v105, align 8
  store ptr @"?k@C@@SAHF@Z", ptr %v107, align 8
  %t15 = load i32, ptr %v96, align 4
  %t16 = mul nsw i32 %t15, 3
  %t17 = load ptr, ptr %v99, align 8
  %t18 = call i32 %t17(i8 97, i8 98)
  %t19 = add nsw i32 %t16, %t18
  %t20 = load ptr, ptr %v101, align 8
  %t21 = call i32 %t20(ptr %v108, i8 97)
  %t22 = mul nsw i32 %t21, 5
  %t23 = add nsw i32 %t19, %t22
  %t24 = load ptr, ptr %v103, align 8
  %t25 = call i32 %t24(ptr %v108, i32 1)
  %t26 = mul nsw i32 %t25, 25
  %t27 = add nsw i32 %t23, %t26
  %t28 = load ptr, ptr %v105, align 8
  %t29 = call i32 %t28(ptr %v108, i32 1)
  %t30 = mul nsw i32 %t29, 125
  %t31 = add nsw i32 %t27, %t30
  %t32 = load ptr, ptr %v107, align 8
  %t33 = trunc i32 1 to i16
  %t34 = call i32 %t32(i16 %t33)
  %t35 = mul nsw i32 %t34, 7
  %t36 = add nsw i32 %t31, %t35
  store i32 %t36, ptr %v96, align 4
  store ptr @"??$k@H@D@@QEAAHH@Z", ptr %v111, align 8
  store ptr @"?k@D@@QEAAHJ@Z", ptr %v113, align 8
  store ptr @"??$k@H@C@@SAHHH@Z", ptr %v116, align 8
  %t37 = load i32, ptr %v96, align 4
  %t38 = mul nsw i32 %t37, 3
  %t39 = load ptr, ptr %v111, align 8
  %t40 = call i32 %t39(ptr %v109, i32 1)
  %t41 = add nsw i32 %t38, %t40
  %t42 = load ptr, ptr %v113, align 8
  %t43 = call i32 %t42(ptr %v109, i32 1)
  %t44 = mul nsw i32 %t43, 5
  %t45 = add nsw i32 %t41, %t44
  %t46 = load ptr, ptr %v116, align 8
  %t47 = call i32 %t46(i32 1, i32 2)
  %t48 = mul nsw i32 %t47, 25
  %t49 = add nsw i32 %t45, %t48
  store i32 %t49, ptr %v96, align 4
  %t50 = call ptr @"??0Fq@@QEAA@P6AHH@Z@Z"(ptr %v117, ptr @"??$h@H@@YAHH@Z")
  %t51 = call ptr @"??0Fq@@QEAA@P6AHH@Z@Z"(ptr %m0, ptr @"?plain@@YAHH@Z")
  store ptr %m0, ptr %v118, align 8
  %t52 = load i32, ptr %v96, align 4
  %t53 = mul nsw i32 %t52, 3
  %t54 = call i32 @"?one@@YAHP6AHH@Z@Z"(ptr @"?plain@@YAHH@Z")
  %t55 = add nsw i32 %t53, %t54
  %t56 = call i32 @"?one@@YAHP6AHH@Z@Z"(ptr @"??$h@H@@YAHH@Z")
  %t57 = mul nsw i32 %t56, 5
  %t58 = add nsw i32 %t55, %t57
  %t59 = load i32, ptr %v117, align 4
  %t60 = mul nsw i32 %t59, 25
  %t61 = add nsw i32 %t58, %t60
  %t62 = load ptr, ptr %v118, align 8
  %t63 = load i32, ptr %t62, align 4
  %t64 = mul nsw i32 %t63, 7
  %t65 = add nsw i32 %t61, %t64
  ret i32 %t65
}

define linkonce_odr dso_local i32 @"??$r@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v17 = alloca i32, align 4
  store i32 %a0, ptr %v17, align 4
  ret i32 1
}

$"??$r@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$r@H@@YAJH@Z"(i32 %a0) comdat {
L0:
  %v25 = alloca i32, align 4
  store i32 %a0, ptr %v25, align 4
  ret i32 3
}

$"??$r@H@@YAJH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$r@PEAUS@@@@YAJPEAUS@@@Z"(ptr %a0) comdat {
L0:
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v21, align 8
  ret i32 2
}

$"??$r@PEAUS@@@@YAJPEAUS@@@Z" = comdat any

define linkonce_odr dso_local i8 @"??$r@D@@YADPEAH@Z"(ptr %a0) comdat {
L0:
  %v29 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = trunc i32 4 to i8
  ret i8 %t0
}

$"??$r@D@@YADPEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$k@D@C@@SAHDD@Z"(i8 %a0, i8 %a1) comdat {
L0:
  %v35 = alloca i8, align 1
  %v36 = alloca i8, align 1
  store i8 %a0, ptr %v35, align 1
  store i8 %a1, ptr %v36, align 1
  ret i32 5
}

$"??$k@D@C@@SAHDD@Z" = comdat any

define linkonce_odr dso_local i32 @"?k@C@@QEAAHD@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v47 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v47, align 1
  ret i32 8
}

$"?k@C@@QEAAHD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$k@H@C@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v40, align 4
  ret i32 6
}

$"??$k@H@C@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$k@H@C@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v44 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v44, align 4
  ret i32 7
}

$"??$k@H@C@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?k@C@@SAHF@Z"(i16 %a0) comdat {
L0:
  %v49 = alloca i16, align 2
  store i16 %a0, ptr %v49, align 2
  ret i32 9
}

$"?k@C@@SAHF@Z" = comdat any

define linkonce_odr dso_local i32 @"??$k@H@D@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v55 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v55, align 4
  ret i32 10
}

$"??$k@H@D@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?k@D@@QEAAHJ@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v58 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v58, align 4
  ret i32 11
}

$"?k@D@@QEAAHJ@Z" = comdat any

define linkonce_odr dso_local i32 @"??$k@H@C@@SAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v35 = alloca i32, align 4
  %v36 = alloca i32, align 4
  store i32 %a0, ptr %v35, align 4
  store i32 %a1, ptr %v36, align 4
  ret i32 5
}

$"??$k@H@C@@SAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$h@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v75 = alloca i32, align 4
  store i32 %a0, ptr %v75, align 4
  ret i32 15
}

$"??$h@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Fq@@QEAA@P6AHH@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v82 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v82, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v82, align 8
  %t3 = call i32 %t2(i32 1)
  %t4 = add nsw i32 %t3, 300
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Fq@@QEAA@P6AHH@Z@Z" = comdat any

