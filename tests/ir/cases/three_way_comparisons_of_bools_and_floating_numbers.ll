target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?less@strong_ordering@std@@2U12@B" = comdat any

@"?less@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\FF", comdat, align 1

$"?equal@strong_ordering@std@@2U12@B" = comdat any

@"?equal@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

$"?equivalent@strong_ordering@std@@2U12@B" = comdat any

@"?equivalent@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

$"?greater@strong_ordering@std@@2U12@B" = comdat any

@"?greater@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\01", comdat, align 1

$"?less@partial_ordering@std@@2U12@B" = comdat any

@"?less@partial_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\FF", comdat, align 1

$"?equivalent@partial_ordering@std@@2U12@B" = comdat any

@"?equivalent@partial_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

$"?greater@partial_ordering@std@@2U12@B" = comdat any

@"?greater@partial_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\01", comdat, align 1

$"?unordered@partial_ordering@std@@2U12@B" = comdat any

@"?unordered@partial_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\80", comdat, align 1

define dso_local i8 @"?by_bool@@YA?AUstrong_ordering@std@@_N0@Z"(i1 zeroext %a0, i1 zeroext %a1) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v34 = alloca i8, align 1
  %v35 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v34, align 1
  %t1 = zext i1 %a1 to i8
  store i8 %t1, ptr %v35, align 1
  %t2 = load i8, ptr %v34, align 1
  %t3 = trunc i8 %t2 to i1
  %t4 = load i8, ptr %v35, align 1
  %t5 = trunc i8 %t4 to i1
  %t6 = zext i1 %t3 to i32
  %t7 = zext i1 %t5 to i32
  %t9 = icmp slt i32 %t6, %t7
  %t10 = icmp sgt i32 %t6, %t7
  %t11 = zext i1 %t9 to i8
  %t12 = zext i1 %t10 to i8
  %t8 = sub i8 %t12, %t11
  store i8 %t8, ptr %m1, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t13 = load i8, ptr %m0, align 1
  ret i8 %t13
}

define dso_local i8 @"?by_double@@YA?AUpartial_ordering@std@@NN@Z"(double %a0, double %a1) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v37 = alloca double, align 8
  %v38 = alloca double, align 8
  store double %a0, ptr %v37, align 8
  store double %a1, ptr %v38, align 8
  %t0 = load double, ptr %v37, align 8
  %t1 = load double, ptr %v38, align 8
  %t3 = fcmp olt double %t0, %t1
  %t4 = fcmp ogt double %t0, %t1
  %t5 = fcmp oeq double %t0, %t1
  %t6 = select i1 %t5, i8 0, i8 -128
  %t7 = select i1 %t4, i8 1, i8 %t6
  %t2 = select i1 %t3, i8 -1, i8 %t7
  store i8 %t2, ptr %m1, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t8 = load i8, ptr %m0, align 1
  ret i8 %t8
}

define dso_local i8 @"?by_mixed@@YA?AUpartial_ordering@std@@HM@Z"(i32 %a0, float %a1) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v40 = alloca i32, align 4
  %v41 = alloca float, align 4
  store i32 %a0, ptr %v40, align 4
  store float %a1, ptr %v41, align 4
  %t0 = load i32, ptr %v40, align 4
  %t1 = load float, ptr %v41, align 4
  %t2 = sitofp i32 %t0 to float
  %t4 = fcmp olt float %t2, %t1
  %t5 = fcmp ogt float %t2, %t1
  %t6 = fcmp oeq float %t2, %t1
  %t7 = select i1 %t6, i8 0, i8 -128
  %t8 = select i1 %t5, i8 1, i8 %t7
  %t3 = select i1 %t4, i8 -1, i8 %t8
  store i8 %t3, ptr %m1, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t9 = load i8, ptr %m0, align 1
  ret i8 %t9
}

define dso_local i32 @"?code@@YAHC@Z"(i8 %a0) {
L0:
  %v43 = alloca i8, align 1
  store i8 %a0, ptr %v43, align 1
  %t0 = load i8, ptr %v43, align 1
  %t1 = sub nsw i32 0, 128
  %t2 = sext i8 %t0 to i32
  %t3 = icmp eq i32 %t2, %t1
  br i1 %t3, label %L1, label %L2
L1:
  br label %L3
L2:
  %t4 = load i8, ptr %v43, align 1
  %t5 = sext i8 %t4 to i32
  %t6 = add nsw i32 %t5, 2
  br label %L3
L3:
  %t7 = phi i32 [ 4, %L1 ], [ %t6, %L2 ]
  ret i32 %t7
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [1 x i8], align 1
  %v46 = alloca double, align 8
  %v47 = alloca double, align 8
  store double 0x0000000000000000, ptr %v46, align 8
  %t0 = load double, ptr %v46, align 8
  %t1 = load double, ptr %v46, align 8
  %t2 = fdiv double %t0, %t1
  store double %t2, ptr %v47, align 8
  %t3 = call i8 @"?by_bool@@YA?AUstrong_ordering@std@@_N0@Z"(i1 zeroext true, i1 zeroext false)
  store i8 %t3, ptr %m0, align 1
  %t4 = load i8, ptr %m0, align 1
  %t5 = call i32 @"?code@@YAHC@Z"(i8 %t4)
  %t6 = call i8 @"?by_bool@@YA?AUstrong_ordering@std@@_N0@Z"(i1 zeroext false, i1 zeroext true)
  store i8 %t6, ptr %m1, align 1
  %t7 = load i8, ptr %m1, align 1
  %t8 = call i32 @"?code@@YAHC@Z"(i8 %t7)
  %t9 = mul nsw i32 %t8, 10
  %t10 = add nsw i32 %t5, %t9
  %t11 = call i8 @"?by_bool@@YA?AUstrong_ordering@std@@_N0@Z"(i1 zeroext true, i1 zeroext true)
  store i8 %t11, ptr %m2, align 1
  %t12 = load i8, ptr %m2, align 1
  %t13 = call i32 @"?code@@YAHC@Z"(i8 %t12)
  %t14 = mul nsw i32 %t13, 100
  %t15 = add nsw i32 %t10, %t14
  %t16 = call i8 @"?by_double@@YA?AUpartial_ordering@std@@NN@Z"(double 0x3FF8000000000000, double 0x4004000000000000)
  store i8 %t16, ptr %m3, align 1
  %t17 = load i8, ptr %m3, align 1
  %t18 = call i32 @"?code@@YAHC@Z"(i8 %t17)
  %t19 = mul nsw i32 %t18, 1000
  %t20 = add nsw i32 %t15, %t19
  %t21 = load double, ptr %v47, align 8
  %t22 = call i8 @"?by_double@@YA?AUpartial_ordering@std@@NN@Z"(double %t21, double 0x3FF0000000000000)
  store i8 %t22, ptr %m4, align 1
  %t23 = load i8, ptr %m4, align 1
  %t24 = call i32 @"?code@@YAHC@Z"(i8 %t23)
  %t25 = mul nsw i32 %t24, 10000
  %t26 = add nsw i32 %t20, %t25
  %t27 = call i8 @"?by_mixed@@YA?AUpartial_ordering@std@@HM@Z"(i32 3, float 0x4008000000000000)
  store i8 %t27, ptr %m5, align 1
  %t28 = load i8, ptr %m5, align 1
  %t29 = call i32 @"?code@@YAHC@Z"(i8 %t28)
  %t30 = mul nsw i32 %t29, 100000
  %t31 = add nsw i32 %t26, %t30
  %t32 = call i8 @"?by_mixed@@YA?AUpartial_ordering@std@@HM@Z"(i32 4, float 0x400C000000000000)
  store i8 %t32, ptr %m6, align 1
  %t33 = load i8, ptr %m6, align 1
  %t34 = call i32 @"?code@@YAHC@Z"(i8 %t33)
  %t35 = mul nsw i32 %t34, 1000000
  %t36 = add nsw i32 %t31, %t35
  ret i32 %t36
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

