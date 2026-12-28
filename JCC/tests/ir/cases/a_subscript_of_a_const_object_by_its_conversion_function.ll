target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v43 = alloca i32, align 4
  store i32 7, ptr %v43, align 4
  %t0 = call i32 @"?t0@n0@@YAHXZ"()
  %t1 = load i32, ptr %v43, align 4
  %t2 = call i32 @"?add@@YAIIH@Z"(i32 %t1, i32 %t0)
  store i32 %t2, ptr %v43, align 4
  %t3 = call i32 @"?t1@n0@@YAHXZ"()
  %t4 = load i32, ptr %v43, align 4
  %t5 = call i32 @"?add@@YAIIH@Z"(i32 %t4, i32 %t3)
  store i32 %t5, ptr %v43, align 4
  %t6 = call i32 @"?t2@n0@@YAHXZ"()
  %t7 = load i32, ptr %v43, align 4
  %t8 = call i32 @"?add@@YAIIH@Z"(i32 %t7, i32 %t6)
  store i32 %t8, ptr %v43, align 4
  %t9 = load i32, ptr %v43, align 4
  %t10 = and i32 %t9, 2147483647
  ret i32 %t10
}

define internal i32 @"?t0@n0@@YAHXZ"() {
L0:
  %v28 = alloca [16 x i8], align 4
  %v29 = alloca [16 x i8], align 4
  %v30 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v28, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v28, i8 0, i64 16, i1 false)
  %t0 = sitofp i32 1 to float
  store float %t0, ptr %v28, align 4
  %t1 = getelementptr inbounds i8, ptr %v28, i64 4
  %t2 = sitofp i32 2 to float
  store float %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %v28, i64 8
  %t4 = sitofp i32 3 to float
  store float %t4, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %v28, i64 12
  %t6 = sitofp i32 4 to float
  store float %t6, ptr %t5, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v29, ptr align 4 %v28, i64 16, i1 false)
  store ptr %v28, ptr %v30, align 8
  %t7 = call ptr @"??AV@n0@@QEAAAEAMH@Z"(ptr %v28, i32 0)
  %t8 = load float, ptr %t7, align 4
  %t9 = sitofp i32 1000 to float
  %t10 = fmul float %t8, %t9
  %t11 = call ptr @"??BV@n0@@QEBAPEBMXZ"(ptr %v29)
  %t12 = sext i32 0 to i64
  %t13 = mul i64 %t12, 4
  %t14 = getelementptr inbounds i8, ptr %t11, i64 %t13
  %t15 = load float, ptr %t14, align 4
  %t16 = sitofp i32 100 to float
  %t17 = fmul float %t15, %t16
  %t18 = fadd float %t10, %t17
  %t19 = load ptr, ptr %v30, align 8
  %t20 = call ptr @"??BV@n0@@QEBAPEBMXZ"(ptr %t19)
  %t21 = sext i32 1 to i64
  %t22 = mul i64 %t21, 4
  %t23 = getelementptr inbounds i8, ptr %t20, i64 %t22
  %t24 = load float, ptr %t23, align 4
  %t25 = sitofp i32 10 to float
  %t26 = fmul float %t24, %t25
  %t27 = fadd float %t18, %t26
  %t28 = call ptr @"??BV@n0@@QEBAPEBMXZ"(ptr %v29)
  %t29 = load float, ptr %t28, align 4
  %t30 = fadd float %t27, %t29
  %t31 = fptosi float %t30 to i32
  ret i32 %t31
}

define internal i32 @"?add@@YAIIH@Z"(i32 %a0, i32 %a1) {
L0:
  %v39 = alloca i32, align 4
  %v40 = alloca i32, align 4
  store i32 %a0, ptr %v39, align 4
  store i32 %a1, ptr %v40, align 4
  %t0 = load i32, ptr %v39, align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v40, align 4
  %t3 = add i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?t1@n0@@YAHXZ"() {
L0:
  %v32 = alloca [12 x i8], align 4
  %v33 = alloca [12 x i8], align 4
  %v34 = alloca [12 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v32, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v32, i8 0, i64 12, i1 false)
  store i32 5, ptr %v32, align 4
  %t0 = getelementptr inbounds i8, ptr %v32, i64 4
  store i32 6, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v32, i64 8
  store i32 7, ptr %t1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v33, ptr align 4 %v32, i64 12, i1 false)
  %t2 = call ptr @"??BP@n0@@QEBAPEAHXZ"(ptr %v33)
  %t3 = sext i32 1 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %t2, i64 %t4
  store i32 9, ptr %t5, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v34, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v34, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v34, i8 0, i64 12, i1 false)
  store i32 1, ptr %v34, align 4
  %t6 = getelementptr inbounds i8, ptr %v34, i64 4
  store i32 2, ptr %t6, align 4
  %t7 = getelementptr inbounds i8, ptr %v34, i64 8
  store i32 3, ptr %t7, align 4
  %t8 = call ptr @"??AP@n0@@QEAAAEAHH@Z"(ptr %v32, i32 1)
  %t9 = load i32, ptr %t8, align 4
  %t10 = mul nsw i32 %t9, 100
  %t11 = call ptr @"??BP@n0@@QEBAPEAHXZ"(ptr %v33)
  %t12 = sext i32 1 to i64
  %t13 = mul i64 %t12, 4
  %t14 = getelementptr inbounds i8, ptr %t11, i64 %t13
  %t15 = load i32, ptr %t14, align 4
  %t16 = mul nsw i32 %t15, 10
  %t17 = add nsw i32 %t10, %t16
  %t18 = call ptr @"??BP@n0@@QEBAPEAHXZ"(ptr %v34)
  %t19 = sext i32 0 to i64
  %t20 = mul i64 %t19, 4
  %t21 = getelementptr inbounds i8, ptr %t18, i64 %t20
  %t22 = load i32, ptr %t21, align 4
  %t23 = add nsw i32 %t17, %t22
  ret i32 %t23
}

define internal i32 @"?t2@n0@@YAHXZ"() {
L0:
  %v36 = alloca [16 x i8], align 4
  %v37 = alloca i32, align 4
  %v38 = alloca i64, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v36, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v36, i8 0, i64 16, i1 false)
  %t0 = sitofp i32 1 to float
  store float %t0, ptr %v36, align 4
  %t1 = getelementptr inbounds i8, ptr %v36, i64 4
  %t2 = sitofp i32 2 to float
  store float %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %v36, i64 8
  %t4 = sitofp i32 3 to float
  store float %t4, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %v36, i64 12
  %t6 = sitofp i32 4 to float
  store float %t6, ptr %t5, align 4
  store i32 1, ptr %v37, align 4
  %t7 = sext i32 2 to i64
  store i64 %t7, ptr %v38, align 8
  %t8 = call ptr @"??BV@n0@@QEBAPEBMXZ"(ptr %v36)
  %t9 = load i32, ptr %v37, align 4
  %t10 = zext i32 %t9 to i64
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr %t8, i64 %t11
  %t13 = load float, ptr %t12, align 4
  %t14 = sitofp i32 10 to float
  %t15 = fmul float %t13, %t14
  %t16 = call ptr @"??BV@n0@@QEBAPEBMXZ"(ptr %v36)
  %t17 = load i64, ptr %v38, align 8
  %t18 = mul i64 %t17, 4
  %t19 = getelementptr inbounds i8, ptr %t16, i64 %t18
  %t20 = load float, ptr %t19, align 4
  %t21 = fadd float %t15, %t20
  %t22 = fptosi float %t21 to i32
  ret i32 %t22
}

define linkonce_odr dso_local ptr @"??AV@n0@@QEAAAEAMH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v17, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v17, align 4
  %t2 = sub nsw i32 3, %t1
  %t3 = sext i32 %t2 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %t0, i64 %t4
  ret ptr %t5
}

$"??AV@n0@@QEAAAEAMH@Z" = comdat any

define linkonce_odr dso_local ptr @"??BV@n0@@QEBAPEBMXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  ret ptr %t3
}

$"??BV@n0@@QEBAPEBMXZ" = comdat any

define linkonce_odr dso_local ptr @"??BP@n0@@QEBAPEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  ret ptr %t3
}

$"??BP@n0@@QEBAPEAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??AP@n0@@QEAAAEAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v22, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v22, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  ret ptr %t4
}

$"??AP@n0@@QEAAAEAHH@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

