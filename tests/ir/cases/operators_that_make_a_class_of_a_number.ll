target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"??8@YAHAEBUT@@W4V@@@Z"(ptr %a0, i8 %a1) {
L0:
  %v31 = alloca ptr, align 8
  %v32 = alloca i8, align 1
  store ptr %a0, ptr %v31, align 8
  store i8 %a1, ptr %v32, align 1
  ret i32 100
}

define dso_local i32 @"??H@YAHAEBUT@@F@Z"(ptr %a0, i16 %a1) {
L0:
  %v34 = alloca ptr, align 8
  %v35 = alloca i16, align 2
  store ptr %a0, ptr %v34, align 8
  store i16 %a1, ptr %v35, align 2
  ret i32 200
}

define dso_local i32 @"??H@YAHAEBUT@@H@Z"(ptr %a0, i32 %a1) {
L0:
  %v37 = alloca ptr, align 8
  %v38 = alloca i32, align 4
  store ptr %a0, ptr %v37, align 8
  store i32 %a1, ptr %v38, align 4
  ret i32 300
}

define dso_local i32 @"??H@YAHAEBUT@@_J@Z"(ptr %a0, i64 %a1) {
L0:
  %v40 = alloca ptr, align 8
  %v41 = alloca i64, align 8
  store ptr %a0, ptr %v40, align 8
  store i64 %a1, ptr %v41, align 8
  ret i32 400
}

define dso_local i32 @"??8@YAHAEBUT@@W4U@@@Z"(ptr %a0, i32 %a1) {
L0:
  %v43 = alloca ptr, align 8
  %v44 = alloca i32, align 4
  store ptr %a0, ptr %v43, align 8
  store i32 %a1, ptr %v44, align 4
  ret i32 500
}

define dso_local i32 @"??M@YAHAEBUT@@W4N@@@Z"(ptr %a0, i16 %a1) {
L0:
  %v46 = alloca ptr, align 8
  %v47 = alloca i16, align 2
  store ptr %a0, ptr %v46, align 8
  store i16 %a1, ptr %v47, align 2
  ret i32 600
}

define dso_local i32 @"??G@YAHAEBUT@@W4U@@@Z"(ptr %a0, i32 %a1) {
L0:
  %v49 = alloca ptr, align 8
  %v50 = alloca i32, align 4
  store ptr %a0, ptr %v49, align 8
  store i32 %a1, ptr %v50, align 4
  ret i32 700
}

define dso_local i32 @"??D@YAHNAEBUT@@@Z"(double %a0, ptr %a1) {
L0:
  %v52 = alloca double, align 8
  %v53 = alloca ptr, align 8
  store double %a0, ptr %v52, align 8
  store ptr %a1, ptr %v53, align 8
  ret i32 800
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %v56 = alloca i32, align 4
  %v57 = alloca i16, align 2
  %v58 = alloca i64, align 8
  %v59 = alloca double, align 8
  %v60 = alloca i32, align 4
  %v61 = alloca i16, align 2
  %v62 = alloca i8, align 1
  %v63 = alloca i8, align 1
  %v64 = alloca i32, align 4
  store i32 3, ptr %v56, align 4
  %t0 = trunc i32 4 to i16
  store i16 %t0, ptr %v57, align 2
  %t1 = sext i32 5 to i64
  store i64 %t1, ptr %v58, align 8
  %t2 = sitofp i32 2 to double
  store double %t2, ptr %v59, align 8
  store i32 1, ptr %v60, align 4
  store i16 1, ptr %v61, align 2
  store i8 1, ptr %v62, align 1
  store i8 1, ptr %v63, align 1
  %t3 = load i8, ptr %v62, align 1
  %t4 = load i8, ptr %v63, align 1
  %t5 = zext i8 %t3 to i32
  %t6 = zext i8 %t4 to i32
  %t7 = icmp eq i32 %t5, %t6
  %t8 = load i32, ptr %v60, align 4
  %t9 = icmp eq i32 %t8, 1
  %t10 = zext i1 %t9 to i32
  %t11 = mul nsw i32 %t10, 2
  %t12 = zext i1 %t7 to i32
  %t13 = add nsw i32 %t12, %t11
  %t14 = load i16, ptr %v61, align 2
  %t15 = sext i16 %t14 to i32
  %t16 = sext i16 0 to i32
  %t17 = icmp slt i32 %t15, %t16
  %t18 = zext i1 %t17 to i32
  %t19 = mul nsw i32 %t18, 4
  %t20 = add nsw i32 %t13, %t19
  %t21 = load double, ptr %v59, align 8
  %t22 = load i32, ptr %v56, align 4
  %t23 = sitofp i32 %t22 to double
  %t24 = fadd double %t21, %t23
  %t25 = sitofp i32 4 to double
  %t26 = fcmp ogt double %t24, %t25
  %t27 = zext i1 %t26 to i32
  %t28 = mul nsw i32 %t27, 8
  %t29 = add nsw i32 %t20, %t28
  store i32 %t29, ptr %v64, align 4
  %t30 = load i32, ptr %v64, align 4
  %t31 = mul nsw i32 %t30, 3
  %t32 = load i32, ptr %v56, align 4
  %t33 = load i32, ptr %v56, align 4
  %t34 = add nsw i32 %t32, %t33
  %t35 = add nsw i32 %t31, %t34
  %t36 = load i32, ptr %v56, align 4
  %t37 = load i64, ptr %v58, align 8
  %t38 = sext i32 %t36 to i64
  %t39 = add nsw i64 %t38, %t37
  %t40 = sext i32 %t35 to i64
  %t41 = add nsw i64 %t40, %t39
  %t42 = load double, ptr %v59, align 8
  %t43 = load i32, ptr %v56, align 4
  %t44 = sitofp i32 %t43 to double
  %t45 = fmul double %t42, %t44
  %t46 = sitofp i64 %t41 to double
  %t47 = fadd double %t46, %t45
  %t48 = load i32, ptr %v56, align 4
  %t49 = load i16, ptr %v57, align 2
  %t50 = sext i16 %t49 to i32
  %t51 = add nsw i32 %t48, %t50
  %t52 = sitofp i32 %t51 to double
  %t53 = fadd double %t47, %t52
  %t54 = fptosi double %t53 to i32
  store i32 %t54, ptr %v64, align 4
  %t55 = load i32, ptr %v64, align 4
  %t56 = load i16, ptr %v57, align 2
  %t57 = call ptr @"??0T@@QEAA@N@Z"(ptr %m0, double 0x3FF0000000000000)
  %t58 = call i32 @"??H@YAHAEBUT@@F@Z"(ptr %m0, i16 %t56)
  %t59 = add nsw i32 %t55, %t58
  %t60 = load i32, ptr %v56, align 4
  %t61 = call ptr @"??0T@@QEAA@N@Z"(ptr %m1, double 0x4000000000000000)
  %t62 = call i32 @"??H@YAHAEBUT@@H@Z"(ptr %m1, i32 %t60)
  %t63 = add nsw i32 %t59, %t62
  %t64 = load i8, ptr %v62, align 1
  %t65 = call ptr @"??0T@@QEAA@N@Z"(ptr %m2, double 0x4008000000000000)
  %t66 = call i32 @"??8@YAHAEBUT@@W4V@@@Z"(ptr %m2, i8 %t64)
  %t67 = add nsw i32 %t63, %t66
  %t68 = load i32, ptr %v60, align 4
  %t69 = call ptr @"??0T@@QEAA@N@Z"(ptr %m3, double 0x3FF0000000000000)
  %t70 = call i32 @"??G@YAHAEBUT@@W4U@@@Z"(ptr %m3, i32 %t68)
  %t71 = add nsw i32 %t67, %t70
  ret i32 %t71
}

define linkonce_odr dso_local ptr @"??0T@@QEAA@N@Z"(ptr %this, double %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load double, ptr %v25, align 8
  %t3 = fptosi double %t2 to i32
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0T@@QEAA@N@Z" = comdat any

