target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?mem@@3PADA" = dso_local global [64 x i8] zeroinitializer, align 16

@"?last@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?fo@@YAHH@Z"(i32 %a0) {
L0:
  %v14 = alloca i32, align 4
  store i32 %a0, ptr %v14, align 4
  %t0 = load i32, ptr %v14, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?fo@@YAHN@Z"(double %a0) {
L0:
  %v16 = alloca double, align 8
  store double %a0, ptr %v16, align 8
  ret i32 50
}

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  %v83 = alloca ptr, align 8
  %t0 = call ptr @"??2A@@SAPEAX_KP6AHH@Z@Z"(i64 4, ptr @"?fo@@YAHH@Z")
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 4, i1 false)
  store i32 3, ptr %t0, align 4
  store ptr %t0, ptr %v83, align 8
  %t1 = load i32, ptr @"?last@@3HA", align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %v83, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %v85 = alloca ptr, align 8
  %t0 = call ptr @"??2A@@SAPEAX_KP6AHH@Z@Z"(i64 4, ptr @"?fo@@YAHH@Z")
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 4, i1 false)
  store i32 3, ptr %t0, align 4
  store ptr %t0, ptr %v85, align 8
  %t1 = load i32, ptr @"?last@@3HA", align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %v85, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define dso_local i32 @"?c_3@@YAHXZ"() {
L0:
  %v87 = alloca ptr, align 8
  %t0 = call ptr @"??2A@@SAPEAX_KP6AHH@Z@Z"(i64 4, ptr @"??$ft@H@@YAHH@Z")
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 4, i1 false)
  store i32 4, ptr %t0, align 4
  store ptr %t0, ptr %v87, align 8
  %t1 = load i32, ptr @"?last@@3HA", align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %v87, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define dso_local i32 @"?c_4@@YAHXZ"() {
L0:
  %v89 = alloca ptr, align 8
  %t0 = call ptr @"??2A@@SAPEAX_KP6AHH@Z@Z"(i64 4, ptr @"??$ft@H@@YAHH@Z")
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 4, i1 false)
  store i32 4, ptr %t0, align 4
  store ptr %t0, ptr %v89, align 8
  %t1 = load i32, ptr @"?last@@3HA", align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %v89, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define dso_local i32 @"?c_5@@YAHXZ"() {
L0:
  %v91 = alloca ptr, align 8
  %t0 = call ptr @"??2B@@SAPEAX_KP6AHN@ZH@Z"(i64 4, ptr @"?fo@@YAHN@Z", i32 3)
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 4, i1 false)
  store i32 4, ptr %t0, align 4
  store ptr %t0, ptr %v91, align 8
  %t1 = load i32, ptr @"?last@@3HA", align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %v91, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define dso_local i32 @"?c_6@@YAHXZ"() {
L0:
  %v93 = alloca ptr, align 8
  %t0 = call ptr @"??2C@@SAPEAX_KP8M@@EAAHH@Z@Z"(i64 4, ptr @"?m@M@@QEAAHH@Z")
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 4, i1 false)
  store i32 4, ptr %t0, align 4
  store ptr %t0, ptr %v93, align 8
  %t1 = load i32, ptr @"?last@@3HA", align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %v93, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define dso_local i32 @"?c_7@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$tn@H@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?c_8@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0D@@QEAA@P6AHH@Z@Z"(ptr %m0, ptr @"?fo@@YAHH@Z")
  %t1 = load i32, ptr %m0, align 4
  %t2 = call ptr @"??0D@@QEAA@P6AHH@Z@Z"(ptr %m1, ptr @"?fo@@YAHH@Z")
  %t3 = load i32, ptr %m1, align 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = call ptr @"??0D@@QEAA@P6AHH@Z@Z"(ptr %m2, ptr @"?fo@@YAHH@Z")
  %t6 = load i32, ptr %m2, align 4
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define dso_local i32 @"?c_9@@YAHXZ"() {
L0:
  %v97 = alloca ptr, align 8
  %t0 = call ptr @"??2A@@SAPEAX_KP6AHH@Z@Z"(i64 4, ptr @"?fo@@YAHH@Z")
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 4, i1 false)
  store i32 3, ptr %t0, align 4
  store ptr %t0, ptr %v97, align 8
  %t1 = load i32, ptr @"?last@@3HA", align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %v97, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define dso_local i32 @"?c_10@@YAHXZ"() {
L0:
  %v99 = alloca ptr, align 8
  %t0 = call ptr @"??2A@@SAPEAX_KP6AHH@Z@Z"(i64 4, ptr @"?fo@@YAHH@Z")
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 4, i1 false)
  store ptr %t0, ptr %v99, align 8
  %t1 = load i32, ptr @"?last@@3HA", align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %v99, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v101 = alloca i32, align 4
  store i32 0, ptr %v101, align 4
  %t0 = load i32, ptr %v101, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_1@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v101, align 4
  %t4 = load i32, ptr %v101, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_2@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v101, align 4
  %t8 = load i32, ptr %v101, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_3@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v101, align 4
  %t12 = load i32, ptr %v101, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_4@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v101, align 4
  %t16 = load i32, ptr %v101, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_5@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v101, align 4
  %t20 = load i32, ptr %v101, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_6@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v101, align 4
  %t24 = load i32, ptr %v101, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_7@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v101, align 4
  %t28 = load i32, ptr %v101, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?c_8@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v101, align 4
  %t32 = load i32, ptr %v101, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?c_9@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v101, align 4
  %t36 = load i32, ptr %v101, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?c_10@@YAHXZ"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v101, align 4
  %t40 = load i32, ptr %v101, align 4
  %t41 = and i32 %t40, 2147483647
  ret i32 %t41
}

define linkonce_odr dso_local ptr @"??2A@@SAPEAX_KP6AHH@Z@Z"(i64 %a0, ptr %a1) comdat {
L0:
  %v31 = alloca i64, align 8
  %v33 = alloca ptr, align 8
  store i64 %a0, ptr %v31, align 8
  store ptr %a1, ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  %t1 = call i32 %t0(i32 5)
  store i32 %t1, ptr @"?last@@3HA", align 4
  ret ptr @"?mem@@3PADA"
}

$"??2A@@SAPEAX_KP6AHH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ft@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v19 = alloca i32, align 4
  store i32 %a0, ptr %v19, align 4
  %t0 = load i32, ptr %v19, align 4
  %t1 = add nsw i32 %t0, 7
  ret i32 %t1
}

$"??$ft@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??2B@@SAPEAX_KP6AHN@ZH@Z"(i64 %a0, ptr %a1, i32 %a2) comdat {
L0:
  %v44 = alloca i64, align 8
  %v46 = alloca ptr, align 8
  %v47 = alloca i32, align 4
  store i64 %a0, ptr %v44, align 8
  store ptr %a1, ptr %v46, align 8
  store i32 %a2, ptr %v47, align 4
  %t0 = load ptr, ptr %v46, align 8
  %t1 = call i32 %t0(double 0x3FF0000000000000)
  %t2 = load i32, ptr %v47, align 4
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr @"?last@@3HA", align 4
  ret ptr @"?mem@@3PADA"
}

$"??2B@@SAPEAX_KP6AHN@ZH@Z" = comdat any

define linkonce_odr dso_local i32 @"?m@M@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v24, align 4
  %t0 = load i32, ptr %v24, align 4
  %t1 = add nsw i32 %t0, 3
  ret i32 %t1
}

$"?m@M@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??2C@@SAPEAX_KP8M@@EAAHH@Z@Z"(i64 %a0, ptr %a1) comdat {
L0:
  %v59 = alloca i64, align 8
  %v61 = alloca ptr, align 8
  %v69 = alloca [1 x i8], align 1
  store i64 %a0, ptr %v59, align 8
  store ptr %a1, ptr %v61, align 8
  %t0 = load ptr, ptr %v61, align 8
  %t1 = call i32 %t0(ptr %v69, i32 8)
  store i32 %t1, ptr @"?last@@3HA", align 4
  ret ptr @"?mem@@3PADA"
}

$"??2C@@SAPEAX_KP8M@@EAAHH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$tn@H@@YAHXZ"() comdat {
L0:
  %v79 = alloca ptr, align 8
  %v80 = alloca i32, align 4
  %v81 = alloca ptr, align 8
  %t0 = call ptr @"??2A@@SAPEAX_KP6AHH@Z@Z"(i64 4, ptr @"?fo@@YAHH@Z")
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 4, i1 false)
  store i32 3, ptr %t0, align 4
  store ptr %t0, ptr %v79, align 8
  %t1 = load i32, ptr @"?last@@3HA", align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %v79, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  store i32 %t5, ptr %v80, align 4
  %t6 = call ptr @"??2B@@SAPEAX_KP6AHN@ZH@Z"(i64 4, ptr @"?fo@@YAHN@Z", i32 4)
  call void @llvm.memset.p0.i64(ptr align 4 %t6, i8 0, i64 4, i1 false)
  store i32 1, ptr %t6, align 4
  store ptr %t6, ptr %v81, align 8
  %t7 = load i32, ptr %v80, align 4
  %t8 = load i32, ptr @"?last@@3HA", align 4
  %t9 = add nsw i32 %t7, %t8
  %t10 = load ptr, ptr %v81, align 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

$"??$tn@H@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0D@@QEAA@P6AHH@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v74 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v74, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v74, align 8
  %t3 = call i32 %t2(i32 2)
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0D@@QEAA@P6AHH@Z@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

