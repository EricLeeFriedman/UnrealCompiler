target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal zeroext i1 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [16 x i8], align 8
  %v64 = alloca ptr, align 8
  %v66 = alloca i32, align 4
  %v68 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v64, align 8
  store i32 %a0, ptr %v66, align 4
  %t0 = load i32, ptr %v66, align 4
  store i32 %t0, ptr %v68, align 4
  %t1 = load ptr, ptr %v64, align 8
  store ptr %t1, ptr %m0, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  %t3 = load i32, ptr %v68, align 4
  store i32 %t3, ptr %t2, align 4
  %t4 = call zeroext i1 @"??$Apply@HV<lambda_2_8d2e32824d274ce3>@?1??run@@YAHXZ@@@YA_NH$$QEAV<lambda_2_8d2e32824d274ce3>@?1??run@@YAHXZ@@Z"(i32 2, ptr %m0)
  ret i1 %t4
}

define internal zeroext i1 @"lambda.3"(ptr %closure, double %a0) {
L0:
  %m0 = alloca [16 x i8], align 8
  %v64 = alloca ptr, align 8
  %v66 = alloca double, align 8
  %v68 = alloca double, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v64, align 8
  store double %a0, ptr %v66, align 8
  %t0 = load double, ptr %v66, align 8
  store double %t0, ptr %v68, align 8
  %t1 = load ptr, ptr %v64, align 8
  store ptr %t1, ptr %m0, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  %t3 = load double, ptr %v68, align 8
  store double %t3, ptr %t2, align 8
  %t4 = call zeroext i1 @"??$Apply@NV<lambda_2_883c47ca5639ff1f>@?1??run@@YAHXZ@@@YA_NH$$QEAV<lambda_2_883c47ca5639ff1f>@?1??run@@YAHXZ@@Z"(i32 2, ptr %m0)
  ret i1 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v64 = alloca i32, align 4
  %v65 = alloca [8 x i8], align 8
  %v71 = alloca i8, align 1
  %v72 = alloca i8, align 1
  store i32 0, ptr %v64, align 4
  store ptr %v64, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v65, ptr align 8 %m0, i64 8, i1 false)
  %t0 = call zeroext i1 @"lambda.1"(ptr %v65, i32 1)
  %t1 = zext i1 %t0 to i8
  store i8 %t1, ptr %v71, align 1
  %t2 = call zeroext i1 @"lambda.3"(ptr %v65, double 0x4000000000000000)
  %t3 = zext i1 %t2 to i8
  store i8 %t3, ptr %v72, align 1
  %t4 = load i32, ptr %v64, align 4
  %t5 = load i8, ptr %v71, align 1
  %t6 = trunc i8 %t5 to i1
  %t7 = zext i1 %t6 to i32
  %t8 = mul nsw i32 %t7, 2
  %t9 = add nsw i32 %t4, %t8
  %t10 = load i8, ptr %v72, align 1
  %t11 = trunc i8 %t10 to i1
  %t12 = zext i1 %t11 to i32
  %t13 = mul nsw i32 %t12, 4
  %t14 = add nsw i32 %t9, %t13
  ret i32 %t14
}

define internal zeroext i1 @"lambda.6"(ptr %closure, ptr %a0, i32 %a1) {
L0:
  %v64 = alloca ptr, align 8
  %v68 = alloca ptr, align 8
  %v69 = alloca ptr, align 8
  %v70 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v64, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v68, align 8
  store ptr %a0, ptr %v69, align 8
  store i32 %a1, ptr %v70, align 4
  %t0 = load ptr, ptr %v69, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %v68, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  %t6 = load i32, ptr %v70, align 4
  %t7 = add nsw i32 %t5, %t6
  %t8 = load ptr, ptr %v64, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t9, %t7
  store i32 %t10, ptr %t8, align 4
  %t11 = load ptr, ptr %v69, align 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = icmp slt i32 %t12, 3
  ret i1 %t13
}

define internal zeroext i1 @"lambda.5"(ptr %closure, ptr %a0, i32 %a1, i32 %a2) {
L0:
  %v57 = alloca ptr, align 8
  %v58 = alloca ptr, align 8
  %v59 = alloca i32, align 4
  %v60 = alloca i32, align 4
  %v62 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v57, align 8
  store ptr %a0, ptr %v58, align 8
  store i32 %a1, ptr %v59, align 4
  store i32 %a2, ptr %v60, align 4
  store i32 0, ptr %v62, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v62, align 4
  %t1 = load i32, ptr %v60, align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load ptr, ptr %v57, align 8
  %t4 = load i32, ptr %v59, align 4
  %t5 = load i32, ptr %v62, align 4
  %t6 = add nsw i32 %t4, %t5
  %t7 = load ptr, ptr %v58, align 8
  %t8 = load i32, ptr %v62, align 4
  %t9 = call ptr @"??A?$View@H@@QEBAAEAHH@Z"(ptr %t7, i32 %t8)
  %t10 = call ptr @"??$move@AEAH@std@@YA$$QEAHAEAH@Z"(ptr %t9)
  %t11 = call zeroext i1 @"lambda.6"(ptr %t3, ptr %t10, i32 %t6)
  %t12 = xor i1 %t11, true
  br i1 %t12, label %L5, label %L6
L5:
  ret i1 false
L6:
  br label %L3
L3:
  %t13 = load i32, ptr %v62, align 4
  %t14 = add nsw i32 %t13, 1
  store i32 %t14, ptr %v62, align 4
  br label %L1
L4:
  ret i1 true
}

define linkonce_odr dso_local zeroext i1 @"??$Apply@HV<lambda_2_8d2e32824d274ce3>@?1??run@@YAHXZ@@@YA_NH$$QEAV<lambda_2_8d2e32824d274ce3>@?1??run@@YAHXZ@@Z"(i32 %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %v52 = alloca i32, align 4
  %v53 = alloca ptr, align 8
  %v56 = alloca [16 x i8], align 8
  store i32 %a0, ptr %v52, align 4
  store ptr %a1, ptr %v53, align 8
  %t0 = load ptr, ptr %v53, align 8
  %t1 = call ptr @"??$forward@V<lambda_2_8d2e32824d274ce3>@?1??run@@YAHXZ@@std@@YA$$QEAV<lambda_2_8d2e32824d274ce3>@?1??run@@YAHXZ@AEAV1?1??2@YAHXZ@@Z"(ptr %t0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %t1, i64 16, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v56, ptr align 8 %m0, i64 16, i1 false)
  %t2 = call ptr @"??$move@AEAV<lambda_1>@?1???$Apply@HV<lambda_2_8d2e32824d274ce3>@?1??run@@YAHXZ@@@YA_NH$$QEAV<lambda_2_8d2e32824d274ce3>@?1??run@@YAHXZ@@Z@@std@@YA$$QEAV<lambda_1>@?1???$Apply@HV<lambda_2_8d2e32824d274ce3>@?1??run@@YAHXZ@@@YA_NH$$QEAV<lambda_2_8d2e32824d274ce3>@?1??run@@YAHXZ@@Z@AEAV1?1???$Apply@HV<lambda_2_8d2e32824d274ce3>@?1??run@@YAHXZ@@@YA_NH0@Z@@Z"(ptr %v56)
  %t3 = call zeroext i1 @"??$ApplyRange@HV<lambda_1>@?1???$Apply@HV<lambda_2_8d2e32824d274ce3>@?1??run@@YAHXZ@@@YA_NH$$QEAV<lambda_2_8d2e32824d274ce3>@?1??run@@YAHXZ@@Z@@@YA_N$$QEAV<lambda_1>@?1???$Apply@HV<lambda_2_8d2e32824d274ce3>@?1??run@@YAHXZ@@@YA_NH$$QEAV<lambda_2_8d2e32824d274ce3>@?1??run@@YAHXZ@@Z@@Z"(ptr %t2)
  ret i1 %t3
}

$"??$Apply@HV<lambda_2_8d2e32824d274ce3>@?1??run@@YAHXZ@@@YA_NH$$QEAV<lambda_2_8d2e32824d274ce3>@?1??run@@YAHXZ@@Z" = comdat any

define internal zeroext i1 @"lambda.8"(ptr %closure, ptr %a0, i32 %a1) {
L0:
  %v64 = alloca ptr, align 8
  %v68 = alloca ptr, align 8
  %v69 = alloca ptr, align 8
  %v70 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v64, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v68, align 8
  store ptr %a0, ptr %v69, align 8
  store i32 %a1, ptr %v70, align 4
  %t0 = load ptr, ptr %v69, align 8
  %t1 = load double, ptr %t0, align 8
  %t2 = sitofp i32 10 to double
  %t3 = fmul double %t1, %t2
  %t4 = load ptr, ptr %v68, align 8
  %t5 = load double, ptr %t4, align 8
  %t6 = fadd double %t3, %t5
  %t7 = fptosi double %t6 to i32
  %t8 = load i32, ptr %v70, align 4
  %t9 = add nsw i32 %t7, %t8
  %t10 = load ptr, ptr %v64, align 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t11, %t9
  store i32 %t12, ptr %t10, align 4
  %t13 = load ptr, ptr %v69, align 8
  %t14 = load double, ptr %t13, align 8
  %t15 = sitofp i32 3 to double
  %t16 = fcmp olt double %t14, %t15
  ret i1 %t16
}

define internal zeroext i1 @"lambda.7"(ptr %closure, ptr %a0, i32 %a1, i32 %a2) {
L0:
  %v57 = alloca ptr, align 8
  %v58 = alloca ptr, align 8
  %v59 = alloca i32, align 4
  %v60 = alloca i32, align 4
  %v62 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v57, align 8
  store ptr %a0, ptr %v58, align 8
  store i32 %a1, ptr %v59, align 4
  store i32 %a2, ptr %v60, align 4
  store i32 0, ptr %v62, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v62, align 4
  %t1 = load i32, ptr %v60, align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load ptr, ptr %v57, align 8
  %t4 = load i32, ptr %v59, align 4
  %t5 = load i32, ptr %v62, align 4
  %t6 = add nsw i32 %t4, %t5
  %t7 = load ptr, ptr %v58, align 8
  %t8 = load i32, ptr %v62, align 4
  %t9 = call ptr @"??A?$View@N@@QEBAAEANH@Z"(ptr %t7, i32 %t8)
  %t10 = call ptr @"??$move@AEAN@std@@YA$$QEANAEAN@Z"(ptr %t9)
  %t11 = call zeroext i1 @"lambda.8"(ptr %t3, ptr %t10, i32 %t6)
  %t12 = xor i1 %t11, true
  br i1 %t12, label %L5, label %L6
L5:
  ret i1 false
L6:
  br label %L3
L3:
  %t13 = load i32, ptr %v62, align 4
  %t14 = add nsw i32 %t13, 1
  store i32 %t14, ptr %v62, align 4
  br label %L1
L4:
  ret i1 true
}

define linkonce_odr dso_local zeroext i1 @"??$Apply@NV<lambda_2_883c47ca5639ff1f>@?1??run@@YAHXZ@@@YA_NH$$QEAV<lambda_2_883c47ca5639ff1f>@?1??run@@YAHXZ@@Z"(i32 %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %v52 = alloca i32, align 4
  %v53 = alloca ptr, align 8
  %v56 = alloca [16 x i8], align 8
  store i32 %a0, ptr %v52, align 4
  store ptr %a1, ptr %v53, align 8
  %t0 = load ptr, ptr %v53, align 8
  %t1 = call ptr @"??$forward@V<lambda_2_883c47ca5639ff1f>@?1??run@@YAHXZ@@std@@YA$$QEAV<lambda_2_883c47ca5639ff1f>@?1??run@@YAHXZ@AEAV1?1??2@YAHXZ@@Z"(ptr %t0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %t1, i64 16, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v56, ptr align 8 %m0, i64 16, i1 false)
  %t2 = call ptr @"??$move@AEAV<lambda_1>@?1???$Apply@NV<lambda_2_883c47ca5639ff1f>@?1??run@@YAHXZ@@@YA_NH$$QEAV<lambda_2_883c47ca5639ff1f>@?1??run@@YAHXZ@@Z@@std@@YA$$QEAV<lambda_1>@?1???$Apply@NV<lambda_2_883c47ca5639ff1f>@?1??run@@YAHXZ@@@YA_NH$$QEAV<lambda_2_883c47ca5639ff1f>@?1??run@@YAHXZ@@Z@AEAV1?1???$Apply@NV<lambda_2_883c47ca5639ff1f>@?1??run@@YAHXZ@@@YA_NH0@Z@@Z"(ptr %v56)
  %t3 = call zeroext i1 @"??$ApplyRange@NV<lambda_1>@?1???$Apply@NV<lambda_2_883c47ca5639ff1f>@?1??run@@YAHXZ@@@YA_NH$$QEAV<lambda_2_883c47ca5639ff1f>@?1??run@@YAHXZ@@Z@@@YA_N$$QEAV<lambda_1>@?1???$Apply@NV<lambda_2_883c47ca5639ff1f>@?1??run@@YAHXZ@@@YA_NH$$QEAV<lambda_2_883c47ca5639ff1f>@?1??run@@YAHXZ@@Z@@Z"(ptr %t2)
  ret i1 %t3
}

$"??$Apply@NV<lambda_2_883c47ca5639ff1f>@?1??run@@YAHXZ@@@YA_NH$$QEAV<lambda_2_883c47ca5639ff1f>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$forward@V<lambda_2_8d2e32824d274ce3>@?1??run@@YAHXZ@@std@@YA$$QEAV<lambda_2_8d2e32824d274ce3>@?1??run@@YAHXZ@AEAV1?1??2@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v22 = alloca ptr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %v22, align 8
  ret ptr %t0
}

$"??$forward@V<lambda_2_8d2e32824d274ce3>@?1??run@@YAHXZ@@std@@YA$$QEAV<lambda_2_8d2e32824d274ce3>@?1??run@@YAHXZ@AEAV1?1??2@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??A?$View@H@@QEBAAEAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v41 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v41, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %v41, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %t1, i64 %t4
  ret ptr %t5
}

$"??A?$View@H@@QEBAAEAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$move@AEAH@std@@YA$$QEAHAEAH@Z"(ptr %a0) comdat {
L0:
  %v26 = alloca ptr, align 8
  store ptr %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %v26, align 8
  ret ptr %t0
}

$"??$move@AEAH@std@@YA$$QEAHAEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$move@AEAV<lambda_1>@?1???$Apply@HV<lambda_2_8d2e32824d274ce3>@?1??run@@YAHXZ@@@YA_NH$$QEAV<lambda_2_8d2e32824d274ce3>@?1??run@@YAHXZ@@Z@@std@@YA$$QEAV<lambda_1>@?1???$Apply@HV<lambda_2_8d2e32824d274ce3>@?1??run@@YAHXZ@@@YA_NH$$QEAV<lambda_2_8d2e32824d274ce3>@?1??run@@YAHXZ@@Z@AEAV1?1???$Apply@HV<lambda_2_8d2e32824d274ce3>@?1??run@@YAHXZ@@@YA_NH0@Z@@Z"(ptr %a0) comdat {
L0:
  %v26 = alloca ptr, align 8
  store ptr %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %v26, align 8
  ret ptr %t0
}

$"??$move@AEAV<lambda_1>@?1???$Apply@HV<lambda_2_8d2e32824d274ce3>@?1??run@@YAHXZ@@@YA_NH$$QEAV<lambda_2_8d2e32824d274ce3>@?1??run@@YAHXZ@@Z@@std@@YA$$QEAV<lambda_1>@?1???$Apply@HV<lambda_2_8d2e32824d274ce3>@?1??run@@YAHXZ@@@YA_NH$$QEAV<lambda_2_8d2e32824d274ce3>@?1??run@@YAHXZ@@Z@AEAV1?1???$Apply@HV<lambda_2_8d2e32824d274ce3>@?1??run@@YAHXZ@@@YA_NH0@Z@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$ApplyRange@HV<lambda_1>@?1???$Apply@HV<lambda_2_8d2e32824d274ce3>@?1??run@@YAHXZ@@@YA_NH$$QEAV<lambda_2_8d2e32824d274ce3>@?1??run@@YAHXZ@@Z@@@YA_N$$QEAV<lambda_1>@?1???$Apply@HV<lambda_2_8d2e32824d274ce3>@?1??run@@YAHXZ@@@YA_NH$$QEAV<lambda_2_8d2e32824d274ce3>@?1??run@@YAHXZ@@Z@@Z"(ptr %a0) comdat {
L0:
  %v45 = alloca ptr, align 8
  %v48 = alloca [3 x i32], align 4
  %v49 = alloca [16 x i8], align 8
  store ptr %a0, ptr %v45, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v48, i8 0, i64 12, i1 false)
  store i32 1, ptr %v48, align 4
  %t0 = getelementptr inbounds i8, ptr %v48, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v48, i64 8
  store i32 3, ptr %t1, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v49, i8 0, i64 16, i1 false)
  store ptr %v48, ptr %v49, align 8
  %t2 = getelementptr inbounds i8, ptr %v49, i64 8
  store i32 3, ptr %t2, align 4
  %t3 = load ptr, ptr %v45, align 8
  %t4 = call zeroext i1 @"lambda.5"(ptr %t3, ptr %v49, i32 0, i32 3)
  ret i1 %t4
}

$"??$ApplyRange@HV<lambda_1>@?1???$Apply@HV<lambda_2_8d2e32824d274ce3>@?1??run@@YAHXZ@@@YA_NH$$QEAV<lambda_2_8d2e32824d274ce3>@?1??run@@YAHXZ@@Z@@@YA_N$$QEAV<lambda_1>@?1???$Apply@HV<lambda_2_8d2e32824d274ce3>@?1??run@@YAHXZ@@@YA_NH$$QEAV<lambda_2_8d2e32824d274ce3>@?1??run@@YAHXZ@@Z@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$forward@V<lambda_2_883c47ca5639ff1f>@?1??run@@YAHXZ@@std@@YA$$QEAV<lambda_2_883c47ca5639ff1f>@?1??run@@YAHXZ@AEAV1?1??2@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v22 = alloca ptr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %v22, align 8
  ret ptr %t0
}

$"??$forward@V<lambda_2_883c47ca5639ff1f>@?1??run@@YAHXZ@@std@@YA$$QEAV<lambda_2_883c47ca5639ff1f>@?1??run@@YAHXZ@AEAV1?1??2@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??A?$View@N@@QEBAAEANH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v41 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v41, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %v41, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = mul i64 %t3, 8
  %t5 = getelementptr inbounds i8, ptr %t1, i64 %t4
  ret ptr %t5
}

$"??A?$View@N@@QEBAAEANH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$move@AEAN@std@@YA$$QEANAEAN@Z"(ptr %a0) comdat {
L0:
  %v26 = alloca ptr, align 8
  store ptr %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %v26, align 8
  ret ptr %t0
}

$"??$move@AEAN@std@@YA$$QEANAEAN@Z" = comdat any

define linkonce_odr dso_local ptr @"??$move@AEAV<lambda_1>@?1???$Apply@NV<lambda_2_883c47ca5639ff1f>@?1??run@@YAHXZ@@@YA_NH$$QEAV<lambda_2_883c47ca5639ff1f>@?1??run@@YAHXZ@@Z@@std@@YA$$QEAV<lambda_1>@?1???$Apply@NV<lambda_2_883c47ca5639ff1f>@?1??run@@YAHXZ@@@YA_NH$$QEAV<lambda_2_883c47ca5639ff1f>@?1??run@@YAHXZ@@Z@AEAV1?1???$Apply@NV<lambda_2_883c47ca5639ff1f>@?1??run@@YAHXZ@@@YA_NH0@Z@@Z"(ptr %a0) comdat {
L0:
  %v26 = alloca ptr, align 8
  store ptr %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %v26, align 8
  ret ptr %t0
}

$"??$move@AEAV<lambda_1>@?1???$Apply@NV<lambda_2_883c47ca5639ff1f>@?1??run@@YAHXZ@@@YA_NH$$QEAV<lambda_2_883c47ca5639ff1f>@?1??run@@YAHXZ@@Z@@std@@YA$$QEAV<lambda_1>@?1???$Apply@NV<lambda_2_883c47ca5639ff1f>@?1??run@@YAHXZ@@@YA_NH$$QEAV<lambda_2_883c47ca5639ff1f>@?1??run@@YAHXZ@@Z@AEAV1?1???$Apply@NV<lambda_2_883c47ca5639ff1f>@?1??run@@YAHXZ@@@YA_NH0@Z@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$ApplyRange@NV<lambda_1>@?1???$Apply@NV<lambda_2_883c47ca5639ff1f>@?1??run@@YAHXZ@@@YA_NH$$QEAV<lambda_2_883c47ca5639ff1f>@?1??run@@YAHXZ@@Z@@@YA_N$$QEAV<lambda_1>@?1???$Apply@NV<lambda_2_883c47ca5639ff1f>@?1??run@@YAHXZ@@@YA_NH$$QEAV<lambda_2_883c47ca5639ff1f>@?1??run@@YAHXZ@@Z@@Z"(ptr %a0) comdat {
L0:
  %v45 = alloca ptr, align 8
  %v48 = alloca [3 x double], align 8
  %v49 = alloca [16 x i8], align 8
  store ptr %a0, ptr %v45, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v48, i8 0, i64 24, i1 false)
  %t0 = sitofp i32 1 to double
  store double %t0, ptr %v48, align 8
  %t1 = getelementptr inbounds i8, ptr %v48, i64 8
  %t2 = sitofp i32 2 to double
  store double %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %v48, i64 16
  %t4 = sitofp i32 3 to double
  store double %t4, ptr %t3, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v49, i8 0, i64 16, i1 false)
  store ptr %v48, ptr %v49, align 8
  %t5 = getelementptr inbounds i8, ptr %v49, i64 8
  store i32 3, ptr %t5, align 4
  %t6 = load ptr, ptr %v45, align 8
  %t7 = call zeroext i1 @"lambda.7"(ptr %t6, ptr %v49, i32 0, i32 3)
  ret i1 %t7
}

$"??$ApplyRange@NV<lambda_1>@?1???$Apply@NV<lambda_2_883c47ca5639ff1f>@?1??run@@YAHXZ@@@YA_NH$$QEAV<lambda_2_883c47ca5639ff1f>@?1??run@@YAHXZ@@Z@@@YA_N$$QEAV<lambda_1>@?1???$Apply@NV<lambda_2_883c47ca5639ff1f>@?1??run@@YAHXZ@@@YA_NH$$QEAV<lambda_2_883c47ca5639ff1f>@?1??run@@YAHXZ@@Z@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

