target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v39 = alloca [12 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v39, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v39, i8 0, i64 12, i1 false)
  store float 0x3FF0000000000000, ptr %v39, align 4
  %t0 = getelementptr inbounds i8, ptr %v39, i64 4
  store float 0x4000000000000000, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v39, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = call i32 @"?Run@Owner@@QEAAHXZ"(ptr %v39)
  ret i32 %t2
}

define internal i32 @"lambda.1"(ptr %closure, float %a0) {
L0:
  %v35 = alloca float, align 4
  store float %a0, ptr %v35, align 4
  %t0 = load float, ptr %v35, align 4
  %t1 = sitofp i32 10 to float
  %t2 = fmul float %t0, %t1
  %t3 = fptosi float %t2 to i32
  ret i32 %t3
}

define internal void @"lambda.2"(ptr %closure, i1 zeroext %a0, i32 %a1, ptr %a2, ptr %a3, ptr %a4) {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  %v29 = alloca i8, align 1
  %v30 = alloca i32, align 4
  %v31 = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v26, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 8
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v29, align 1
  store i32 %a1, ptr %v30, align 4
  store ptr %a2, ptr %v31, align 8
  store ptr %a3, ptr %v32, align 8
  store ptr %a4, ptr %v33, align 8
  %t1 = load i8, ptr %v29, align 1
  %t2 = trunc i8 %t1 to i1
  %t3 = xor i1 %t2, true
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = load ptr, ptr %v31, align 8
  %t5 = load float, ptr %t4, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = load i32, ptr %v30, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = getelementptr inbounds i8, ptr %t6, i64 %t8
  store float %t5, ptr %t9, align 4
  br label %L2
L2:
  %t10 = load ptr, ptr %v33, align 8
  %t11 = load ptr, ptr %this.addr, align 8
  %t12 = load i32, ptr %v30, align 4
  %t13 = sext i32 %t12 to i64
  %t14 = getelementptr inbounds i8, ptr %t11, i64 %t13
  %t15 = load float, ptr %t14, align 4
  %t16 = call i32 @"lambda.1"(ptr %t10, float %t15)
  %t17 = load ptr, ptr %v32, align 8
  %t18 = getelementptr inbounds i8, ptr %t17, i64 8
  %t19 = load i32, ptr %t18, align 4
  %t20 = add nsw i32 %t16, %t19
  %t21 = load ptr, ptr %v26, align 8
  %t22 = load i32, ptr %t21, align 4
  %t23 = add nsw i32 %t22, %t20
  store i32 %t23, ptr %t21, align 4
  ret void
}

define internal i32 @"lambda.3"(ptr %closure, i32 %a0) {
L0:
  %v37 = alloca i32, align 4
  store i32 %a0, ptr %v37, align 4
  %t0 = load i32, ptr %v37, align 4
  %t1 = mul nsw i32 %t0, 100
  ret i32 %t1
}

define internal void @"lambda.4"(ptr %closure, i1 zeroext %a0, i32 %a1, ptr %a2, ptr %a3, ptr %a4) {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  %v29 = alloca i8, align 1
  %v30 = alloca i32, align 4
  %v31 = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v26, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 8
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v29, align 1
  store i32 %a1, ptr %v30, align 4
  store ptr %a2, ptr %v31, align 8
  store ptr %a3, ptr %v32, align 8
  store ptr %a4, ptr %v33, align 8
  %t1 = load i8, ptr %v29, align 1
  %t2 = trunc i8 %t1 to i1
  %t3 = xor i1 %t2, true
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = load ptr, ptr %v31, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = load i32, ptr %v30, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = getelementptr inbounds i8, ptr %t6, i64 %t8
  store i32 %t5, ptr %t9, align 4
  br label %L2
L2:
  %t10 = load ptr, ptr %v33, align 8
  %t11 = load ptr, ptr %this.addr, align 8
  %t12 = load i32, ptr %v30, align 4
  %t13 = sext i32 %t12 to i64
  %t14 = getelementptr inbounds i8, ptr %t11, i64 %t13
  %t15 = load i32, ptr %t14, align 4
  %t16 = call i32 @"lambda.3"(ptr %t10, i32 %t15)
  %t17 = load ptr, ptr %v32, align 8
  %t18 = getelementptr inbounds i8, ptr %t17, i64 8
  %t19 = load i32, ptr %t18, align 4
  %t20 = add nsw i32 %t16, %t19
  %t21 = load ptr, ptr %v26, align 8
  %t22 = load i32, ptr %t21, align 4
  %t23 = add nsw i32 %t22, %t20
  store i32 %t23, ptr %t21, align 4
  ret void
}

define linkonce_odr dso_local i32 @"?Run@Owner@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [16 x i8], align 8
  %m6 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v26 = alloca i32, align 4
  %v27 = alloca [16 x i8], align 8
  %v34 = alloca [1 x i8], align 1
  %v36 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 0, ptr %v26, align 4
  store ptr %v26, ptr %m0, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %t0, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v27, ptr align 8 %m0, i64 16, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v34, ptr align 1 %m1, i64 1, i1 false)
  store i32 4, ptr %v36, align 4
  store float 0x4004000000000000, ptr %m2, align 4
  %t2 = call ptr @"??0Names@@QEAA@AEBH@Z"(ptr %m3, ptr %v36)
  call void @"lambda.2"(ptr %v27, i1 zeroext false, i32 0, ptr %m2, ptr %m3, ptr %v34)
  store i32 7, ptr %m4, align 4
  %t3 = call ptr @"??0Names@@QEAA@AEBH@Z"(ptr %m5, ptr %v36)
  call void @"lambda.4"(ptr %v27, i1 zeroext true, i32 8, ptr %m4, ptr %m5, ptr %m6)
  %t4 = load i32, ptr %v26, align 4
  ret i32 %t4
}

$"?Run@Owner@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0Names@@QEAA@AEBH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v20, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 1, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Names@@QEAA@AEBH@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

