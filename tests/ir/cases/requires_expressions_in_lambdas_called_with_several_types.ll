target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %v42 = alloca i32, align 4
  %v45 = alloca i32, align 4
  %v48 = alloca double, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$call@V<lambda_1>@?0??run@@YAHXZ@@@YAHV<lambda_1>@?0??run@@YAHXZ@@Z"(i8 %t0)
  store i32 %t1, ptr %v42, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m2, ptr align 1 %m3, i64 1, i1 false)
  %t2 = load i8, ptr %m2, align 1
  %t3 = call i32 @"??$call@V<lambda_2>@?0??run@@YAHXZ@@@YAHV<lambda_2>@?0??run@@YAHXZ@@Z"(i8 %t2)
  store i32 %t3, ptr %v45, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m4, ptr align 1 %m5, i64 1, i1 false)
  %t4 = load i8, ptr %m4, align 1
  %t5 = call double @"??$call_mixed@V<lambda_3>@?0??run@@YAHXZ@@@YANV<lambda_3>@?0??run@@YAHXZ@@Z"(i8 %t4)
  store double %t5, ptr %v48, align 8
  %t6 = load i32, ptr %v42, align 4
  %t7 = load i32, ptr %v45, align 4
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t6, %t8
  %t10 = load double, ptr %v48, align 8
  %t11 = sitofp i32 10000 to double
  %t12 = fmul double %t10, %t11
  %t13 = fptosi double %t12 to i32
  %t14 = add nsw i32 %t9, %t13
  ret i32 %t14
}

define internal i32 @"lambda.3"(ptr %closure, ptr %a0) {
L0:
  %v44 = alloca ptr, align 8
  store ptr %a0, ptr %v44, align 8
  %t0 = call i32 @"?Get@?$TBB@N$00@@SAHXZ"()
  ret i32 %t0
}

define internal i32 @"lambda.4"(ptr %closure, ptr %a0) {
L0:
  %v44 = alloca ptr, align 8
  store ptr %a0, ptr %v44, align 8
  %t0 = load ptr, ptr %v44, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"??$call@V<lambda_1>@?0??run@@YAHXZ@@@YAHV<lambda_1>@?0??run@@YAHXZ@@Z"(i8 %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %v34 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v34, align 1
  store double 0x3FF8000000000000, ptr %m0, align 8
  %t0 = call i32 @"lambda.3"(ptr %v34, ptr %m0)
  %t1 = mul nsw i32 %t0, 10
  store i32 2, ptr %m1, align 4
  %t2 = call i32 @"lambda.4"(ptr %v34, ptr %m1)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$call@V<lambda_1>@?0??run@@YAHXZ@@@YAHV<lambda_1>@?0??run@@YAHXZ@@Z" = comdat any

define internal i32 @"lambda.5"(ptr %closure, ptr %a0) {
L0:
  %v46 = alloca ptr, align 8
  store ptr %a0, ptr %v46, align 8
  %t0 = call i32 @"?Get@?$TBB@N$00@@SAHXZ"()
  ret i32 %t0
}

define internal i32 @"lambda.6"(ptr %closure, ptr %a0) {
L0:
  %v46 = alloca ptr, align 8
  store ptr %a0, ptr %v46, align 8
  %t0 = load ptr, ptr %v46, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"??$call@V<lambda_2>@?0??run@@YAHXZ@@@YAHV<lambda_2>@?0??run@@YAHXZ@@Z"(i8 %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %v34 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v34, align 1
  store double 0x3FF8000000000000, ptr %m0, align 8
  %t0 = call i32 @"lambda.5"(ptr %v34, ptr %m0)
  %t1 = mul nsw i32 %t0, 10
  store i32 2, ptr %m1, align 4
  %t2 = call i32 @"lambda.6"(ptr %v34, ptr %m1)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$call@V<lambda_2>@?0??run@@YAHXZ@@@YAHV<lambda_2>@?0??run@@YAHXZ@@Z" = comdat any

define internal i32 @"lambda.7"(ptr %closure, ptr %a0) {
L0:
  %v50 = alloca ptr, align 8
  store ptr %a0, ptr %v50, align 8
  ret i32 1
}

define internal double @"lambda.8"(ptr %closure, ptr %a0) {
L0:
  %v50 = alloca ptr, align 8
  store ptr %a0, ptr %v50, align 8
  ret double 0x4004000000000000
}

define linkonce_odr dso_local double @"??$call_mixed@V<lambda_3>@?0??run@@YAHXZ@@@YANV<lambda_3>@?0??run@@YAHXZ@@Z"(i8 %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %v38 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v38, align 1
  store double 0x3FF8000000000000, ptr %m0, align 8
  %t0 = call i32 @"lambda.7"(ptr %v38, ptr %m0)
  %t1 = mul nsw i32 %t0, 10
  store i32 2, ptr %m1, align 4
  %t2 = call double @"lambda.8"(ptr %v38, ptr %m1)
  %t3 = sitofp i32 %t1 to double
  %t4 = fadd double %t3, %t2
  ret double %t4
}

$"??$call_mixed@V<lambda_3>@?0??run@@YAHXZ@@@YANV<lambda_3>@?0??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"?Get@?$TBB@N$00@@SAHXZ"() comdat {
L0:
  ret i32 5
}

$"?Get@?$TBB@N$00@@SAHXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

