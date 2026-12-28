target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Log@@3PAHA" = internal global [64 x i32] zeroinitializer, align 16

@"?N@@3HA" = internal global i32 0, align 4

define internal void @"global.init.0"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 4 @"?K1@@3UV@@B", i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 @"?K1@@3UV@@B", i8 0, i64 16, i1 false)
  %t0 = sitofp i32 1 to float
  %t1 = call float @"?twice@@YAMM@Z"(float %t0)
  store float %t1, ptr @"?K1@@3UV@@B", align 4
  %t2 = getelementptr inbounds i8, ptr @"?K1@@3UV@@B", i64 4
  %t3 = sitofp i32 2 to float
  store float %t3, ptr %t2, align 4
  %t4 = getelementptr inbounds i8, ptr @"?K1@@3UV@@B", i64 8
  %t5 = sitofp i32 3 to float
  store float %t5, ptr %t4, align 4
  %t6 = getelementptr inbounds i8, ptr @"?K1@@3UV@@B", i64 12
  %t7 = sitofp i32 4 to float
  store float %t7, ptr %t6, align 4
  ret void
}

$"?K1@@3UV@@B" = comdat any

@"?K1@@3UV@@B" = weak_odr dso_local global [16 x i8] zeroinitializer, comdat, align 4

$"?K2@@3UV@@B" = comdat any

@"?K2@@3UV@@B" = weak_odr dso_local constant [16 x i8] c"\00\00\80?\00\00\00@\00\00@@\00\00\80@", comdat, align 4

define internal void @"global.init.1"() {
L0:
  %t0 = sitofp i32 21 to float
  %t1 = call float @"?twice@@YAMM@Z"(float %t0)
  %t2 = fptosi float %t1 to i32
  store i32 %t2, ptr @"?Counter@@3HA", align 4
  ret void
}

$"?Counter@@3HA" = comdat any

@"?Counter@@3HA" = weak_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = sext i32 0 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"?K1@@3UV@@B", i64 %t1
  %t3 = load float, ptr %t2, align 4
  %t4 = fptosi float %t3 to i32
  call void @"?put@@YAXH@Z"(i32 %t4)
  %t5 = sext i32 3 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr @"?K1@@3UV@@B", i64 %t6
  %t8 = load float, ptr %t7, align 4
  %t9 = fptosi float %t8 to i32
  call void @"?put@@YAXH@Z"(i32 %t9)
  %t10 = sext i32 1 to i64
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr @"?K2@@3UV@@B", i64 %t11
  %t13 = load float, ptr %t12, align 4
  %t14 = fptosi float %t13 to i32
  call void @"?put@@YAXH@Z"(i32 %t14)
  %t15 = load i32, ptr @"?Counter@@3HA", align 4
  call void @"?put@@YAXH@Z"(i32 %t15)
  %t16 = call i32 @"?digest@@YAHXZ"()
  ret i32 %t16
}

define linkonce_odr dso_local float @"?twice@@YAMM@Z"(float %a0) comdat {
L0:
  %v21 = alloca float, align 4
  store float %a0, ptr %v21, align 4
  %t0 = load float, ptr %v21, align 4
  %t1 = sitofp i32 2 to float
  %t2 = fmul float %t0, %t1
  ret float %t2
}

$"?twice@@YAMM@Z" = comdat any

define internal void @"?put@@YAXH@Z"(i32 %a0) {
L0:
  %v13 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  %t0 = load i32, ptr @"?N@@3HA", align 4
  %t1 = icmp slt i32 %t0, 64
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %v13, align 4
  %t3 = load i32, ptr @"?N@@3HA", align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?N@@3HA", align 4
  %t5 = sext i32 %t3 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr @"?Log@@3PAHA", i64 %t6
  store i32 %t2, ptr %t7, align 4
  br label %L2
L2:
  ret void
}

define internal i32 @"?digest@@YAHXZ"() {
L0:
  %v16 = alloca i32, align 4
  %v17 = alloca i32, align 4
  store i32 0, ptr %v16, align 4
  store i32 0, ptr %v17, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v17, align 4
  %t1 = load i32, ptr @"?N@@3HA", align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load i32, ptr %v16, align 4
  %t4 = mul nsw i32 %t3, 31
  %t5 = load i32, ptr %v17, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr @"?Log@@3PAHA", i64 %t7
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t4, %t9
  store i32 %t10, ptr %v16, align 4
  br label %L3
L3:
  %t11 = load i32, ptr %v17, align 4
  %t12 = add nsw i32 %t11, 1
  store i32 %t12, ptr %v17, align 4
  br label %L1
L4:
  %t13 = load i32, ptr %v16, align 4
  %t14 = load i32, ptr @"?N@@3HA", align 4
  %t15 = xor i32 %t13, %t14
  ret i32 %t15
}

@llvm.global_ctors = appending global [2 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.0", ptr @"?K1@@3UV@@B" }, { i32, ptr, ptr } { i32 65535, ptr @"global.init.1", ptr @"?Counter@@3HA" }]

@llvm.used = appending global [2 x ptr] [ptr @"?K1@@3UV@@B", ptr @"?Counter@@3HA"], section "llvm.metadata"

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

