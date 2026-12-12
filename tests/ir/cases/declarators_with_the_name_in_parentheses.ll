target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local float @"?f@@YAMHQEAUV@@@Z"(i32 %a0, ptr %a1) {
L0:
  %v15 = alloca i32, align 4
  %v16 = alloca ptr, align 8
  store i32 %a0, ptr %v15, align 4
  store ptr %a1, ptr %v16, align 8
  %t0 = load ptr, ptr %v16, align 8
  %t1 = load i32, ptr %v15, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 8
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  %t5 = load float, ptr %t4, align 4
  ret float %t5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v29 = alloca [3 x [8 x i8]], align 4
  %v30 = alloca [2 x [8 x i8]], align 4
  %v31 = alloca i32, align 4
  %v32 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v29, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v29, i8 0, i64 8, i1 false)
  %t0 = sitofp i32 1 to float
  store float %t0, ptr %v29, align 4
  %t1 = getelementptr inbounds i8, ptr %v29, i64 4
  %t2 = sitofp i32 2 to float
  store float %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %v29, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t3, i8 0, i64 8, i1 false)
  %t4 = sitofp i32 3 to float
  store float %t4, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %t3, i64 4
  %t6 = sitofp i32 4 to float
  store float %t6, ptr %t5, align 4
  %t7 = getelementptr inbounds i8, ptr %v29, i64 16
  call void @llvm.memset.p0.i64(ptr align 4 %t7, i8 0, i64 8, i1 false)
  %t8 = sitofp i32 5 to float
  store float %t8, ptr %t7, align 4
  %t9 = getelementptr inbounds i8, ptr %t7, i64 4
  %t10 = sitofp i32 6 to float
  store float %t10, ptr %t9, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v30, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v30, i8 0, i64 8, i1 false)
  %t11 = sitofp i32 7 to float
  store float %t11, ptr %v30, align 4
  %t12 = getelementptr inbounds i8, ptr %v30, i64 4
  %t13 = sitofp i32 8 to float
  store float %t13, ptr %t12, align 4
  %t14 = getelementptr inbounds i8, ptr %v30, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t14, i8 0, i64 8, i1 false)
  %t15 = sitofp i32 9 to float
  store float %t15, ptr %t14, align 4
  %t16 = getelementptr inbounds i8, ptr %t14, i64 4
  %t17 = sitofp i32 10 to float
  store float %t17, ptr %t16, align 4
  store i32 4, ptr %v31, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v32, i8 0, i64 4, i1 false)
  call void @"?go@D@@QEAAXXZ"(ptr %v32)
  %t18 = call float @"?f@@YAMHQEAUV@@@Z"(i32 1, ptr %v29)
  %t19 = fptosi float %t18 to i32
  %t20 = sext i32 1 to i64
  %t21 = mul i64 %t20, 8
  %t22 = getelementptr inbounds i8, ptr %v30, i64 %t21
  %t23 = load float, ptr %t22, align 4
  %t24 = fptosi float %t23 to i32
  %t25 = mul nsw i32 %t24, 10
  %t26 = add nsw i32 %t19, %t25
  %t27 = load i32, ptr %v31, align 4
  %t28 = mul nsw i32 %t27, 100
  %t29 = add nsw i32 %t26, %t28
  %t30 = load float, ptr %v32, align 4
  %t31 = fptosi float %t30 to i32
  %t32 = mul nsw i32 %t31, 1000
  %t33 = add nsw i32 %t29, %t32
  ret i32 %t33
}

define linkonce_odr dso_local void @"?go@D@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca [3 x [8 x i8]], align 4
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v27, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v27, i8 0, i64 8, i1 false)
  %t0 = sitofp i32 1 to float
  store float %t0, ptr %v27, align 4
  %t1 = getelementptr inbounds i8, ptr %v27, i64 4
  %t2 = sitofp i32 2 to float
  store float %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %v27, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t3, i8 0, i64 8, i1 false)
  %t4 = sitofp i32 3 to float
  store float %t4, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %t3, i64 4
  %t6 = sitofp i32 4 to float
  store float %t6, ptr %t5, align 4
  %t7 = getelementptr inbounds i8, ptr %v27, i64 16
  call void @llvm.memset.p0.i64(ptr align 4 %t7, i8 0, i64 8, i1 false)
  %t8 = sitofp i32 5 to float
  store float %t8, ptr %t7, align 4
  %t9 = getelementptr inbounds i8, ptr %t7, i64 4
  %t10 = sitofp i32 6 to float
  store float %t10, ptr %t9, align 4
  %t11 = load ptr, ptr %this.addr, align 8
  call void @"??$set@N@D@@QEAAXHQEAUV@@@Z"(ptr %t11, i32 1, ptr %v27)
  ret void
}

$"?go@D@@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"??$set@N@D@@QEAAXHQEAUV@@@Z"(ptr %this, i32 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca i32, align 4
  %v23 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v22, align 4
  store ptr %a1, ptr %v23, align 8
  %t0 = load ptr, ptr %v23, align 8
  %t1 = load i32, ptr %v22, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 8
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  %t5 = load float, ptr %t4, align 4
  %t6 = uitofp i64 8 to float
  %t7 = fadd float %t5, %t6
  %t8 = load ptr, ptr %this.addr, align 8
  store float %t7, ptr %t8, align 4
  ret void
}

$"??$set@N@D@@QEAAXHQEAUV@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

