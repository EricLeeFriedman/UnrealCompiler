target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v47 = alloca ptr, align 8
  %v49 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v47, align 8
  store i32 %a0, ptr %v49, align 4
  %t0 = load i32, ptr %v49, align 4
  %t1 = load ptr, ptr %v47, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define internal i32 @"lambda.1"(ptr %closure, float %a0) {
L0:
  %v47 = alloca ptr, align 8
  %v50 = alloca float, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v47, align 8
  store float %a0, ptr %v50, align 4
  %t0 = load float, ptr %v50, align 4
  %t1 = sitofp i32 2 to float
  %t2 = fmul float %t0, %t1
  %t3 = fptosi float %t2 to i32
  %t4 = load ptr, ptr %v47, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define internal i32 @"lambda.2"(ptr %closure, ptr %a0) {
L0:
  %v52 = alloca ptr, align 8
  store ptr %a0, ptr %v52, align 8
  ret i32 40
}

define internal i32 @"lambda.3"(ptr %closure, i8 %a0) {
L0:
  %v47 = alloca ptr, align 8
  %v54 = alloca i8, align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v47, align 8
  store i8 %a0, ptr %v54, align 1
  %t0 = load ptr, ptr %v47, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 1000
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [4 x i8], align 4
  %v47 = alloca i32, align 4
  %v48 = alloca [8 x i8], align 4
  %v51 = alloca [8 x i8], align 4
  %v53 = alloca [16 x i8], align 4
  %v55 = alloca [12 x i8], align 4
  store i32 5, ptr %v47, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v48, i8 0, i64 8, i1 false)
  %t0 = load i32, ptr %v47, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v48, ptr align 1 %m0, i64 4, i1 false)
  %t1 = getelementptr inbounds i8, ptr %v48, i64 4
  %t2 = load i32, ptr %v47, align 4
  store i32 %t2, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t1, ptr align 1 %m1, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v51, i8 0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v51, ptr align 4 %v48, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v53, i8 0, i64 16, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v53, ptr align 4 %v51, i64 8, i1 false)
  %t3 = getelementptr inbounds i8, ptr %v53, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t3, i8 0, i64 4, i1 false)
  store i32 9, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %v53, i64 12
  %t5 = load i32, ptr %v47, align 4
  store i32 %t5, ptr %m3, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t4, ptr align 1 %m3, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v55, i8 0, i64 12, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v55, ptr align 4 %v51, i64 8, i1 false)
  %t6 = getelementptr inbounds i8, ptr %v55, i64 8
  store i32 3, ptr %t6, align 4
  %t7 = getelementptr inbounds i8, ptr %v48, i64 4
  %t8 = call i32 @"lambda.1"(ptr %t7, float 0x4000000000000000)
  %t9 = call i32 @"lambda.0"(ptr %v48, i32 2)
  %t10 = mul nsw i32 %t9, 10
  %t11 = add nsw i32 %t8, %t10
  %t12 = getelementptr inbounds i8, ptr %v51, i64 4
  %t13 = call i32 @"lambda.1"(ptr %t12, float 0x4000000000000000)
  %t14 = mul nsw i32 %t13, 100
  %t15 = add nsw i32 %t11, %t14
  %t16 = call i32 @"lambda.0"(ptr %v51, i32 3)
  %t17 = mul nsw i32 %t16, 7
  %t18 = add nsw i32 %t15, %t17
  %t19 = call i32 @"lambda.2"(ptr %v51, ptr null)
  %t20 = add nsw i32 %t18, %t19
  %t21 = getelementptr inbounds i8, ptr %v53, i64 8
  %t22 = call i32 @"??ROwn@@QEBAHPEBD@Z"(ptr %t21, ptr @.str.0)
  %t23 = mul nsw i32 %t22, 3
  %t24 = add nsw i32 %t20, %t23
  %t25 = getelementptr inbounds i8, ptr %v53, i64 8
  %t26 = call i32 @"??ROwn@@QEBAHHH@Z"(ptr %t25, i32 1, i32 2)
  %t27 = mul nsw i32 %t26, 11
  %t28 = add nsw i32 %t24, %t27
  %t29 = getelementptr inbounds i8, ptr %v53, i64 12
  %t30 = call i32 @"lambda.3"(ptr %t29, i8 99)
  %t31 = add nsw i32 %t28, %t30
  %t32 = getelementptr inbounds i8, ptr %v53, i64 4
  %t33 = call i32 @"lambda.1"(ptr %t32, float 0x4000000000000000)
  %t34 = mul nsw i32 %t33, 13
  %t35 = add nsw i32 %t31, %t34
  %t36 = getelementptr inbounds i8, ptr %v55, i64 4
  %t37 = call i32 @"lambda.1"(ptr %t36, float 0x4000000000000000)
  %t38 = mul nsw i32 %t37, 17
  %t39 = add nsw i32 %t35, %t38
  %t40 = call i32 @"lambda.0"(ptr %v55, i32 4)
  %t41 = add nsw i32 %t39, %t40
  ret i32 %t41
}

define linkonce_odr dso_local i32 @"??ROwn@@QEBAHPEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v36, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??ROwn@@QEBAHPEBD@Z" = comdat any

define linkonce_odr dso_local i32 @"??ROwn@@QEBAHHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca i32, align 4
  %v39 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v38, align 4
  store i32 %a1, ptr %v39, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

$"??ROwn@@QEBAHHH@Z" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"x\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

