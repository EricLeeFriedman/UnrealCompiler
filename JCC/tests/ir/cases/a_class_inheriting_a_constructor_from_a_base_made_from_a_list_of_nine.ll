target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [32 x i8], align 4
  %m1 = alloca [36 x i8], align 4
  %v33 = alloca [40 x i8], align 8
  %v34 = alloca [48 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 32, i1 false)
  %t0 = sitofp i32 1 to float
  store float %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = sitofp i32 0 to float
  store float %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  %t4 = sitofp i32 0 to float
  store float %t4, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %m0, i64 12
  %t6 = sitofp i32 1 to float
  store float %t6, ptr %t5, align 4
  %t7 = getelementptr inbounds i8, ptr %m0, i64 16
  %t8 = sitofp i32 1 to float
  store float %t8, ptr %t7, align 4
  %t9 = getelementptr inbounds i8, ptr %m0, i64 20
  %t10 = sitofp i32 1 to float
  store float %t10, ptr %t9, align 4
  %t11 = getelementptr inbounds i8, ptr %m0, i64 24
  %t12 = sitofp i32 1 to float
  store float %t12, ptr %t11, align 4
  %t13 = getelementptr inbounds i8, ptr %m0, i64 28
  %t14 = sitofp i32 2 to float
  store float %t14, ptr %t13, align 4
  %t15 = call ptr @"??0?$Json@U?$Matrix@$07@@@@QEAA@AEBU?$Matrix@$07@@@Z"(ptr %v33, ptr %m0)
  store ptr @"??_7Json8@@6B@", ptr %v33, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 36, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 36, i1 false)
  %t16 = sitofp i32 3 to float
  store float %t16, ptr %m1, align 4
  %t17 = getelementptr inbounds i8, ptr %m1, i64 4
  %t18 = sitofp i32 0 to float
  store float %t18, ptr %t17, align 4
  %t19 = getelementptr inbounds i8, ptr %m1, i64 8
  %t20 = sitofp i32 0 to float
  store float %t20, ptr %t19, align 4
  %t21 = getelementptr inbounds i8, ptr %m1, i64 12
  %t22 = sitofp i32 0 to float
  store float %t22, ptr %t21, align 4
  %t23 = getelementptr inbounds i8, ptr %m1, i64 16
  %t24 = sitofp i32 1 to float
  store float %t24, ptr %t23, align 4
  %t25 = getelementptr inbounds i8, ptr %m1, i64 20
  %t26 = sitofp i32 0 to float
  store float %t26, ptr %t25, align 4
  %t27 = getelementptr inbounds i8, ptr %m1, i64 24
  %t28 = sitofp i32 0 to float
  store float %t28, ptr %t27, align 4
  %t29 = getelementptr inbounds i8, ptr %m1, i64 28
  %t30 = sitofp i32 0 to float
  store float %t30, ptr %t29, align 4
  %t31 = getelementptr inbounds i8, ptr %m1, i64 32
  %t32 = sitofp i32 4 to float
  store float %t32, ptr %t31, align 4
  %t33 = call ptr @"??0?$Json@U?$Matrix@$08@@@@QEAA@AEBU?$Matrix@$08@@@Z"(ptr %v34, ptr %m1)
  store ptr @"??_7Json9@@6B@", ptr %v34, align 8
  %t34 = getelementptr inbounds i8, ptr %v33, i64 8
  %t35 = sext i32 7 to i64
  %t36 = mul i64 %t35, 4
  %t37 = getelementptr inbounds i8, ptr %t34, i64 %t36
  %t38 = load float, ptr %t37, align 4
  %t39 = fptosi float %t38 to i32
  %t40 = getelementptr inbounds i8, ptr %v34, i64 8
  %t41 = sext i32 8 to i64
  %t42 = mul i64 %t41, 4
  %t43 = getelementptr inbounds i8, ptr %t40, i64 %t42
  %t44 = load float, ptr %t43, align 4
  %t45 = fptosi float %t44 to i32
  %t46 = mul nsw i32 %t45, 10
  %t47 = add nsw i32 %t39, %t46
  %t48 = load ptr, ptr %v34, align 8
  %t49 = getelementptr inbounds ptr, ptr %t48, i64 0
  %t50 = load ptr, ptr %t49, align 8
  %t51 = call i32 %t50(ptr %v34)
  %t52 = mul nsw i32 %t51, 100
  %t53 = add nsw i32 %t47, %t52
  ret i32 %t53
}

define linkonce_odr dso_local ptr @"??0?$Json@U?$Matrix@$07@@@@QEAA@AEBU?$Matrix@$07@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %v23, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t1, ptr align 4 %t2, i64 32, i1 false)
  store ptr @"??_7Writer@@6B@", ptr %t0, align 8
  store ptr @"??_7?$Json@U?$Matrix@$07@@@@6B@", ptr %t0, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$Json@U?$Matrix@$07@@@@QEAA@AEBU?$Matrix@$07@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Json@U?$Matrix@$08@@@@QEAA@AEBU?$Matrix@$08@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %v23, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t1, ptr align 4 %t2, i64 36, i1 false)
  store ptr @"??_7Writer@@6B@", ptr %t0, align 8
  store ptr @"??_7?$Json@U?$Matrix@$08@@@@6B@", ptr %t0, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$Json@U?$Matrix@$08@@@@QEAA@AEBU?$Matrix@$08@@@Z" = comdat any

@"??_7Json8@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?Write@?$Json@U?$Matrix@$07@@@@UEBAHXZ"], comdat, align 8

$"??_7Json8@@6B@" = comdat any

@"??_7Json9@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?Write@?$Json@U?$Matrix@$08@@@@UEBAHXZ"], comdat, align 8

$"??_7Json9@@6B@" = comdat any

@"??_7Writer@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?Write@Writer@@UEBAHXZ"], comdat, align 8

$"??_7Writer@@6B@" = comdat any

@"??_7?$Json@U?$Matrix@$07@@@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?Write@?$Json@U?$Matrix@$07@@@@UEBAHXZ"], comdat, align 8

$"??_7?$Json@U?$Matrix@$07@@@@6B@" = comdat any

@"??_7?$Json@U?$Matrix@$08@@@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?Write@?$Json@U?$Matrix@$08@@@@UEBAHXZ"], comdat, align 8

$"??_7?$Json@U?$Matrix@$08@@@@6B@" = comdat any

define linkonce_odr dso_local i32 @"?Write@?$Json@U?$Matrix@$07@@@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = sext i32 0 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  %t5 = load float, ptr %t4, align 4
  %t6 = fptosi float %t5 to i32
  ret i32 %t6
}

$"?Write@?$Json@U?$Matrix@$07@@@@UEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?Write@?$Json@U?$Matrix@$08@@@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = sext i32 0 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  %t5 = load float, ptr %t4, align 4
  %t6 = fptosi float %t5 to i32
  ret i32 %t6
}

$"?Write@?$Json@U?$Matrix@$08@@@@UEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?Write@Writer@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 0
}

$"?Write@Writer@@UEBAHXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

