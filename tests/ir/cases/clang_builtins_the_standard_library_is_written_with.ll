target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?pick@@YAHPEAH@Z"(ptr %a0) {
L0:
  %v23 = alloca ptr, align 8
  store ptr %a0, ptr %v23, align 8
  ret i32 7
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v26 = alloca [16 x i8], align 1
  %v27 = alloca ptr, align 8
  %v28 = alloca double, align 8
  %v29 = alloca float, align 4
  %v30 = alloca i32, align 4
  %v31 = alloca double, align 8
  %v32 = alloca i32, align 4
  store ptr @.str.0, ptr %v27, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load ptr, ptr %v27, align 8
  %t2 = call i64 @strlen(ptr %t1)
  %t3 = sext i32 1 to i64
  %t4 = add i64 %t2, %t3
  call void @llvm.memcpy.p0.p0.i64(ptr %v26, ptr %t0, i64 %t4, i1 false)
  store double 0x4002000000000000, ptr %v28, align 8
  %t5 = fneg float 0x3FF8000000000000
  store float %t5, ptr %v29, align 4
  %t6 = load double, ptr %v28, align 8
  %t7 = call double @llvm.ceil.f64(double %t6)
  %t8 = fptosi double %t7 to i32
  %t9 = load float, ptr %v29, align 4
  %t10 = call float @llvm.floor.f32(float %t9)
  %t11 = fptosi float %t10 to i32
  %t12 = add nsw i32 %t8, %t11
  %t13 = load double, ptr %v28, align 8
  %t14 = fneg double %t13
  %t15 = call double @llvm.trunc.f64(double %t14)
  %t16 = fptosi double %t15 to i32
  %t17 = add nsw i32 %t12, %t16
  %t18 = call float @llvm.round.f32(float 0x4004000000000000)
  %t19 = fptosi float %t18 to i32
  %t20 = add nsw i32 %t17, %t19
  %t21 = fneg double 0x3FF0000000000000
  %t22 = call double @llvm.copysign.f64(double 0x4008000000000000, double %t21)
  %t23 = fptosi double %t22 to i32
  %t24 = add nsw i32 %t20, %t23
  store i32 %t24, ptr %v30, align 4
  store double 0x0000000000000000, ptr %v31, align 8
  %t25 = load double, ptr %v31, align 8
  %t26 = load double, ptr %v31, align 8
  %t27 = fdiv double %t25, %t26
  %t28 = fcmp uno double %t27, %t27
  %t29 = zext i1 %t28 to i32
  %t30 = load double, ptr %v31, align 8
  %t31 = fdiv double 0x3FF0000000000000, %t30
  %t33 = call double @llvm.fabs.f64(double %t31)
  %t32 = fcmp oeq double %t33, 0x7FF0000000000000
  %t34 = zext i1 %t32 to i32
  %t35 = mul nsw i32 %t34, 2
  %t36 = add nsw i32 %t29, %t35
  %t37 = load double, ptr %v28, align 8
  %t39 = call double @llvm.fabs.f64(double %t37)
  %t38 = fcmp olt double %t39, 0x7FF0000000000000
  %t40 = zext i1 %t38 to i32
  %t41 = mul nsw i32 %t40, 4
  %t42 = add nsw i32 %t36, %t41
  %t43 = load float, ptr %v29, align 4
  %t45 = call float @llvm.fabs.f32(float %t43)
  %t46 = fcmp oge float %t45, 0x3810000000000000
  %t47 = fcmp olt float %t45, 0x7FF0000000000000
  %t44 = and i1 %t46, %t47
  %t48 = zext i1 %t44 to i32
  %t49 = mul nsw i32 %t48, 8
  %t50 = add nsw i32 %t42, %t49
  %t51 = load float, ptr %v29, align 4
  %t53 = bitcast float %t51 to i32
  %t52 = icmp slt i32 %t53, 0
  %t54 = zext i1 %t52 to i32
  %t55 = mul nsw i32 %t54, 16
  %t56 = add nsw i32 %t50, %t55
  store i32 %t56, ptr %v32, align 4
  %t57 = call i64 @strlen(ptr %v26)
  %t58 = trunc i64 %t57 to i32
  %t59 = load ptr, ptr %v27, align 8
  %t60 = sext i32 5 to i64
  %t61 = call i32 @memcmp(ptr %v26, ptr %t59, i64 %t60)
  %t62 = add nsw i32 %t58, %t61
  %t63 = load i32, ptr %v30, align 4
  %t64 = add nsw i32 %t62, %t63
  %t65 = load i32, ptr %v32, align 4
  %t66 = add nsw i32 %t64, %t65
  %t67 = call i64 @"??$al@$0BA@@@YA_KXZ"()
  %t68 = trunc i64 %t67 to i32
  %t69 = add nsw i32 %t66, %t68
  %t70 = call i32 @"?pick@@YAHPEAH@Z"(ptr null)
  %t71 = add nsw i32 %t69, %t70
  ret i32 %t71
}

define linkonce_odr dso_local i64 @"??$al@$0BA@@@YA_KXZ"() comdat {
L0:
  ret i64 16
}

$"??$al@$0BA@@@YA_KXZ" = comdat any

declare i64 @strlen(ptr)

declare double @llvm.ceil.f64(double)

declare float @llvm.floor.f32(float)

declare double @llvm.trunc.f64(double)

declare float @llvm.round.f32(float)

declare double @llvm.copysign.f64(double, double)

declare double @llvm.fabs.f64(double)

declare float @llvm.fabs.f32(float)

declare i32 @memcmp(ptr, ptr, i64)

@.str.0 = private unnamed_addr constant [6 x i8] c"hello\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

