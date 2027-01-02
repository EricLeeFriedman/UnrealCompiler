target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?fo@@YAHH@Z"(i32 %a0) {
L0:
  %v15 = alloca i32, align 4
  store i32 %a0, ptr %v15, align 4
  %t0 = load i32, ptr %v15, align 4
  %t1 = add nsw i32 %t0, 3
  ret i32 %t1
}

define dso_local i32 @"?fo@@YAHN@Z"(double %a0) {
L0:
  %v17 = alloca double, align 8
  store double %a0, ptr %v17, align 8
  ret i32 1
}

define dso_local i32 @"?f1@@YAHH@Z"(i32 %a0) {
L0:
  %v19 = alloca i32, align 4
  store i32 %a0, ptr %v19, align 4
  %t0 = load i32, ptr %v19, align 4
  ret i32 %t0
}

define dso_local i32 @"?take@@YAHAEBUL@@H@Z"(ptr %a0, i32 %a1) {
L0:
  %v51 = alloca ptr, align 8
  %v52 = alloca i32, align 4
  store ptr %a0, ptr %v51, align 8
  store i32 %a1, ptr %v52, align 4
  %t0 = load ptr, ptr %v51, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call i32 %t1(i32 1)
  ret i32 %t2
}

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v55 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0L@@QEAA@P6AHH@Z@Z"(ptr %m0, ptr @"??$ft@H@@YAHH@Z")
  %t1 = call ptr @"??0A@@QEAA@AEBUL@@H@Z"(ptr %v55, ptr %m0, i32 0)
  %t2 = load i32, ptr %v55, align 4
  ret i32 %t2
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v57 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0L@@QEAA@P6AHH@Z@Z"(ptr %m0, ptr @"?fo@@YAHH@Z")
  %t1 = call ptr @"??0A@@QEAA@AEBUL@@H@Z"(ptr %v57, ptr %m0, i32 0)
  %t2 = load i32, ptr %v57, align 4
  ret i32 %t2
}

define dso_local i32 @"?c_3@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v59 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0L@@QEAA@P6AHH@Z@Z"(ptr %m0, ptr @"?f1@@YAHH@Z")
  %t1 = call ptr @"??0A@@QEAA@AEBUL@@H@Z"(ptr %v59, ptr %m0, i32 0)
  %t2 = load i32, ptr %v59, align 4
  ret i32 %t2
}

define dso_local i32 @"?c_4@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v61 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0L@@QEAA@P6AHH@Z@Z"(ptr %m0, ptr @"??$ft@H@@YAHH@Z")
  %t1 = load i64, ptr %m0, align 8
  %t2 = call ptr @"??0B@@QEAA@UL@@H@Z"(ptr %v61, i64 %t1, i32 0)
  %t3 = load i32, ptr %v61, align 4
  ret i32 %t3
}

define dso_local i32 @"?c_5@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v63 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0L@@QEAA@P6AHH@Z@Z"(ptr %m0, ptr @"?fo@@YAHH@Z")
  %t1 = load i64, ptr %m0, align 8
  %t2 = call ptr @"??0B@@QEAA@UL@@H@Z"(ptr %v63, i64 %t1, i32 0)
  %t3 = load i32, ptr %v63, align 4
  ret i32 %t3
}

define dso_local i32 @"?c_6@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v65 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0L@@QEAA@P6AHH@Z@Z"(ptr %m0, ptr @"??$ft@H@@YAHH@Z")
  %t1 = call ptr @"??0D@@QEAA@AEBUL@@@Z"(ptr %v65, ptr %m0)
  %t2 = load i32, ptr %v65, align 4
  ret i32 %t2
}

define dso_local i32 @"?c_7@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v67 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0L@@QEAA@P6AHH@Z@Z"(ptr %m0, ptr @"?fo@@YAHH@Z")
  %t1 = call ptr @"??0D@@QEAA@AEBUL@@@Z"(ptr %v67, ptr %m0)
  %t2 = load i32, ptr %v67, align 4
  ret i32 %t2
}

define dso_local i32 @"?c_8@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v69 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0L@@QEAA@P6AHH@Z@Z"(ptr %m0, ptr @"??$ft@H@@YAHH@Z")
  %t1 = call ptr @"??0E@@QEAA@H$$QEAUL@@@Z"(ptr %v69, i32 0, ptr %m0)
  %t2 = load i32, ptr %v69, align 4
  ret i32 %t2
}

define dso_local i32 @"?c_9@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v71 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0L@@QEAA@P6AHH@Z@Z"(ptr %m0, ptr @"?fo@@YAHH@Z")
  %t1 = call ptr @"??0E@@QEAA@H$$QEAUL@@@Z"(ptr %v71, i32 0, ptr %m0)
  %t2 = load i32, ptr %v71, align 4
  ret i32 %t2
}

define dso_local i32 @"?c_10@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %t0 = call ptr @"??0L@@QEAA@P6AHH@Z@Z"(ptr %m0, ptr @"??$ft@H@@YAHH@Z")
  %t1 = call i32 @"?take@@YAHAEBUL@@H@Z"(ptr %m0, i32 0)
  ret i32 %t1
}

define dso_local i32 @"?c_11@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %t0 = call ptr @"??0L@@QEAA@P6AHH@Z@Z"(ptr %m0, ptr @"?fo@@YAHH@Z")
  %t1 = call i32 @"?take@@YAHAEBUL@@H@Z"(ptr %m0, i32 0)
  ret i32 %t1
}

define dso_local i32 @"?c_12@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v75 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0L@@QEAA@P6AHH@Z@Z"(ptr %m0, ptr @"??$ft@H@@YAHH@Z")
  %t1 = call ptr @"??0A@@QEAA@AEBUL@@H@Z"(ptr %v75, ptr %m0, i32 0)
  %t2 = load i32, ptr %v75, align 4
  ret i32 %t2
}

define dso_local i32 @"?c_13@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v77 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0L@@QEAA@P6AHH@Z@Z"(ptr %m0, ptr @"?fo@@YAHH@Z")
  %t1 = call ptr @"??0A@@QEAA@AEBUL@@H@Z"(ptr %v77, ptr %m0, i32 0)
  %t2 = load i32, ptr %v77, align 4
  ret i32 %t2
}

define dso_local i32 @"?c_14@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 8
  %t0 = call ptr @"??0L@@QEAA@P6AHH@Z@Z"(ptr %m1, ptr @"??$ft@H@@YAHH@Z")
  %t1 = call ptr @"??0A@@QEAA@AEBUL@@H@Z"(ptr %m0, ptr %m1, i32 0)
  %t2 = load i32, ptr %m0, align 4
  ret i32 %t2
}

define dso_local i32 @"?c_15@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  %t1 = call ptr @"??0L@@QEAA@P6AHH@Z@Z"(ptr %m0, ptr @"?fo@@YAHH@Z")
  %t2 = call ptr @"??0A@@QEAA@AEBUL@@H@Z"(ptr %t0, ptr %m0, i32 0)
  %t3 = load i32, ptr %t0, align 4
  ret i32 %t3
}

define dso_local i32 @"?c_16@@YAHXZ"() {
L0:
  %v86 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0M@@QEAA@XZ"(ptr %v86)
  %t1 = load i32, ptr %v86, align 4
  %t2 = getelementptr inbounds i8, ptr %v86, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v88 = alloca i32, align 4
  store i32 0, ptr %v88, align 4
  %t0 = load i32, ptr %v88, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_1@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v88, align 4
  %t4 = load i32, ptr %v88, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_2@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v88, align 4
  %t8 = load i32, ptr %v88, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_3@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v88, align 4
  %t12 = load i32, ptr %v88, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_4@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v88, align 4
  %t16 = load i32, ptr %v88, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_5@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v88, align 4
  %t20 = load i32, ptr %v88, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_6@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v88, align 4
  %t24 = load i32, ptr %v88, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_7@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v88, align 4
  %t28 = load i32, ptr %v88, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?c_8@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v88, align 4
  %t32 = load i32, ptr %v88, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?c_9@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v88, align 4
  %t36 = load i32, ptr %v88, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?c_10@@YAHXZ"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v88, align 4
  %t40 = load i32, ptr %v88, align 4
  %t41 = mul i32 %t40, 31
  %t42 = call i32 @"?c_11@@YAHXZ"()
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v88, align 4
  %t44 = load i32, ptr %v88, align 4
  %t45 = mul i32 %t44, 31
  %t46 = call i32 @"?c_12@@YAHXZ"()
  %t47 = add i32 %t45, %t46
  store i32 %t47, ptr %v88, align 4
  %t48 = load i32, ptr %v88, align 4
  %t49 = mul i32 %t48, 31
  %t50 = call i32 @"?c_13@@YAHXZ"()
  %t51 = add i32 %t49, %t50
  store i32 %t51, ptr %v88, align 4
  %t52 = load i32, ptr %v88, align 4
  %t53 = mul i32 %t52, 31
  %t54 = call i32 @"?c_14@@YAHXZ"()
  %t55 = add i32 %t53, %t54
  store i32 %t55, ptr %v88, align 4
  %t56 = load i32, ptr %v88, align 4
  %t57 = mul i32 %t56, 31
  %t58 = call i32 @"?c_15@@YAHXZ"()
  %t59 = add i32 %t57, %t58
  store i32 %t59, ptr %v88, align 4
  %t60 = load i32, ptr %v88, align 4
  %t61 = mul i32 %t60, 31
  %t62 = call i32 @"?c_16@@YAHXZ"()
  %t63 = add i32 %t61, %t62
  store i32 %t63, ptr %v88, align 4
  %t64 = load i32, ptr %v88, align 4
  %t65 = and i32 %t64, 2147483647
  ret i32 %t65
}

define linkonce_odr dso_local i32 @"??$ft@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = load i32, ptr %v12, align 4
  %t1 = add nsw i32 %t0, 2
  ret i32 %t1
}

$"??$ft@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0L@@QEAA@P6AHH@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v26, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0L@@QEAA@P6AHH@Z@Z" = comdat any

define linkonce_odr dso_local ptr @"??0A@@QEAA@AEBUL@@H@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  %v32 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v31, align 8
  store i32 %a1, ptr %v32, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v31, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call i32 %t3(i32 1)
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0A@@QEAA@AEBUL@@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0B@@QEAA@UL@@H@Z"(ptr %this, i64 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca [8 x i8], align 8
  %v38 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v37, align 8
  store i32 %a1, ptr %v38, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v37, align 8
  %t3 = call i32 %t2(i32 1)
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0B@@QEAA@UL@@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0D@@QEAA@AEBUL@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v43, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v43, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call i32 %t3(i32 1)
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0D@@QEAA@AEBUL@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0E@@QEAA@H$$QEAUL@@@Z"(ptr %this, i32 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v48 = alloca i32, align 4
  %v49 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v48, align 4
  store ptr %a1, ptr %v49, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v49, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call i32 %t3(i32 1)
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0E@@QEAA@H$$QEAUL@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0M@@QEAA@XZ"(ptr %this) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0L@@QEAA@P6AHH@Z@Z"(ptr %m0, ptr @"??$ft@H@@YAHH@Z")
  %t3 = call ptr @"??0A@@QEAA@AEBUL@@H@Z"(ptr %t1, ptr %m0, i32 0)
  %t4 = getelementptr inbounds i8, ptr %t1, i64 4
  %t5 = call ptr @"??0L@@QEAA@P6AHH@Z@Z"(ptr %m1, ptr @"?fo@@YAHH@Z")
  %t6 = load i64, ptr %m1, align 8
  %t7 = call ptr @"??0B@@QEAA@UL@@H@Z"(ptr %t4, i64 %t6, i32 0)
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0M@@QEAA@XZ" = comdat any

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

