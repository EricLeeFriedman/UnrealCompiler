target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?zero_vec2@@3Uvec2@@B", i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 @"?zero_vec2@@3Uvec2@@B", i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 @"?zero_vec2@@3Uvec2@@B", i8 0, i64 16, i1 false)
  %t0 = sitofp i32 0 to double
  store double %t0, ptr @"?zero_vec2@@3Uvec2@@B", align 8
  %t1 = getelementptr inbounds i8, ptr @"?zero_vec2@@3Uvec2@@B", i64 8
  %t2 = sitofp i32 0 to double
  store double %t2, ptr %t1, align 8
  ret void
}

@"?zero_vec2@@3Uvec2@@B" = internal global [16 x i8] zeroinitializer, align 8

define internal void @"global.init.1"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?one_vec2@@3Uvec2@@B", i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 @"?one_vec2@@3Uvec2@@B", i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 @"?one_vec2@@3Uvec2@@B", i8 0, i64 16, i1 false)
  %t0 = sitofp i32 1 to double
  store double %t0, ptr @"?one_vec2@@3Uvec2@@B", align 8
  %t1 = getelementptr inbounds i8, ptr @"?one_vec2@@3Uvec2@@B", i64 8
  %t2 = sitofp i32 2 to double
  store double %t2, ptr %t1, align 8
  ret void
}

@"?one_vec2@@3Uvec2@@B" = internal global [16 x i8] zeroinitializer, align 8

define internal void @"global.init.2"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?identity@@3Uquat@@B", i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 @"?identity@@3Uquat@@B", i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 @"?identity@@3Uquat@@B", i8 0, i64 32, i1 false)
  %t0 = sitofp i32 0 to double
  store double %t0, ptr @"?identity@@3Uquat@@B", align 8
  %t1 = getelementptr inbounds i8, ptr @"?identity@@3Uquat@@B", i64 8
  %t2 = sitofp i32 0 to double
  store double %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr @"?identity@@3Uquat@@B", i64 16
  %t4 = sitofp i32 0 to double
  store double %t4, ptr %t3, align 8
  %t5 = getelementptr inbounds i8, ptr @"?identity@@3Uquat@@B", i64 24
  %t6 = sitofp i32 1 to double
  store double %t6, ptr %t5, align 8
  ret void
}

@"?identity@@3Uquat@@B" = internal global [32 x i8] zeroinitializer, align 8

define internal void @"global.init.3"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 4 @"?split@@3Upair@@B", i8 0, i64 8, i1 false)
  store i32 3, ptr @"?split@@3Upair@@B", align 4
  %t0 = getelementptr inbounds i8, ptr @"?split@@3Upair@@B", i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 2 %t0, i8 0, i64 4, i1 false)
  %t1 = trunc i32 5 to i16
  store i16 %t1, ptr %t0, align 2
  %t2 = getelementptr inbounds i8, ptr %t0, i64 2
  %t3 = trunc i32 7 to i16
  store i16 %t3, ptr %t2, align 2
  ret void
}

@"?split@@3Upair@@B" = internal global [8 x i8] zeroinitializer, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v55 = alloca [32 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v55, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v55, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v55, i8 0, i64 32, i1 false)
  %t0 = sitofp i32 1 to double
  store double %t0, ptr %v55, align 8
  %t1 = getelementptr inbounds i8, ptr %v55, i64 8
  %t2 = sitofp i32 2 to double
  store double %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %v55, i64 16
  %t4 = sitofp i32 3 to double
  store double %t4, ptr %t3, align 8
  %t5 = getelementptr inbounds i8, ptr %v55, i64 24
  %t6 = sitofp i32 4 to double
  store double %t6, ptr %t5, align 8
  %t7 = load double, ptr @"?zero_vec2@@3Uvec2@@B", align 8
  %t8 = getelementptr inbounds i8, ptr @"?one_vec2@@3Uvec2@@B", i64 8
  %t9 = load double, ptr %t8, align 8
  %t10 = sitofp i32 10 to double
  %t11 = fmul double %t9, %t10
  %t12 = fadd double %t7, %t11
  %t13 = sext i32 0 to i64
  %t14 = mul i64 %t13, 8
  %t15 = getelementptr inbounds i8, ptr @"?one_vec2@@3Uvec2@@B", i64 %t14
  %t16 = load double, ptr %t15, align 8
  %t17 = sitofp i32 100 to double
  %t18 = fmul double %t16, %t17
  %t19 = fadd double %t12, %t18
  %t20 = getelementptr inbounds i8, ptr @"?identity@@3Uquat@@B", i64 24
  %t21 = load double, ptr %t20, align 8
  %t22 = sitofp i32 1000 to double
  %t23 = fmul double %t21, %t22
  %t24 = fadd double %t19, %t23
  %t25 = sext i32 3 to i64
  %t26 = mul i64 %t25, 8
  %t27 = getelementptr inbounds i8, ptr %v55, i64 %t26
  %t28 = load double, ptr %t27, align 8
  %t29 = sitofp i32 10000 to double
  %t30 = fmul double %t28, %t29
  %t31 = fadd double %t24, %t30
  %t32 = fptosi double %t31 to i32
  %t33 = getelementptr inbounds i8, ptr @"?split@@3Upair@@B", i64 6
  %t34 = load i16, ptr %t33, align 2
  %t35 = sext i16 %t34 to i32
  %t36 = mul nsw i32 %t35, 100000
  %t37 = add nsw i32 %t32, %t36
  %t38 = load i32, ptr @"?split@@3Upair@@B", align 4
  %t39 = add nsw i32 %t37, %t38
  ret i32 %t39
}

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  call void @"global.init.2"()
  call void @"global.init.3"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

