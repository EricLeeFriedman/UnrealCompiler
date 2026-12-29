target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?runtime@@3URuntime@@B" = internal constant [1 x i8] c"\00", align 1

define dso_local i32 @"?take@@YAHUTaker@@@Z"(i32 %a0) {
L0:
  %v42 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v42, align 4
  %t0 = load i32, ptr %v42, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %v128 = alloca i32, align 4
  %v129 = alloca ptr, align 8
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 8
  %t2 = zext i1 false to i32
  %t3 = mul nsw i32 %t2, 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 false to i32
  %t6 = mul nsw i32 %t5, 2
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 true to i32
  %t9 = add nsw i32 %t7, %t8
  store i32 %t9, ptr %v128, align 4
  %t10 = load i32, ptr %v128, align 4
  %t11 = mul nsw i32 %t10, 100
  %t12 = load i8, ptr %m0, align 1
  %t13 = call i32 @"??$of_parameter@IU?$Constant@$04@@@@YAHU?$Constant@$04@@@Z"(i8 %t12)
  %t14 = mul nsw i32 %t13, 10
  %t15 = add nsw i32 %t11, %t14
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 2, ptr %m1, align 4
  %t16 = load i32, ptr %m1, align 4
  %t17 = call i32 @"??$of_parameter@IUHeld@@@@YAHUHeld@@@Z"(i32 %t16)
  %t18 = add nsw i32 %t15, %t17
  store i32 %t18, ptr %v128, align 4
  %t19 = load i32, ptr %v128, align 4
  %t20 = mul nsw i32 %t19, 100
  %t21 = call i32 @"??$of_constants@I@@YAHXZ"()
  %t22 = mul nsw i32 %t21, 10
  %t23 = add nsw i32 %t20, %t22
  %t24 = zext i1 false to i32
  %t25 = mul nsw i32 %t24, 2
  %t26 = add nsw i32 %t23, %t25
  %t27 = zext i1 true to i32
  %t28 = add nsw i32 %t26, %t27
  store i32 %t28, ptr %v128, align 4
  %t29 = load i32, ptr %v128, align 4
  %t30 = mul nsw i32 %t29, 10
  %t31 = call i32 @"??$given@URuntime@@@@YAHXZ"()
  %t32 = add nsw i32 %t30, %t31
  %t33 = call i32 @"??$given@UNumber@@@@YAHXZ"()
  %t34 = add nsw i32 %t32, %t33
  store i32 %t34, ptr %v128, align 4
  store ptr null, ptr %v129, align 8
  %t35 = load i32, ptr %v128, align 4
  %t36 = mul nsw i32 %t35, 7
  %t37 = call i32 @"??$listed@ULists@@_J_K@@YAH_J_K@Z"(i64 1, i64 2)
  %t38 = add nsw i32 %t36, %t37
  %t39 = call i32 @"??$listed@ULists@@HH@@YAHHH@Z"(i32 1, i32 2)
  %t40 = mul nsw i32 %t39, 10
  %t41 = add nsw i32 %t38, %t40
  %t42 = call i32 @"??$listed@UListsToo@@HI@@YAHHI@Z"(i32 1, i32 2)
  %t43 = mul nsw i32 %t42, 100
  %t44 = add nsw i32 %t41, %t43
  %t45 = load ptr, ptr %v129, align 8
  %t46 = call i32 @"??$listed@UListsToo@@PEAHD@@YAHPEAHD@Z"(ptr %t45, i8 97)
  %t47 = mul nsw i32 %t46, 1000
  %t48 = add nsw i32 %t44, %t47
  store i32 %t48, ptr %v128, align 4
  %t49 = load i32, ptr %v128, align 4
  %t50 = load i8, ptr %m2, align 1
  %t51 = call i32 @"??$tied@UTied@@@@YAHUNumber@@@Z"(i8 %t50)
  %t52 = mul nsw i32 %t51, 10000
  %t53 = add nsw i32 %t49, %t52
  %t54 = load i8, ptr %m3, align 1
  %t55 = call i32 @"??$tied@UApart@@@@YAHUNumber@@@Z"(i8 %t54)
  %t56 = mul nsw i32 %t55, 100000
  %t57 = add nsw i32 %t53, %t56
  ret i32 %t57
}

define linkonce_odr dso_local i32 @"??$of_parameter@IU?$Constant@$04@@@@YAHU?$Constant@$04@@@Z"(i8 %a0) comdat {
L0:
  %v50 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v50, align 1
  %t0 = call i32 @"??B?$Constant@$04@@QEBAHXZ"(ptr %v50)
  ret i32 %t0
}

$"??$of_parameter@IU?$Constant@$04@@@@YAHU?$Constant@$04@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$of_parameter@IUHeld@@@@YAHUHeld@@@Z"(i32 %a0) comdat {
L0:
  %v50 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v50, align 4
  ret i32 9
}

$"??$of_parameter@IUHeld@@@@YAHUHeld@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$of_constants@I@@YAHXZ"() comdat {
L0:
  %v56 = alloca [4 x i8], align 4
  %v57 = alloca [4 x i8], align 4
  %v58 = alloca [4 x i8], align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v56, ptr align 4 @.const.0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v57, ptr align 4 @.const.1, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v58, i8 0, i64 4, i1 false)
  store i32 3, ptr %v58, align 4
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 4
  %t2 = zext i1 false to i32
  %t3 = mul nsw i32 %t2, 2
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 false to i32
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

$"??$of_constants@I@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$given@URuntime@@@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$given@URuntime@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$given@UNumber@@@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$given@UNumber@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$listed@ULists@@_J_K@@YAH_J_K@Z"(i64 %a0, i64 %a1) comdat {
L0:
  %v92 = alloca i64, align 8
  %v93 = alloca i64, align 8
  store i64 %a0, ptr %v92, align 8
  store i64 %a1, ptr %v93, align 8
  ret i32 4
}

$"??$listed@ULists@@_J_K@@YAH_J_K@Z" = comdat any

define linkonce_odr dso_local i32 @"??$listed@ULists@@HH@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [16 x i8], align 8
  %v92 = alloca i32, align 4
  %v93 = alloca i32, align 4
  store i32 %a0, ptr %v92, align 4
  store i32 %a1, ptr %v93, align 4
  %t0 = load i32, ptr %v92, align 4
  store i32 %t0, ptr %m2, align 4
  %t1 = getelementptr inbounds i8, ptr %m2, i64 4
  %t2 = load i32, ptr %v93, align 4
  store i32 %t2, ptr %t1, align 4
  store ptr %m2, ptr %m1, align 8
  %t3 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 2, ptr %t3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t4 = call ptr @"??$?0H@Lists@@QEAA@U?$initializer_list@H@std@@@Z"(ptr %m0, ptr %m3)
  %t5 = load i32, ptr %m0, align 4
  ret i32 %t5
}

$"??$listed@ULists@@HH@@YAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$listed@UListsToo@@HI@@YAHHI@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v92 = alloca i32, align 4
  %v93 = alloca i32, align 4
  store i32 %a0, ptr %v92, align 4
  store i32 %a1, ptr %v93, align 4
  ret i32 4
}

$"??$listed@UListsToo@@HI@@YAHHI@Z" = comdat any

define linkonce_odr dso_local i32 @"??$listed@UListsToo@@PEAHD@@YAHPEAHD@Z"(ptr %a0, i8 %a1) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v92 = alloca ptr, align 8
  %v93 = alloca i8, align 1
  store ptr %a0, ptr %v92, align 8
  store i8 %a1, ptr %v93, align 1
  %t0 = load ptr, ptr %v92, align 8
  %t1 = load i8, ptr %v93, align 1
  %t2 = call ptr @"??0ListsToo@@QEAA@PEAHC@Z"(ptr %m0, ptr %t0, i8 %t1)
  %t3 = load i32, ptr %m0, align 4
  ret i32 %t3
}

$"??$listed@UListsToo@@PEAHD@@YAHPEAHD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$tied@UTied@@@@YAHUNumber@@@Z"(i8 %a0) comdat {
L0:
  %v124 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v124, align 1
  ret i32 3
}

$"??$tied@UTied@@@@YAHUNumber@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$tied@UApart@@@@YAHUNumber@@@Z"(i8 %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v124 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v124, align 1
  store ptr %v124, ptr %m0, align 8
  %t0 = call i32 @"??BNumber@@QEBAHXZ"(ptr %v124)
  %t1 = call i32 @"??$f@PEAUNumber@@@Apart@@SAHH$$QEBQEAUNumber@@@Z"(i32 %t0, ptr %m0)
  ret i32 %t1
}

$"??$tied@UApart@@@@YAHUNumber@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??B?$Constant@$04@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 5
}

$"??B?$Constant@$04@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0H@Lists@@QEAA@U?$initializer_list@H@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v73 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v73, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0H@Lists@@QEAA@U?$initializer_list@H@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0ListsToo@@QEAA@PEAHC@Z"(ptr %this, ptr %a0, i8 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v79 = alloca ptr, align 8
  %v80 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v79, align 8
  store i8 %a1, ptr %v80, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0ListsToo@@QEAA@PEAHC@Z" = comdat any

define linkonce_odr dso_local i32 @"??BNumber@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"??BNumber@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@PEAUNumber@@@Apart@@SAHH$$QEBQEAUNumber@@@Z"(i32 %a0, ptr %a1) comdat {
L0:
  %v111 = alloca i32, align 4
  %v112 = alloca ptr, align 8
  store i32 %a0, ptr %v111, align 4
  store ptr %a1, ptr %v112, align 8
  ret i32 1
}

$"??$f@PEAUNumber@@@Apart@@SAHH$$QEBQEAUNumber@@@Z" = comdat any

@.const.0 = private unnamed_addr constant [4 x i8] c"\03\00\00\00", align 4

@.const.1 = private unnamed_addr constant [4 x i8] c"\FD\FF\FF\FF", align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

