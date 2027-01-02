target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?number@@YAHH@Z"(i32 %a0) {
L0:
  %v51 = alloca i32, align 4
  store i32 %a0, ptr %v51, align 4
  %t0 = load i32, ptr %v51, align 4
  ret i32 %t0
}

define dso_local i32 @"?number@@YAHPEBD@Z"(ptr %a0) {
L0:
  %v53 = alloca ptr, align 8
  store ptr %a0, ptr %v53, align 8
  %t0 = sub nsw i32 0, 1
  ret i32 %t0
}

define dso_local i32 @"?ref@@YAHAEBH@Z"(ptr %a0) {
L0:
  %v55 = alloca ptr, align 8
  store ptr %a0, ptr %v55, align 8
  %t0 = load ptr, ptr %v55, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?ref@@YAHAEBQEBD@Z"(ptr %a0) {
L0:
  %v57 = alloca ptr, align 8
  store ptr %a0, ptr %v57, align 8
  %t0 = sub nsw i32 0, 1
  ret i32 %t0
}

define dso_local i32 @"?arr@@YAHAEAY00$$CBH@Z"(ptr %a0) {
L0:
  %v59 = alloca ptr, align 8
  store ptr %a0, ptr %v59, align 8
  %t0 = load ptr, ptr %v59, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

define dso_local i32 @"?arr@@YAHPEBD@Z"(ptr %a0) {
L0:
  %v61 = alloca ptr, align 8
  store ptr %a0, ptr %v61, align 8
  %t0 = sub nsw i32 0, 1
  ret i32 %t0
}

define dso_local i32 @"?c_0@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v64 = alloca [1 x i8], align 1
  %t0 = call ptr @"??$?0UOnly@@@List@@QEAA@AEBUOnly@@@Z"(ptr %m0, ptr %v64)
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  %v66 = alloca [1 x i8], align 1
  %t0 = call i32 @"??BNum@@QEBAHXZ"(ptr %v66)
  %t1 = call i32 @"?number@@YAHH@Z"(i32 %t0)
  ret i32 %t1
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v68 = alloca [1 x i8], align 1
  %t0 = call i32 @"??BNum@@QEBAHXZ"(ptr %v68)
  store i32 %t0, ptr %m0, align 4
  %t1 = call i32 @"?ref@@YAHAEBH@Z"(ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?c_3@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v70 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = call i32 @"??BNum@@QEBAHXZ"(ptr %v70)
  store i32 %t0, ptr %m0, align 4
  %t1 = call i32 @"?arr@@YAHAEAY00$$CBH@Z"(ptr %m0)
  ret i32 %t1
}

define dso_local i32 @"?c_4@@YAHXZ"() {
L0:
  %v72 = alloca [1 x i8], align 1
  %v73 = alloca [4 x i8], align 4
  %t0 = call i32 @"??BNum@@QEBAHXZ"(ptr %v72)
  %t1 = call ptr @"??0One@@QEAA@H@Z"(ptr %v73, i32 %t0)
  %t2 = load i32, ptr %v73, align 4
  ret i32 %t2
}

define dso_local i32 @"?c_5@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v75 = alloca [1 x i8], align 1
  %t0 = call i32 @"??BRv@@QEGBAHXZ"(ptr %v75)
  %t1 = call i32 @"?number@@YAHH@Z"(i32 %t0)
  %t2 = mul nsw i32 %t1, 10
  %t3 = call i32 @"??BRv@@QEHAAHXZ"(ptr %m0)
  %t4 = call i32 @"?number@@YAHH@Z"(i32 %t3)
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define dso_local i32 @"?c_6@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [4 x i8], align 4
  %v77 = alloca [1 x i8], align 1
  %t0 = call i32 @"??BRv@@QEGBAHXZ"(ptr %v77)
  store i32 %t0, ptr %m0, align 4
  %t1 = call i32 @"?ref@@YAHAEBH@Z"(ptr %m0)
  %t2 = mul nsw i32 %t1, 10
  %t3 = call i32 @"??BRv@@QEHAAHXZ"(ptr %m1)
  store i32 %t3, ptr %m2, align 4
  %t4 = call i32 @"?ref@@YAHAEBH@Z"(ptr %m2)
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define dso_local i32 @"?c_7@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [1 x i8], align 1
  %v79 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = call i32 @"??BRv@@QEGBAHXZ"(ptr %v79)
  store i32 %t0, ptr %m0, align 4
  %t1 = call i32 @"?arr@@YAHAEAY00$$CBH@Z"(ptr %m0)
  %t2 = mul nsw i32 %t1, 10
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  %t3 = call i32 @"??BRv@@QEHAAHXZ"(ptr %m2)
  store i32 %t3, ptr %m1, align 4
  %t4 = call i32 @"?arr@@YAHAEAY00$$CBH@Z"(ptr %m1)
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define dso_local i32 @"?c_8@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v81 = alloca [1 x i8], align 1
  %t0 = call ptr @"??$?0UOnly@@@List@@QEAA@AEBUOnly@@@Z"(ptr %m0, ptr %v81)
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

define dso_local i32 @"?c_9@@YAHXZ"() {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 false to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

define dso_local i32 @"?c_10@@YAHXZ"() {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v110 = alloca i32, align 4
  store i32 0, ptr %v110, align 4
  %t0 = load i32, ptr %v110, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v110, align 4
  %t4 = load i32, ptr %v110, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_1@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v110, align 4
  %t8 = load i32, ptr %v110, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_2@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v110, align 4
  %t12 = load i32, ptr %v110, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_3@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v110, align 4
  %t16 = load i32, ptr %v110, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_4@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v110, align 4
  %t20 = load i32, ptr %v110, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_5@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v110, align 4
  %t24 = load i32, ptr %v110, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_6@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v110, align 4
  %t28 = load i32, ptr %v110, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?c_7@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v110, align 4
  %t32 = load i32, ptr %v110, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?c_8@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v110, align 4
  %t36 = load i32, ptr %v110, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?c_9@@YAHXZ"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v110, align 4
  %t40 = load i32, ptr %v110, align 4
  %t41 = mul i32 %t40, 31
  %t42 = call i32 @"?c_10@@YAHXZ"()
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v110, align 4
  %t44 = load i32, ptr %v110, align 4
  %t45 = and i32 %t44, 2147483647
  ret i32 %t45
}

define linkonce_odr dso_local ptr @"??$?0UOnly@@@List@@QEAA@AEBUOnly@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v41, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 50, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0UOnly@@@List@@QEAA@AEBUOnly@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??BNum@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 3
}

$"??BNum@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0One@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v47 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v47, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v47, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0One@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??BRv@@QEGBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 8
}

$"??BRv@@QEGBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??BRv@@QEHAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 7
}

$"??BRv@@QEHAAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

