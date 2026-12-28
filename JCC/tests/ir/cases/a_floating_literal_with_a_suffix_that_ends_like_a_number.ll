target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"??__K_degree@@YAHO@Z"(double %a0) {
L0:
  %v14 = alloca double, align 8
  store double %a0, ptr %v14, align 8
  %t0 = load double, ptr %v14, align 8
  %t1 = sitofp i32 2 to double
  %t2 = fmul double %t0, %t1
  %t3 = fptosi double %t2 to i32
  ret i32 %t3
}

define dso_local i32 @"??__K_e@@YA?AURef@@O@Z"(double %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v16 = alloca double, align 8
  store double %a0, ptr %v16, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = load double, ptr %v16, align 8
  %t1 = fptosi double %t0 to i32
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %m0, align 4
  %t3 = load i32, ptr %m0, align 4
  ret i32 %t3
}

define dso_local i32 @"??__K_efg@@YAHO@Z"(double %a0) {
L0:
  %v18 = alloca double, align 8
  store double %a0, ptr %v18, align 8
  %t0 = load double, ptr %v18, align 8
  %t1 = fptosi double %t0 to i32
  %t2 = add nsw i32 %t1, 2
  ret i32 %t2
}

define dso_local i32 @"??__K_E@@YA?AURef@@O@Z"(double %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v20 = alloca double, align 8
  store double %a0, ptr %v20, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = load double, ptr %v20, align 8
  %t1 = fptosi double %t0 to i32
  %t2 = add nsw i32 %t1, 3
  store i32 %t2, ptr %m0, align 4
  %t3 = load i32, ptr %m0, align 4
  ret i32 %t3
}

define dso_local i32 @"??__K_p@@YAHO@Z"(double %a0) {
L0:
  %v22 = alloca double, align 8
  store double %a0, ptr %v22, align 8
  %t0 = load double, ptr %v22, align 8
  %t1 = fptosi double %t0 to i32
  %t2 = add nsw i32 %t1, 4
  ret i32 %t2
}

define dso_local i32 @"??__K_P@@YA?AURef@@O@Z"(double %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v24 = alloca double, align 8
  store double %a0, ptr %v24, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = load double, ptr %v24, align 8
  %t1 = fptosi double %t0 to i32
  %t2 = add nsw i32 %t1, 5
  store i32 %t2, ptr %m0, align 4
  %t3 = load i32, ptr %m0, align 4
  ret i32 %t3
}

define dso_local i32 @"??__K_x2@@YAHO@Z"(double %a0) {
L0:
  %v26 = alloca double, align 8
  store double %a0, ptr %v26, align 8
  %t0 = load double, ptr %v26, align 8
  %t1 = fptosi double %t0 to i32
  %t2 = add nsw i32 %t1, 6
  ret i32 %t2
}

define dso_local i32 @"??__K_x1e@@YA?AURef@@_K@Z"(i64 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v28 = alloca i64, align 8
  store i64 %a0, ptr %v28, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = load i64, ptr %v28, align 8
  %t1 = trunc i64 %t0 to i32
  %t2 = add nsw i32 %t1, 7
  store i32 %t2, ptr %m0, align 4
  %t3 = load i32, ptr %m0, align 4
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %v31 = alloca i32, align 4
  %t0 = call i32 @"??__K_degree@@YAHO@Z"(double 0x3FF0000000000000)
  %t1 = call i32 @"??__K_e@@YA?AURef@@O@Z"(double 0x4024000000000000)
  store i32 %t1, ptr %m0, align 4
  %t2 = load i32, ptr %m0, align 4
  %t3 = mul nsw i32 %t2, 3
  %t4 = add nsw i32 %t0, %t3
  %t5 = call i32 @"??__K_efg@@YAHO@Z"(double 0x402E000000000000)
  %t6 = mul nsw i32 %t5, 5
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"??__K_E@@YA?AURef@@O@Z"(double 0x3FF8000000000000)
  store i32 %t8, ptr %m1, align 4
  %t9 = load i32, ptr %m1, align 4
  %t10 = mul nsw i32 %t9, 7
  %t11 = add nsw i32 %t7, %t10
  store i32 %t11, ptr %v31, align 4
  %t12 = call i32 @"??__K_p@@YAHO@Z"(double 0x4020000000000000)
  %t13 = mul nsw i32 %t12, 11
  %t14 = call i32 @"??__K_P@@YA?AURef@@O@Z"(double 0x4020000000000000)
  store i32 %t14, ptr %m2, align 4
  %t15 = load i32, ptr %m2, align 4
  %t16 = mul nsw i32 %t15, 13
  %t17 = add nsw i32 %t13, %t16
  %t18 = call i32 @"??__K_x2@@YAHO@Z"(double 0x3FF8000000000000)
  %t19 = mul nsw i32 %t18, 17
  %t20 = add nsw i32 %t17, %t19
  %t21 = call i32 @"??__K_x2@@YAHO@Z"(double 0x4059000000000000)
  %t22 = mul nsw i32 %t21, 19
  %t23 = add nsw i32 %t20, %t22
  %t24 = call i32 @"??__K_x1e@@YA?AURef@@_K@Z"(i64 12)
  store i32 %t24, ptr %m3, align 4
  %t25 = load i32, ptr %m3, align 4
  %t26 = mul nsw i32 %t25, 23
  %t27 = add nsw i32 %t23, %t26
  %t28 = load i32, ptr %v31, align 4
  %t29 = add nsw i32 %t28, %t27
  store i32 %t29, ptr %v31, align 4
  %t30 = load i32, ptr %v31, align 4
  %t31 = srem i32 %t30, 100003
  ret i32 %t31
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

