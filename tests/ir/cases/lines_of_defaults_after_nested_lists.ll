target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?of@@YAHAEBUOne@@@Z"(ptr %a0) {
L0:
  %v38 = alloca ptr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %v38, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define dso_local i64 @"?returned@@YA?AUOne@@XZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  %t0 = call ptr @"??0A@@QEAA@H@Z"(ptr %m0, i32 0)
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 21, ptr %t1, align 4
  %t2 = load i64, ptr %m0, align 4
  ret i64 %t2
}

define dso_local i32 @"?locals@@YAHXZ"() {
L0:
  %v42 = alloca [12 x i8], align 4
  %v43 = alloca [12 x i8], align 4
  %v44 = alloca [8 x i8], align 4
  %v45 = alloca [8 x i8], align 4
  %v46 = alloca [8 x i8], align 4
  %v47 = alloca ptr, align 8
  %v48 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v42, i8 0, i64 12, i1 false)
  %t0 = call ptr @"??0A@@QEAA@H@Z"(ptr %v42, i32 0)
  %t1 = getelementptr inbounds i8, ptr %v42, i64 4
  %t2 = call ptr @"??0A@@QEAA@H@Z"(ptr %t1, i32 0)
  %t3 = getelementptr inbounds i8, ptr %v42, i64 8
  store i32 24, ptr %t3, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v43, i8 0, i64 12, i1 false)
  %t4 = call ptr @"??0A@@QEAA@H@Z"(ptr %v43, i32 0)
  %t5 = getelementptr inbounds i8, ptr %v43, i64 4
  %t6 = call ptr @"??0A@@QEAA@H@Z"(ptr %t5, i32 0)
  %t7 = getelementptr inbounds i8, ptr %v43, i64 8
  store i32 26, ptr %t7, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v44, i8 0, i64 8, i1 false)
  %t8 = call ptr @"??0A@@QEAA@H@Z"(ptr %v44, i32 0)
  %t9 = getelementptr inbounds i8, ptr %v44, i64 4
  store i32 28, ptr %t9, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v45, i8 0, i64 8, i1 false)
  %t10 = call ptr @"??0A@@QEAA@H@Z"(ptr %v45, i32 1)
  %t11 = getelementptr inbounds i8, ptr %v45, i64 4
  store i32 30, ptr %t11, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v46, i8 0, i64 8, i1 false)
  %t12 = call ptr @"??0A@@QEAA@H@Z"(ptr %v46, i32 0)
  %t13 = getelementptr inbounds i8, ptr %v46, i64 4
  store i32 32, ptr %t13, align 4
  %t14 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 8)
  call void @llvm.memset.p0.i64(ptr align 4 %t14, i8 0, i64 8, i1 false)
  %t15 = call ptr @"??0A@@QEAA@H@Z"(ptr %t14, i32 0)
  %t16 = getelementptr inbounds i8, ptr %t14, i64 4
  store i32 34, ptr %t16, align 4
  store ptr %t14, ptr %v47, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v48, i8 0, i64 8, i1 false)
  %t17 = call ptr @"??0A@@QEAA@H@Z"(ptr %v48, i32 0)
  %t18 = getelementptr inbounds i8, ptr %v48, i64 4
  store i32 5, ptr %t18, align 4
  %t19 = getelementptr inbounds i8, ptr %v42, i64 8
  %t20 = load i32, ptr %t19, align 4
  %t21 = getelementptr inbounds i8, ptr %v43, i64 8
  %t22 = load i32, ptr %t21, align 4
  %t23 = mul nsw i32 3, %t22
  %t24 = add nsw i32 %t20, %t23
  %t25 = getelementptr inbounds i8, ptr %v44, i64 4
  %t26 = load i32, ptr %t25, align 4
  %t27 = mul nsw i32 5, %t26
  %t28 = add nsw i32 %t24, %t27
  %t29 = getelementptr inbounds i8, ptr %v45, i64 4
  %t30 = load i32, ptr %t29, align 4
  %t31 = mul nsw i32 7, %t30
  %t32 = add nsw i32 %t28, %t31
  %t33 = getelementptr inbounds i8, ptr %v46, i64 4
  %t34 = load i32, ptr %t33, align 4
  %t35 = mul nsw i32 11, %t34
  %t36 = add nsw i32 %t32, %t35
  %t37 = load ptr, ptr %v47, align 8
  %t38 = getelementptr inbounds i8, ptr %t37, i64 4
  %t39 = load i32, ptr %t38, align 4
  %t40 = mul nsw i32 13, %t39
  %t41 = add nsw i32 %t36, %t40
  %t42 = getelementptr inbounds i8, ptr %v48, i64 4
  %t43 = load i32, ptr %t42, align 4
  %t44 = mul nsw i32 17, %t43
  %t45 = add nsw i32 %t41, %t44
  ret i32 %t45
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v54 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v54, align 8
  %t0 = load ptr, ptr %v54, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define dso_local i32 @"?nested@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %v50 = alloca [12 x i8], align 4
  %v51 = alloca [12 x i8], align 4
  %v52 = alloca [2 x [8 x i8]], align 4
  %v53 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v50, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v50, i8 0, i64 8, i1 false)
  %t0 = call ptr @"??0A@@QEAA@H@Z"(ptr %v50, i32 0)
  %t1 = getelementptr inbounds i8, ptr %v50, i64 4
  store i32 40, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v50, i64 8
  store i32 41, ptr %t2, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v51, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v51, i8 0, i64 8, i1 false)
  %t3 = call ptr @"??0A@@QEAA@H@Z"(ptr %v51, i32 0)
  %t4 = getelementptr inbounds i8, ptr %v51, i64 4
  store i32 43, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %v51, i64 8
  store i32 44, ptr %t5, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v52, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v52, i8 0, i64 8, i1 false)
  %t6 = call ptr @"??0A@@QEAA@H@Z"(ptr %v52, i32 0)
  %t7 = getelementptr inbounds i8, ptr %v52, i64 4
  store i32 46, ptr %t7, align 4
  %t8 = getelementptr inbounds i8, ptr %v52, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t8, i8 0, i64 8, i1 false)
  %t9 = call ptr @"??0A@@QEAA@H@Z"(ptr %t8, i32 0)
  %t10 = getelementptr inbounds i8, ptr %t8, i64 4
  store i32 47, ptr %t10, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  %t11 = call ptr @"??0A@@QEAA@H@Z"(ptr %m0, i32 0)
  %t12 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 49, ptr %t12, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v53, ptr align 4 %m0, i64 8, i1 false)
  %t13 = getelementptr inbounds i8, ptr %v50, i64 8
  %t14 = load i32, ptr %t13, align 4
  %t15 = getelementptr inbounds i8, ptr %v50, i64 4
  %t16 = load i32, ptr %t15, align 4
  %t17 = mul nsw i32 3, %t16
  %t18 = add nsw i32 %t14, %t17
  %t19 = getelementptr inbounds i8, ptr %v51, i64 8
  %t20 = load i32, ptr %t19, align 4
  %t21 = mul nsw i32 5, %t20
  %t22 = add nsw i32 %t18, %t21
  %t23 = getelementptr inbounds i8, ptr %v51, i64 4
  %t24 = load i32, ptr %t23, align 4
  %t25 = mul nsw i32 7, %t24
  %t26 = add nsw i32 %t22, %t25
  %t27 = sext i32 0 to i64
  %t28 = mul i64 %t27, 8
  %t29 = getelementptr inbounds i8, ptr %v52, i64 %t28
  %t30 = getelementptr inbounds i8, ptr %t29, i64 4
  %t31 = load i32, ptr %t30, align 4
  %t32 = mul nsw i32 11, %t31
  %t33 = add nsw i32 %t26, %t32
  %t34 = sext i32 1 to i64
  %t35 = mul i64 %t34, 8
  %t36 = getelementptr inbounds i8, ptr %v52, i64 %t35
  %t37 = getelementptr inbounds i8, ptr %t36, i64 4
  %t38 = load i32, ptr %t37, align 4
  %t39 = mul nsw i32 13, %t38
  %t40 = add nsw i32 %t33, %t39
  %t41 = call i32 @"lambda.0"(ptr %v53)
  %t42 = mul nsw i32 17, %t41
  %t43 = add nsw i32 %t40, %t42
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  %t44 = call ptr @"??0A@@QEAA@H@Z"(ptr %m1, i32 0)
  %t45 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 51, ptr %t45, align 4
  %t46 = call i32 @"?of@@YAHAEBUOne@@@Z"(ptr %m1)
  %t47 = mul nsw i32 19, %t46
  %t48 = add nsw i32 %t43, %t47
  ret i32 %t48
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %v56 = alloca [16 x i8], align 4
  %v57 = alloca [16 x i8], align 4
  %v58 = alloca [16 x i8], align 4
  %t0 = call ptr @"??0Members@@QEAA@XZ"(ptr %v56)
  %t1 = call ptr @"??0Members@@QEAA@H@Z"(ptr %v57, i32 1)
  %t2 = call ptr @"??0Members@@QEAA@J@Z"(ptr %v58, i32 1)
  %t3 = call i32 @"?locals@@YAHXZ"()
  %t4 = call i32 @"?nested@@YAHXZ"()
  %t5 = mul nsw i32 1000, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = getelementptr inbounds i8, ptr %v56, i64 4
  %t8 = load i32, ptr %t7, align 4
  %t9 = getelementptr inbounds i8, ptr %v56, i64 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 4
  %t11 = load i32, ptr %t10, align 4
  %t12 = mul nsw i32 3, %t11
  %t13 = add nsw i32 %t8, %t12
  %t14 = getelementptr inbounds i8, ptr %v57, i64 4
  %t15 = load i32, ptr %t14, align 4
  %t16 = mul nsw i32 5, %t15
  %t17 = add nsw i32 %t13, %t16
  %t18 = getelementptr inbounds i8, ptr %v57, i64 8
  %t19 = getelementptr inbounds i8, ptr %t18, i64 4
  %t20 = load i32, ptr %t19, align 4
  %t21 = mul nsw i32 7, %t20
  %t22 = add nsw i32 %t17, %t21
  %t23 = getelementptr inbounds i8, ptr %v58, i64 4
  %t24 = load i32, ptr %t23, align 4
  %t25 = mul nsw i32 11, %t24
  %t26 = add nsw i32 %t22, %t25
  %t27 = getelementptr inbounds i8, ptr %v58, i64 8
  %t28 = getelementptr inbounds i8, ptr %t27, i64 4
  %t29 = load i32, ptr %t28, align 4
  %t30 = mul nsw i32 13, %t29
  %t31 = add nsw i32 %t26, %t30
  %t32 = mul nsw i32 100000, %t31
  %t33 = add nsw i32 %t6, %t32
  %t34 = call i64 @"?returned@@YA?AUOne@@XZ"()
  store i64 %t34, ptr %m0, align 4
  %t35 = getelementptr inbounds i8, ptr %m0, i64 4
  %t36 = load i32, ptr %t35, align 4
  %t37 = add nsw i32 %t33, %t36
  ret i32 %t37
}

define linkonce_odr dso_local ptr @"??0A@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v14, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0A@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Members@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  %t2 = call ptr @"??0A@@QEAA@H@Z"(ptr %t1, i32 0)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 12, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t4, i8 0, i64 8, i1 false)
  %t5 = call ptr @"??0A@@QEAA@H@Z"(ptr %t4, i32 0)
  %t6 = getelementptr inbounds i8, ptr %t4, i64 4
  store i32 11, ptr %t6, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0Members@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Members@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v34, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  %t2 = call ptr @"??0A@@QEAA@H@Z"(ptr %t1, i32 0)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 2, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t4, i8 0, i64 8, i1 false)
  %t5 = call ptr @"??0A@@QEAA@H@Z"(ptr %t4, i32 0)
  %t6 = getelementptr inbounds i8, ptr %t4, i64 4
  store i32 15, ptr %t6, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0Members@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Members@@QEAA@J@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v36, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  %t2 = call ptr @"??0A@@QEAA@H@Z"(ptr %t1, i32 0)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 17, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t4, i8 0, i64 8, i1 false)
  %t5 = call ptr @"??0A@@QEAA@H@Z"(ptr %t4, i32 0)
  %t6 = getelementptr inbounds i8, ptr %t4, i64 4
  store i32 16, ptr %t6, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0Members@@QEAA@J@Z" = comdat any

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

