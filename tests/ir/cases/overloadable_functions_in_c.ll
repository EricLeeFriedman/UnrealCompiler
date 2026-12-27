target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f@@$$J0YAHPEAUC@@H@Z"(ptr %a0, i32 %a1) {
L0:
  %v21 = alloca ptr, align 8
  %v22 = alloca i32, align 4
  store ptr %a0, ptr %v21, align 8
  store i32 %a1, ptr %v22, align 4
  %t0 = load ptr, ptr %v21, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v22, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?f@@$$J0YAHPEAUC@@@Z"(ptr %a0) {
L0:
  %v24 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?f@@$$J0YAHN@Z"(double %a0) {
L0:
  %v26 = alloca double, align 8
  store double %a0, ptr %v26, align 8
  %t0 = load double, ptr %v26, align 8
  %t1 = fptosi double %t0 to i32
  %t2 = add nsw i32 %t1, 100
  ret i32 %t2
}

define dso_local i32 @"?f@@$$J0YAHJ@Z"(i32 %a0) {
L0:
  %v28 = alloca i32, align 4
  store i32 %a0, ptr %v28, align 4
  %t0 = load i32, ptr %v28, align 4
  %t1 = add nsw i32 200, %t0
  ret i32 %t1
}

define dso_local i32 @"?f@@$$J0YAHXZ"() {
L0:
  ret i32 1
}

define dso_local void @"?set@@$$J0YAXTI@@HH@Z"(i64 %a0, i32 %a1, i32 %a2) {
L0:
  %v31 = alloca [8 x i8], align 8
  %v32 = alloca i32, align 4
  %v33 = alloca i32, align 4
  store i64 %a0, ptr %v31, align 8
  store i32 %a1, ptr %v32, align 4
  store i32 %a2, ptr %v33, align 4
  %t0 = load i32, ptr %v32, align 4
  %t1 = load i32, ptr %v33, align 4
  %t2 = add nsw i32 %t0, %t1
  %t3 = load ptr, ptr %v31, align 8
  store i32 %t2, ptr %t3, align 4
  ret void
}

define dso_local void @"?set@@$$J0YAXTI@@H@Z"(i64 %a0, i32 %a1) {
L0:
  %v35 = alloca [8 x i8], align 8
  %v36 = alloca i32, align 4
  store i64 %a0, ptr %v35, align 8
  store i32 %a1, ptr %v36, align 4
  %t0 = load i32, ptr %v36, align 4
  %t1 = load ptr, ptr %v35, align 8
  store i32 %t0, ptr %t1, align 4
  ret void
}

define dso_local i32 @"run"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v43 = alloca [4 x i8], align 4
  %v44 = alloca i8, align 1
  %v45 = alloca float, align 4
  %v46 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v43, i8 0, i64 4, i1 false)
  store i32 3, ptr %v43, align 4
  %t0 = trunc i32 1 to i8
  store i8 %t0, ptr %v44, align 1
  %t1 = sitofp i32 2 to float
  store float %t1, ptr %v45, align 4
  %t2 = call i32 @"?f@@$$J0YAHPEAUC@@H@Z"(ptr %v43, i32 4)
  %t3 = call i32 @"?f@@$$J0YAHPEAUC@@@Z"(ptr %v43)
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t2, %t4
  %t6 = call i32 @"?f@@$$J0YAHN@Z"(double 0x3FF8000000000000)
  %t7 = mul nsw i32 %t6, 100
  %t8 = add nsw i32 %t5, %t7
  %t9 = fpext float 0x3FF8000000000000 to double
  %t10 = call i32 @"?f@@$$J0YAHN@Z"(double %t9)
  %t11 = mul nsw i32 %t10, 1000
  %t12 = add nsw i32 %t8, %t11
  %t13 = call i32 @"?f@@$$J0YAHJ@Z"(i32 5)
  %t14 = mul nsw i32 %t13, 10000
  %t15 = add nsw i32 %t12, %t14
  %t16 = call i32 @"?f@@$$J0YAHXZ"()
  %t17 = mul nsw i32 %t16, 7
  %t18 = add nsw i32 %t15, %t17
  %t19 = load i8, ptr %v44, align 1
  %t20 = sext i8 %t19 to i32
  %t21 = call i32 @"?g@@YAHH@Z"(i32 %t20)
  %t22 = mul nsw i32 %t21, 11
  %t23 = add nsw i32 %t18, %t22
  %t24 = load float, ptr %v45, align 4
  %t25 = call i32 @"?g@@YAHM@Z"(float %t24)
  %t26 = mul nsw i32 %t25, 13
  %t27 = add nsw i32 %t23, %t26
  store i32 %t27, ptr %v46, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  store ptr %v43, ptr %m0, align 8
  %t28 = load i64, ptr %m0, align 8
  call void @"?set@@$$J0YAXTI@@HH@Z"(i64 %t28, i32 20, i32 3)
  %t29 = load i32, ptr %v43, align 4
  %t30 = mul nsw i32 %t29, 1000000
  %t31 = load i32, ptr %v46, align 4
  %t32 = add nsw i32 %t31, %t30
  store i32 %t32, ptr %v46, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m1, i8 0, i64 8, i1 false)
  store ptr %v43, ptr %m1, align 8
  %t33 = load i64, ptr %m1, align 8
  call void @"?set@@$$J0YAXTI@@H@Z"(i64 %t33, i32 50)
  %t34 = load i32, ptr %v46, align 4
  %t35 = load i32, ptr %v43, align 4
  %t36 = mul nsw i32 %t35, 100000000
  %t37 = add nsw i32 %t34, %t36
  ret i32 %t37
}

define internal i32 @"?g@@YAHH@Z"(i32 %a0) {
L0:
  %v38 = alloca i32, align 4
  store i32 %a0, ptr %v38, align 4
  %t0 = load i32, ptr %v38, align 4
  ret i32 %t0
}

define internal i32 @"?g@@YAHM@Z"(float %a0) {
L0:
  %v40 = alloca float, align 4
  store float %a0, ptr %v40, align 4
  ret i32 9
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

