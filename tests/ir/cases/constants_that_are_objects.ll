target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"??__EOne@Constants@@3UWide@@B@@YAXXZ"() {
L0:
  call void @"?make@@YA?AUWide@@NNNN@Z"(ptr sret([32 x i8]) align 16 @"?One@Constants@@3UWide@@B", double 0x3FF0000000000000, double 0x3FF0000000000000, double 0x3FF0000000000000, double 0x3FF0000000000000)
  ret void
}

@"?One@Constants@@3UWide@@B" = internal global [32 x i8] zeroinitializer, align 16

define internal void @"??__ERamp@Constants@@3UWide@@B@@YAXXZ"() {
L0:
  call void @"?make@@YA?AUWide@@NNNN@Z"(ptr sret([32 x i8]) align 16 @"?Ramp@Constants@@3UWide@@B", double 0x3FF0000000000000, double 0x4000000000000000, double 0x4008000000000000, double 0x4010000000000000)
  ret void
}

@"?Ramp@Constants@@3UWide@@B" = internal global [32 x i8] zeroinitializer, align 16

$"?Origin@Constants@@3UPoint@@B" = comdat any

@"?Origin@Constants@@3UPoint@@B" = linkonce_odr dso_local constant [8 x i8] c"\03\00\00\00\04\00\00\00", comdat, align 4

$"?Corner@Constants@@3UPoint@@B" = comdat any

@"?Corner@Constants@@3UPoint@@B" = linkonce_odr dso_local constant [8 x i8] c"\05\00\00\00\06\00\00\00", comdat, align 4

@"?shared_number@@3HB" = dso_local constant i32 77, align 4

define dso_local double @"?sum@@YANAEBUWide@@@Z"(ptr %a0) {
L0:
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load double, ptr %t3, align 8
  %t5 = load ptr, ptr %v37, align 8
  %t6 = sext i32 1 to i64
  %t7 = mul i64 %t6, 8
  %t8 = getelementptr inbounds i8, ptr %t5, i64 %t7
  %t9 = load double, ptr %t8, align 8
  %t10 = sitofp i32 2 to double
  %t11 = fmul double %t9, %t10
  %t12 = fadd double %t4, %t11
  %t13 = load ptr, ptr %v37, align 8
  %t14 = getelementptr inbounds i8, ptr %t13, i64 16
  %t15 = sext i32 0 to i64
  %t16 = mul i64 %t15, 8
  %t17 = getelementptr inbounds i8, ptr %t14, i64 %t16
  %t18 = load double, ptr %t17, align 8
  %t19 = sitofp i32 3 to double
  %t20 = fmul double %t18, %t19
  %t21 = fadd double %t12, %t20
  %t22 = load ptr, ptr %v37, align 8
  %t23 = getelementptr inbounds i8, ptr %t22, i64 16
  %t24 = sext i32 1 to i64
  %t25 = mul i64 %t24, 8
  %t26 = getelementptr inbounds i8, ptr %t23, i64 %t25
  %t27 = load double, ptr %t26, align 8
  %t28 = sitofp i32 4 to double
  %t29 = fmul double %t27, %t28
  %t30 = fadd double %t21, %t29
  ret double %t30
}

define dso_local void @"?add@@YA?AUWide@@U1@AEBU1@@Z"(ptr sret([32 x i8]) align 16 %ret, ptr %a0, ptr %a1) {
L0:
  %v39 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  store ptr %a1, ptr %v40, align 8
  %t0 = load ptr, ptr %v39, align 8
  %t1 = load <2 x double>, ptr %t0, align 1
  %t2 = load ptr, ptr %v40, align 8
  %t3 = load <2 x double>, ptr %t2, align 1
  %t4 = fadd <2 x double> %t1, %t3
  %t5 = load ptr, ptr %v39, align 8
  store <2 x double> %t4, ptr %t5, align 1
  %t6 = load ptr, ptr %v39, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 16
  %t8 = load <2 x double>, ptr %t7, align 1
  %t9 = load ptr, ptr %v40, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 16
  %t11 = load <2 x double>, ptr %t10, align 1
  %t12 = fadd <2 x double> %t8, %t11
  %t13 = load ptr, ptr %v39, align 8
  %t14 = getelementptr inbounds i8, ptr %t13, i64 16
  store <2 x double> %t12, ptr %t14, align 1
  %t15 = load ptr, ptr %v39, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %ret, ptr align 16 %t15, i64 32, i1 false)
  ret void
}

define dso_local i32 @"?manhattan@@YAHUPoint@@@Z"(i64 %a0) {
L0:
  %v42 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v42, align 4
  %t0 = load i32, ptr %v42, align 4
  %t1 = getelementptr inbounds i8, ptr %v42, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t0, %t3
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [32 x i8], align 16
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [8 x i8], align 4
  %v45 = alloca [32 x i8], align 16
  %v46 = alloca [32 x i8], align 16
  %v47 = alloca [8 x i8], align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %m0, ptr align 16 @"?Ramp@Constants@@3UWide@@B", i64 32, i1 false)
  call void @"?add@@YA?AUWide@@U1@AEBU1@@Z"(ptr sret([32 x i8]) align 16 %v45, ptr %m0, ptr @"?One@Constants@@3UWide@@B")
  %t0 = call double @"?sum@@YANAEBUWide@@@Z"(ptr %v45)
  %t1 = sitofp i32 0 to double
  %t2 = sitofp i32 0 to double
  %t3 = sitofp i32 0 to double
  call void @"?make@@YA?AUWide@@NNNN@Z"(ptr sret([32 x i8]) align 16 %v46, double %t0, double %t1, double %t2, double %t3)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v47, ptr align 4 @"?Origin@Constants@@3UPoint@@B", i64 8, i1 false)
  %t4 = call double @"?sum@@YANAEBUWide@@@Z"(ptr %v45)
  %t5 = fptosi double %t4 to i32
  %t6 = call double @"?sum@@YANAEBUWide@@@Z"(ptr @"?Ramp@Constants@@3UWide@@B")
  %t7 = fptosi double %t6 to i32
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t5, %t8
  %t10 = sext i32 0 to i64
  %t11 = mul i64 %t10, 8
  %t12 = getelementptr inbounds i8, ptr %v46, i64 %t11
  %t13 = load double, ptr %t12, align 8
  %t14 = fptosi double %t13 to i32
  %t15 = add nsw i32 %t9, %t14
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v47, i64 8, i1 false)
  %t16 = load i64, ptr %m1, align 4
  %t17 = call i32 @"?manhattan@@YAHUPoint@@@Z"(i64 %t16)
  %t18 = mul nsw i32 %t17, 1000
  %t19 = add nsw i32 %t15, %t18
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m2, ptr align 4 @"?Corner@Constants@@3UPoint@@B", i64 8, i1 false)
  %t20 = load i64, ptr %m2, align 4
  %t21 = call i32 @"?manhattan@@YAHUPoint@@@Z"(i64 %t20)
  %t22 = mul nsw i32 %t21, 3
  %t23 = add nsw i32 %t19, %t22
  %t24 = getelementptr inbounds i8, ptr @"?Origin@Constants@@3UPoint@@B", i64 4
  %t25 = load i32, ptr %t24, align 4
  %t26 = add nsw i32 %t23, %t25
  %t27 = load i32, ptr @"?shared_number@@3HB", align 4
  %t28 = add nsw i32 %t26, %t27
  ret i32 %t28
}

define linkonce_odr dso_local void @"?make@@YA?AUWide@@NNNN@Z"(ptr sret([32 x i8]) align 16 %ret, double %a0, double %a1, double %a2, double %a3) comdat {
L0:
  %v25 = alloca double, align 8
  %v26 = alloca double, align 8
  %v27 = alloca double, align 8
  %v28 = alloca double, align 8
  store double %a0, ptr %v25, align 8
  store double %a1, ptr %v26, align 8
  store double %a2, ptr %v27, align 8
  store double %a3, ptr %v28, align 8
  %t0 = load double, ptr %v25, align 8
  %t1 = load double, ptr %v26, align 8
  %t2 = load double, ptr %v27, align 8
  %t3 = load double, ptr %v28, align 8
  %t4 = call ptr @"??0Wide@@QEAA@NNNN@Z"(ptr %ret, double %t0, double %t1, double %t2, double %t3)
  ret void
}

$"?make@@YA?AUWide@@NNNN@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Wide@@QEAA@NNNN@Z"(ptr %this, double %a0, double %a1, double %a2, double %a3) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca double, align 8
  %v17 = alloca double, align 8
  %v18 = alloca double, align 8
  %v19 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v16, align 8
  store double %a1, ptr %v17, align 8
  store double %a2, ptr %v18, align 8
  store double %a3, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load double, ptr %v16, align 8
  %t3 = insertelement <2 x double> zeroinitializer, double %t2, i32 0
  %t4 = load double, ptr %v17, align 8
  %t5 = insertelement <2 x double> %t3, double %t4, i32 1
  store <2 x double> %t5, ptr %t1, align 1
  %t6 = getelementptr inbounds i8, ptr %t1, i64 16
  %t7 = load double, ptr %v18, align 8
  %t8 = insertelement <2 x double> zeroinitializer, double %t7, i32 0
  %t9 = load double, ptr %v19, align 8
  %t10 = insertelement <2 x double> %t8, double %t9, i32 1
  store <2 x double> %t10, ptr %t6, align 1
  %t11 = load ptr, ptr %this.addr, align 8
  ret ptr %t11
}

$"??0Wide@@QEAA@NNNN@Z" = comdat any

@llvm.global_ctors = appending global [2 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__EOne@Constants@@3UWide@@B@@YAXXZ", ptr null }, { i32, ptr, ptr } { i32 65535, ptr @"??__ERamp@Constants@@3UWide@@B@@YAXXZ", ptr null }]

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

