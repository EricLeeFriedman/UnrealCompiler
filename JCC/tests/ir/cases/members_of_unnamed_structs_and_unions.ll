target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i64 @"?first_of@@YA_JT__m128i@@@Z"(<2 x i64> %a0) {
L0:
  %v61 = alloca <2 x i64>, align 16
  store <2 x i64> %a0, ptr %v61, align 1
  %t0 = load <2 x i64>, ptr %v61, align 1
  %t1 = sext i32 0 to i64
  %t2 = extractelement <2 x i64> %t0, i64 %t1
  %t3 = load <2 x i64>, ptr %v61, align 1
  %t4 = load <2 x i64>, ptr %v61, align 1
  %t5 = add <2 x i64> %t3, %t4
  %t6 = sext i32 1 to i64
  %t7 = extractelement <2 x i64> %t5, i64 %t6
  %t8 = add nsw i64 %t2, %t7
  ret i64 %t8
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v64 = alloca [24 x i8], align 8
  %v65 = alloca [24 x i8], align 8
  %v66 = alloca [8 x i8], align 4
  %v67 = alloca [8 x i8], align 4
  %v68 = alloca [8 x i8], align 8
  %v69 = alloca [16 x i8], align 4
  %v70 = alloca <2 x i64>, align 16
  %t0 = call ptr @"??0Vec@@QEAA@NNN@Z"(ptr %v64, double 0x3FF8000000000000, double 0x4004000000000000, double 0x400C000000000000)
  %t1 = call ptr @"??0Vec@@QEAA@N@Z"(ptr %v65, double 0x4000000000000000)
  %t2 = trunc i32 30 to i8
  %t3 = trunc i32 20 to i8
  %t4 = trunc i32 10 to i8
  %t5 = call ptr @"??0Color@@QEAA@EEE@Z"(ptr %v66, i8 %t4, i8 %t3, i8 %t2)
  %t6 = call ptr @"??0Color@@QEAA@I@Z"(ptr %v67, i32 16909060)
  %t7 = call ptr @"??0Packed@@QEAA@_K@Z"(ptr %v68, i64 30064771081)
  %t8 = call ptr @"??0Named@@QEAA@H@Z"(ptr %v69, i32 4)
  call void @"?quiet@@YAXXZ"()
  store <2 x i64> zeroinitializer, ptr %v70, align 1
  %t9 = sext i32 40 to i64
  store i64 %t9, ptr %v70, align 8
  %t10 = sext i32 2 to i64
  %t11 = getelementptr inbounds i8, ptr %v70, i64 8
  store i64 %t10, ptr %t11, align 8
  %t12 = sext i32 0 to i64
  %t13 = mul i64 %t12, 8
  %t14 = getelementptr inbounds i8, ptr %v64, i64 %t13
  %t15 = load double, ptr %t14, align 8
  %t16 = sext i32 1 to i64
  %t17 = mul i64 %t16, 8
  %t18 = getelementptr inbounds i8, ptr %v64, i64 %t17
  %t19 = load double, ptr %t18, align 8
  %t20 = sitofp i32 2 to double
  %t21 = fmul double %t19, %t20
  %t22 = fadd double %t15, %t21
  %t23 = sext i32 2 to i64
  %t24 = mul i64 %t23, 8
  %t25 = getelementptr inbounds i8, ptr %v64, i64 %t24
  %t26 = load double, ptr %t25, align 8
  %t27 = sitofp i32 4 to double
  %t28 = fmul double %t26, %t27
  %t29 = fadd double %t22, %t28
  %t30 = fptosi double %t29 to i32
  %t31 = load double, ptr %v65, align 8
  %t32 = getelementptr inbounds i8, ptr %v65, i64 8
  %t33 = load double, ptr %t32, align 8
  %t34 = fadd double %t31, %t33
  %t35 = getelementptr inbounds i8, ptr %v65, i64 16
  %t36 = load double, ptr %t35, align 8
  %t37 = fadd double %t34, %t36
  %t38 = fptosi double %t37 to i32
  %t39 = add nsw i32 %t30, %t38
  %t40 = load i32, ptr %v66, align 4
  %t41 = urem i32 %t40, 100000
  %t42 = add nsw i32 %t39, %t41
  %t43 = getelementptr inbounds i8, ptr %v66, i64 4
  %t44 = load i32, ptr %t43, align 4
  %t45 = add nsw i32 %t42, %t44
  %t46 = getelementptr inbounds i8, ptr %v67, i64 2
  %t47 = load i8, ptr %t46, align 1
  %t48 = zext i8 %t47 to i32
  %t49 = add nsw i32 %t45, %t48
  %t50 = getelementptr inbounds i8, ptr %v67, i64 3
  %t51 = load i8, ptr %t50, align 1
  %t52 = zext i8 %t51 to i32
  %t53 = mul nsw i32 %t52, 3
  %t54 = add nsw i32 %t49, %t53
  %t55 = getelementptr inbounds i8, ptr %v67, i64 4
  %t56 = load i32, ptr %t55, align 4
  %t57 = add nsw i32 %t54, %t56
  %t58 = load i32, ptr %v68, align 4
  %t59 = getelementptr inbounds i8, ptr %v68, i64 4
  %t60 = load i32, ptr %t59, align 4
  %t61 = mul i32 %t60, 10
  %t62 = add i32 %t58, %t61
  %t63 = add nsw i32 %t57, %t62
  %t64 = load i32, ptr %v69, align 4
  %t65 = add nsw i32 %t63, %t64
  %t66 = getelementptr inbounds i8, ptr %v69, i64 4
  %t67 = load i32, ptr %t66, align 4
  %t68 = add nsw i32 %t65, %t67
  %t69 = getelementptr inbounds i8, ptr %v69, i64 8
  %t70 = load i32, ptr %t69, align 4
  %t71 = add nsw i32 %t68, %t70
  %t72 = getelementptr inbounds i8, ptr %v69, i64 12
  %t73 = load i32, ptr %t72, align 4
  %t74 = add nsw i32 %t71, %t73
  %t75 = load <2 x i64>, ptr %v70, align 1
  %t76 = call i64 @"?first_of@@YA_JT__m128i@@@Z"(<2 x i64> %t75)
  %t77 = trunc i64 %t76 to i32
  %t78 = add nsw i32 %t74, %t77
  ret i32 %t78
}

define linkonce_odr dso_local ptr @"??0Vec@@QEAA@NNN@Z"(ptr %this, double %a0, double %a1, double %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca double, align 8
  %v21 = alloca double, align 8
  %v22 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v20, align 8
  store double %a1, ptr %v21, align 8
  store double %a2, ptr %v22, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load double, ptr %v20, align 8
  store double %t4, ptr %t3, align 8
  %t5 = getelementptr inbounds i8, ptr %t3, i64 8
  %t6 = load double, ptr %v21, align 8
  store double %t6, ptr %t5, align 8
  %t7 = getelementptr inbounds i8, ptr %t3, i64 16
  %t8 = load double, ptr %v22, align 8
  store double %t8, ptr %t7, align 8
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??0Vec@@QEAA@NNN@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Vec@@QEAA@N@Z"(ptr %this, double %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load double, ptr %v24, align 8
  store double %t4, ptr %t3, align 8
  %t5 = getelementptr inbounds i8, ptr %t3, i64 8
  %t6 = load double, ptr %v24, align 8
  store double %t6, ptr %t5, align 8
  %t7 = getelementptr inbounds i8, ptr %t3, i64 16
  %t8 = load double, ptr %v24, align 8
  store double %t8, ptr %t7, align 8
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??0Vec@@QEAA@N@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Color@@QEAA@EEE@Z"(ptr %this, i8 %a0, i8 %a1, i8 %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca i8, align 1
  %v37 = alloca i8, align 1
  %v38 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v36, align 1
  store i8 %a1, ptr %v37, align 1
  store i8 %a2, ptr %v38, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i8, ptr %v38, align 1
  store i8 %t4, ptr %t3, align 1
  %t5 = getelementptr inbounds i8, ptr %t3, i64 1
  %t6 = load i8, ptr %v37, align 1
  store i8 %t6, ptr %t5, align 1
  %t7 = getelementptr inbounds i8, ptr %t3, i64 2
  %t8 = load i8, ptr %v36, align 1
  store i8 %t8, ptr %t7, align 1
  %t9 = getelementptr inbounds i8, ptr %t3, i64 3
  %t10 = trunc i32 255 to i8
  store i8 %t10, ptr %t9, align 1
  %t11 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 7, ptr %t11, align 4
  %t12 = load ptr, ptr %this.addr, align 8
  ret ptr %t12
}

$"??0Color@@QEAA@EEE@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Color@@QEAA@I@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v40, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %v40, align 4
  store i32 %t4, ptr %t2, align 4
  %t5 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 9, ptr %t5, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Color@@QEAA@I@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Packed@@QEAA@_K@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v49 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v49, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i64, ptr %v49, align 8
  store i64 %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Packed@@QEAA@_K@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Named@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v58 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v58, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v58, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %v58, align 4
  %t6 = mul nsw i32 %t5, 2
  store i32 %t6, ptr %t4, align 4
  %t7 = getelementptr inbounds i8, ptr %t3, i64 8
  store i32 5, ptr %t7, align 4
  %t8 = getelementptr inbounds i8, ptr %t1, i64 12
  store i32 11, ptr %t8, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??0Named@@QEAA@H@Z" = comdat any

define internal void @"?quiet@@YAXXZ"() alwaysinline {
L0:
  call void asm sideeffect "nop", "~{dirflag},~{fpsr},~{flags}"()
  ret void
}

