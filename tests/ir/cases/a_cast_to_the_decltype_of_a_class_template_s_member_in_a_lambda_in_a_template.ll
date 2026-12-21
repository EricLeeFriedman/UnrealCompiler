target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal float @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v35 = alloca i32, align 4
  store i32 %a0, ptr %v35, align 4
  %t0 = load i32, ptr %v35, align 4
  %t1 = sitofp i32 %t0 to float
  ret float %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v34 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v34, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v34, i64 1, i1 false)
  %t0 = load i8, ptr %m1, align 1
  %t1 = call double @"??$in_lambda@V<lambda_1>@?1??run@@YAHXZ@@@YANNV<lambda_1>@?1??run@@YAHXZ@@Z"(double 0x4004000000000000, i8 %t0)
  %t2 = sitofp i32 10 to double
  %t3 = fmul double %t1, %t2
  %t4 = fptosi double %t3 to i32
  %t5 = call i32 @"??$size_in_lambda@D@@YAHD@Z"(i8 98)
  %t6 = mul nsw i32 %t5, 100
  %t7 = add nsw i32 %t4, %t6
  %t8 = call double @"??$alone@D@@YANND@Z"(double 0x400A000000000000, i8 99)
  %t9 = fptosi double %t8 to i32
  %t10 = mul nsw i32 %t9, 1000
  %t11 = add nsw i32 %t7, %t10
  ret i32 %t11
}

define internal double @"lambda.1"(ptr %closure) {
L0:
  %v19 = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v19, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v18, align 8
  %t0 = load ptr, ptr %v18, align 8
  %t1 = load double, ptr %t0, align 8
  %t2 = load ptr, ptr %v19, align 8
  %t3 = call float @"lambda.0"(ptr %t2, i32 1)
  %t4 = fpext float %t3 to double
  %t5 = fadd double %t1, %t4
  ret double %t5
}

define linkonce_odr dso_local double @"??$in_lambda@V<lambda_1>@?1??run@@YAHXZ@@@YANNV<lambda_1>@?1??run@@YAHXZ@@Z"(double %a0, i8 %a1) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %v18 = alloca double, align 8
  %v19 = alloca [1 x i8], align 1
  %v22 = alloca [16 x i8], align 8
  store double %a0, ptr %v18, align 8
  store i8 %a1, ptr %v19, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v19, i64 1, i1 false)
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  %t1 = load double, ptr %v18, align 8
  store double %t1, ptr %t0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v22, ptr align 8 %m0, i64 16, i1 false)
  %t2 = call double @"lambda.1"(ptr %v22)
  ret double %t2
}

$"??$in_lambda@V<lambda_1>@?1??run@@YAHXZ@@@YANNV<lambda_1>@?1??run@@YAHXZ@@Z" = comdat any

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %t0 = trunc i64 8 to i32
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"??$size_in_lambda@D@@YAHD@Z"(i8 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v24 = alloca i8, align 1
  %v27 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v24, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v27, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i32 @"lambda.2"(ptr %v27)
  ret i32 %t0
}

$"??$size_in_lambda@D@@YAHD@Z" = comdat any

define linkonce_odr dso_local double @"??$alone@D@@YANND@Z"(double %a0, i8 %a1) comdat {
L0:
  %v29 = alloca double, align 8
  %v30 = alloca i8, align 1
  store double %a0, ptr %v29, align 8
  store i8 %a1, ptr %v30, align 1
  %t0 = load double, ptr %v29, align 8
  %t1 = sitofp i32 2 to double
  %t2 = fmul double %t0, %t1
  ret double %t2
}

$"??$alone@D@@YANND@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

