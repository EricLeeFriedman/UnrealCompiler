target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [20 x i8], align 4
  %v40 = alloca [16 x i8], align 8
  %v41 = alloca [32 x i8], align 8
  %t0 = sitofp i32 1 to double
  store double %t0, ptr %v40, align 8
  %t1 = getelementptr inbounds i8, ptr %v40, i64 8
  %t2 = sitofp i32 2 to double
  store double %t2, ptr %t1, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v41, i8 0, i64 32, i1 false)
  %t3 = getelementptr inbounds i8, ptr %v41, i64 16
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v41, ptr align 8 %v40, i64 16, i1 false)
  %t4 = call ptr @"??0OM@@QEAA@H@Z"(ptr %m0, i32 5)
  %t5 = getelementptr inbounds i8, ptr %v41, i64 16
  %t6 = getelementptr inbounds i8, ptr %m0, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t5, ptr align 4 %t6, i64 16, i1 false)
  %t7 = load double, ptr %v41, align 8
  %t8 = getelementptr inbounds i8, ptr %v41, i64 8
  %t9 = load double, ptr %t8, align 8
  %t10 = sitofp i32 10 to double
  %t11 = fmul double %t9, %t10
  %t12 = fadd double %t7, %t11
  %t13 = fptosi double %t12 to i32
  %t14 = getelementptr inbounds i8, ptr %v41, i64 16
  %t15 = sext i32 3 to i64
  %t16 = mul i64 %t15, 4
  %t17 = getelementptr inbounds i8, ptr %t14, i64 %t16
  %t18 = load i32, ptr %t17, align 4
  %t19 = mul nsw i32 %t18, 100
  %t20 = add nsw i32 %t13, %t19
  ret i32 %t20
}

define linkonce_odr dso_local ptr @"??0OM@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca i32, align 4
  %v34 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v32, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  store i32 9, ptr %t3, align 4
  store i32 0, ptr %v34, align 4
  br label %L1
L1:
  %t4 = load i32, ptr %v34, align 4
  %t5 = icmp slt i32 %t4, 4
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = load i32, ptr %v32, align 4
  %t7 = load i32, ptr %v34, align 4
  %t8 = add nsw i32 %t6, %t7
  %t9 = load ptr, ptr %this.addr, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 4
  %t11 = load i32, ptr %v34, align 4
  %t12 = sext i32 %t11 to i64
  %t13 = mul i64 %t12, 4
  %t14 = getelementptr inbounds i8, ptr %t10, i64 %t13
  store i32 %t8, ptr %t14, align 4
  br label %L3
L3:
  %t15 = load i32, ptr %v34, align 4
  %t16 = add nsw i32 %t15, 1
  store i32 %t16, ptr %v34, align 4
  br label %L1
L4:
  %t17 = load ptr, ptr %this.addr, align 8
  ret ptr %t17
}

$"??0OM@@QEAA@H@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

