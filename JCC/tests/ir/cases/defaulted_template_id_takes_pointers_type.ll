target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?use@@YAHUC@@@Z"(i64 %a0) {
L0:
  %v26 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %v26, align 8
  %t1 = sext i32 2 to i64
  %t2 = call i32 %t0(i64 %t1)
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v29 = alloca [8 x i8], align 8
  %v30 = alloca [8 x i8], align 8
  %v31 = alloca [8 x i8], align 8
  %v32 = alloca [8 x i8], align 8
  %v33 = alloca [8 x i8], align 8
  %v35 = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  %v40 = alloca [8 x i8], align 8
  %v42 = alloca ptr, align 8
  %t0 = call ptr @"??0C@@QEAA@P6AH_J@Z@Z"(ptr %v29, ptr @"??$g@_J@@YAH_J@Z")
  %t1 = call ptr @"??0C@@QEAA@P6AH_J@Z@Z"(ptr %v30, ptr @"??$g@_J@@YAH_J@Z")
  %t2 = call ptr @"??0C@@QEAA@P6AH_J@Z@Z"(ptr %v31, ptr @"??$g@_J@@YAH_J@Z")
  %t3 = call ptr @"??0C@@QEAA@P6AH_J@Z@Z"(ptr %v32, ptr @"??$g@_J@@YAH_J@Z")
  %t4 = call ptr @"??0C@@QEAA@P6AH_J@Z@Z"(ptr %v33, ptr @"??$g@_J@@YAH_J@Z")
  store ptr @"??$g@D@@YAHD@Z", ptr %v35, align 8
  store ptr @"??$g@D@@YAHD@Z", ptr %v37, align 8
  store ptr @"??$g@D@@YAHD@Z", ptr %v39, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v40, i8 0, i64 8, i1 false)
  store ptr @"??$g@D@@YAHD@Z", ptr %v40, align 8
  store ptr @"??$g@H@@YAHH@Z", ptr %v42, align 8
  %t5 = load ptr, ptr %v29, align 8
  %t6 = sext i32 1 to i64
  %t7 = call i32 %t5(i64 %t6)
  %t8 = load ptr, ptr %v30, align 8
  %t9 = sext i32 2 to i64
  %t10 = call i32 %t8(i64 %t9)
  %t11 = add nsw i32 %t7, %t10
  %t12 = load ptr, ptr %v31, align 8
  %t13 = sext i32 3 to i64
  %t14 = call i32 %t12(i64 %t13)
  %t15 = add nsw i32 %t11, %t14
  %t16 = load ptr, ptr %v32, align 8
  %t17 = sext i32 4 to i64
  %t18 = call i32 %t16(i64 %t17)
  %t19 = add nsw i32 %t15, %t18
  %t20 = load ptr, ptr %v33, align 8
  %t21 = sext i32 5 to i64
  %t22 = call i32 %t20(i64 %t21)
  %t23 = add nsw i32 %t19, %t22
  %t24 = call ptr @"??0C@@QEAA@P6AH_J@Z@Z"(ptr %m0, ptr @"??$g@_J@@YAH_J@Z")
  %t25 = load i64, ptr %m0, align 8
  %t26 = call i32 @"?use@@YAHUC@@@Z"(i64 %t25)
  %t27 = add nsw i32 %t23, %t26
  %t28 = load ptr, ptr %v35, align 8
  %t29 = trunc i32 1 to i8
  %t30 = call i32 %t28(i8 %t29)
  %t31 = mul nsw i32 %t30, 100
  %t32 = add nsw i32 %t27, %t31
  %t33 = load ptr, ptr %v37, align 8
  %t34 = trunc i32 2 to i8
  %t35 = call i32 %t33(i8 %t34)
  %t36 = mul nsw i32 %t35, 100
  %t37 = add nsw i32 %t32, %t36
  %t38 = load ptr, ptr %v39, align 8
  %t39 = trunc i32 3 to i8
  %t40 = call i32 %t38(i8 %t39)
  %t41 = mul nsw i32 %t40, 100
  %t42 = add nsw i32 %t37, %t41
  %t43 = load ptr, ptr %v40, align 8
  %t44 = trunc i32 4 to i8
  %t45 = call i32 %t43(i8 %t44)
  %t46 = mul nsw i32 %t45, 100
  %t47 = add nsw i32 %t42, %t46
  %t48 = load ptr, ptr %v42, align 8
  %t49 = call i32 %t48(i32 5)
  %t50 = mul nsw i32 %t49, 1000
  %t51 = add nsw i32 %t47, %t50
  ret i32 %t51
}

define linkonce_odr dso_local i32 @"??$g@_J@@YAH_J@Z"(i64 %a0) comdat {
L0:
  %v12 = alloca i64, align 8
  store i64 %a0, ptr %v12, align 8
  %t0 = trunc i64 8 to i32
  %t1 = load i64, ptr %v12, align 8
  %t2 = trunc i64 %t1 to i32
  %t3 = mul nsw i32 10, %t2
  %t4 = add nsw i32 %t0, %t3
  ret i32 %t4
}

$"??$g@_J@@YAH_J@Z" = comdat any

define linkonce_odr dso_local ptr @"??0C@@QEAA@P6AH_J@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v20, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0C@@QEAA@P6AH_J@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@D@@YAHD@Z"(i8 %a0) comdat {
L0:
  %v12 = alloca i8, align 1
  store i8 %a0, ptr %v12, align 1
  %t0 = trunc i64 1 to i32
  %t1 = load i8, ptr %v12, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = mul nsw i32 10, %t2
  %t4 = add nsw i32 %t0, %t3
  ret i32 %t4
}

$"??$g@D@@YAHD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = trunc i64 4 to i32
  %t1 = load i32, ptr %v12, align 4
  %t2 = mul nsw i32 10, %t1
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

$"??$g@H@@YAHH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

