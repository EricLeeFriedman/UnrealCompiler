target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %v85 = alloca [4 x i8], align 4
  %v86 = alloca [4 x i8], align 4
  %v87 = alloca i32, align 4
  %v88 = alloca [4 x i8], align 4
  %v89 = alloca [4 x i8], align 4
  %v90 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0Derived@@QEAA@H@Z"(ptr %v85, i32 5)
  %t1 = call ptr @"??0Moved@@IEAA@$$QEAU0@@Z"(ptr %v86, ptr %v85)
  %t2 = load i32, ptr %v85, align 4
  %t3 = load i32, ptr %v86, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t2, %t4
  store i32 %t5, ptr %v87, align 4
  %t6 = call ptr @"??0Moved@@IEAA@$$QEAU0@@Z"(ptr %m0, ptr %v86)
  %t7 = call i32 @"?taken@@YAHUDerived@@@Z"(ptr %m0)
  %t8 = mul nsw i32 %t7, 100
  %t9 = load i32, ptr %v87, align 4
  %t10 = add nsw i32 %t9, %t8
  store i32 %t10, ptr %v87, align 4
  %t11 = call ptr @"??4Moved@@IEAAAEAU0@$$QEAU0@@Z"(ptr %v85, ptr %v86)
  %t12 = load i32, ptr %v86, align 4
  %t13 = mul nsw i32 %t12, 1000
  %t14 = load i32, ptr %v85, align 4
  %t15 = add nsw i32 %t13, %t14
  %t16 = load i32, ptr %v87, align 4
  %t17 = add nsw i32 %t16, %t15
  store i32 %t17, ptr %v87, align 4
  %t18 = call ptr @"??0?$Only@$00@@QEAA@H@Z"(ptr %v88, i32 3)
  %t19 = call ptr @"??0Counted@@QEAA@H@Z"(ptr %v89, i32 4)
  %t20 = call ptr @"??0Changing@@QEAA@H@Z"(ptr %v90, i32 6)
  %t21 = load i32, ptr %v88, align 4
  store i32 %t21, ptr %m1, align 4
  %t22 = load i32, ptr %m1, align 4
  %t23 = call i32 @"?first@@YAHU?$Only@$00@@@Z"(i32 %t22)
  %t24 = call ptr @"??0Counted@@QEAA@AEBU0@H@Z"(ptr %m2, ptr %v89, i32 7)
  %t25 = call i32 @"?second@@YAHUCounted@@@Z"(ptr %m2)
  %t26 = add nsw i32 %t23, %t25
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m3, ptr align 4 %v90, i64 4, i1 false)
  %t27 = load i32, ptr %m3, align 4
  %t28 = call i32 @"?third@@YAHUChanging@@@Z"(i32 %t27)
  %t29 = add nsw i32 %t26, %t28
  %t30 = load i32, ptr %v87, align 4
  %t31 = add nsw i32 %t30, %t29
  store i32 %t31, ptr %v87, align 4
  %t32 = zext i1 true to i32
  %t33 = mul nsw i32 %t32, 10000
  %t34 = zext i1 false to i32
  %t35 = mul nsw i32 %t34, 20000
  %t36 = add nsw i32 %t33, %t35
  %t37 = load i32, ptr %v87, align 4
  %t38 = add nsw i32 %t37, %t36
  store i32 %t38, ptr %v87, align 4
  %t39 = zext i1 true to i32
  %t40 = mul nsw i32 %t39, 40000
  %t41 = zext i1 false to i32
  %t42 = mul nsw i32 %t41, 80000
  %t43 = add nsw i32 %t40, %t42
  %t44 = load i32, ptr %v87, align 4
  %t45 = add nsw i32 %t44, %t43
  store i32 %t45, ptr %v87, align 4
  %t46 = zext i1 true to i32
  %t47 = mul nsw i32 %t46, 100000
  %t48 = zext i1 false to i32
  %t49 = mul nsw i32 %t48, 200000
  %t50 = add nsw i32 %t47, %t49
  %t51 = load i32, ptr %v87, align 4
  %t52 = add nsw i32 %t51, %t50
  store i32 %t52, ptr %v87, align 4
  %t53 = zext i1 false to i32
  %t54 = mul nsw i32 %t53, 400000
  %t55 = zext i1 true to i32
  %t56 = mul nsw i32 %t55, 1000000
  %t57 = add nsw i32 %t54, %t56
  %t58 = load i32, ptr %v87, align 4
  %t59 = add nsw i32 %t58, %t57
  store i32 %t59, ptr %v87, align 4
  %t60 = zext i1 false to i32
  %t61 = mul nsw i32 %t60, 2000000
  %t62 = zext i1 true to i32
  %t63 = mul nsw i32 %t62, 4000000
  %t64 = add nsw i32 %t61, %t63
  %t65 = load i32, ptr %v87, align 4
  %t66 = add nsw i32 %t65, %t64
  store i32 %t66, ptr %v87, align 4
  %t67 = load i32, ptr %v87, align 4
  ret i32 %t67
}

define linkonce_odr dso_local ptr @"??0Derived@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v26, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v26, align 4
  %t2 = call ptr @"??0Moved@@QEAA@H@Z"(ptr %t0, i32 %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Derived@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Moved@@IEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v16, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = sub nsw i32 0, 1
  %t5 = load ptr, ptr %v16, align 8
  store i32 %t4, ptr %t5, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Moved@@IEAA@$$QEAU0@@Z" = comdat any

define internal i32 @"?taken@@YAHUDerived@@@Z"(ptr %a0) {
L0:
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %v28, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define linkonce_odr dso_local ptr @"??4Moved@@IEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %v18, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 %t1, ptr %t2, align 4
  %t3 = sub nsw i32 0, 2
  %t4 = load ptr, ptr %v18, align 8
  store i32 %t3, ptr %t4, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??4Moved@@IEAAAEAU0@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Only@$00@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v43 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v43, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v43, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Only@$00@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Counted@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v52 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v52, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v52, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Counted@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Changing@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v60 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v60, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v60, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Changing@@QEAA@H@Z" = comdat any

define internal i32 @"?first@@YAHU?$Only@$00@@@Z"(i32 %a0) {
L0:
  %v64 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v64, align 4
  %t0 = load i32, ptr %v64, align 4
  ret i32 %t0
}

define linkonce_odr dso_local ptr @"??0Counted@@QEAA@AEBU0@H@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v54 = alloca ptr, align 8
  %v55 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v54, align 8
  store i32 %a1, ptr %v55, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v54, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = load i32, ptr %v55, align 4
  %t5 = add nsw i32 %t3, %t4
  store i32 %t5, ptr %t1, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Counted@@QEAA@AEBU0@H@Z" = comdat any

define internal i32 @"?second@@YAHUCounted@@@Z"(ptr %a0) {
L0:
  %v66 = alloca ptr, align 8
  store ptr %a0, ptr %v66, align 8
  %t0 = load ptr, ptr %v66, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"?third@@YAHUChanging@@@Z"(i32 %a0) {
L0:
  %v68 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v68, align 4
  %t0 = load i32, ptr %v68, align 4
  ret i32 %t0
}

define linkonce_odr dso_local ptr @"??0Moved@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v14, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Moved@@QEAA@H@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

