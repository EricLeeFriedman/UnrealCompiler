target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v55 = alloca [16 x i8], align 4
  %v56 = alloca [32 x i8], align 8
  %v57 = alloca float, align 4
  %v58 = alloca [8 x i8], align 4
  %v59 = alloca [3 x i32], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v55, i8 0, i64 16, i1 false)
  %t0 = sitofp i32 1 to float
  store float %t0, ptr %v55, align 4
  %t1 = getelementptr inbounds i8, ptr %v55, i64 4
  %t2 = sitofp i32 2 to float
  store float %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %v55, i64 8
  %t4 = sitofp i32 3 to float
  store float %t4, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %v55, i64 12
  %t6 = sitofp i32 4 to float
  store float %t6, ptr %t5, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v56, i8 0, i64 32, i1 false)
  %t7 = sitofp i32 1 to double
  store double %t7, ptr %v56, align 8
  %t8 = getelementptr inbounds i8, ptr %v56, i64 8
  %t9 = sitofp i32 2 to double
  store double %t9, ptr %t8, align 8
  %t10 = getelementptr inbounds i8, ptr %v56, i64 16
  %t11 = sitofp i32 3 to double
  store double %t11, ptr %t10, align 8
  %t12 = getelementptr inbounds i8, ptr %v56, i64 24
  %t13 = sitofp i32 4 to double
  store double %t13, ptr %t12, align 8
  %t14 = sitofp i32 5 to float
  store float %t14, ptr %v57, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v58, i8 0, i64 8, i1 false)
  store i32 6, ptr %v58, align 4
  %t15 = getelementptr inbounds i8, ptr %v58, i64 4
  store i32 7, ptr %t15, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v59, i8 0, i64 12, i1 false)
  store i32 1, ptr %v59, align 4
  %t16 = getelementptr inbounds i8, ptr %v59, i64 4
  store i32 2, ptr %t16, align 4
  %t17 = getelementptr inbounds i8, ptr %v59, i64 8
  store i32 3, ptr %t17, align 4
  %t18 = call float @"??$load@M@@YAMPEBU?$V4@M@@@Z"(ptr %v55)
  %t19 = fptosi float %t18 to i32
  %t20 = call double @"??$load@N@@YANPEBU?$Pl@N@@@Z"(ptr %v56)
  %t21 = fptosi double %t20 to i32
  %t22 = mul nsw i32 %t21, 10
  %t23 = add nsw i32 %t19, %t22
  %t24 = call float @"?load@@YAMPEBM@Z"(ptr %v57)
  %t25 = fptosi float %t24 to i32
  %t26 = mul nsw i32 %t25, 100
  %t27 = add nsw i32 %t23, %t26
  %t28 = call i32 @"??$hash@H@@YAIAEBU?$Pt@H@@@Z"(ptr %v58)
  %t29 = mul nsw i32 %t28, 10000
  %t30 = add nsw i32 %t27, %t29
  %t31 = call i32 @"??$hash@H$02@@YAIAEAY02H@Z"(ptr %v59)
  %t32 = mul nsw i32 %t31, 1000000
  %t33 = add nsw i32 %t30, %t32
  %t34 = call i32 @"?hash@@YAIH@Z"(i32 4)
  %t35 = add nsw i32 %t33, %t34
  ret i32 %t35
}

define linkonce_odr dso_local float @"??$load@M@@YAMPEBU?$V4@M@@@Z"(ptr %a0) comdat {
L0:
  %v34 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = load float, ptr %t0, align 4
  ret float %t1
}

$"??$load@M@@YAMPEBU?$V4@M@@@Z" = comdat any

define linkonce_odr dso_local double @"??$load@N@@YANPEBU?$Pl@N@@@Z"(ptr %a0) comdat {
L0:
  %v38 = alloca ptr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %v38, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 24
  %t2 = load double, ptr %t1, align 8
  %t3 = sitofp i32 2 to double
  %t4 = fmul double %t2, %t3
  ret double %t4
}

$"??$load@N@@YANPEBU?$Pl@N@@@Z" = comdat any

define linkonce_odr dso_local float @"?load@@YAMPEBM@Z"(ptr %a0) comdat {
L0:
  %v41 = alloca ptr, align 8
  store ptr %a0, ptr %v41, align 8
  %t0 = load ptr, ptr %v41, align 8
  %t1 = load float, ptr %t0, align 4
  %t2 = sitofp i32 3 to float
  %t3 = fmul float %t1, %t2
  ret float %t3
}

$"?load@@YAMPEBM@Z" = comdat any

define linkonce_odr dso_local i32 @"??$hash@H@@YAIAEBU?$Pt@H@@@Z"(ptr %a0) comdat {
L0:
  %v49 = alloca ptr, align 8
  store ptr %a0, ptr %v49, align 8
  %t0 = load ptr, ptr %v49, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v49, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

$"??$hash@H@@YAIAEBU?$Pt@H@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$hash@H$02@@YAIAEAY02H@Z"(ptr %a0) comdat {
L0:
  %v45 = alloca ptr, align 8
  store ptr %a0, ptr %v45, align 8
  %t0 = mul i32 3, 100
  ret i32 %t0
}

$"??$hash@H$02@@YAIAEAY02H@Z" = comdat any

define linkonce_odr dso_local i32 @"?hash@@YAIH@Z"(i32 %a0) comdat {
L0:
  %v52 = alloca i32, align 4
  store i32 %a0, ptr %v52, align 4
  %t0 = load i32, ptr %v52, align 4
  %t1 = add i32 %t0, 1
  ret i32 %t1
}

$"?hash@@YAIH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

