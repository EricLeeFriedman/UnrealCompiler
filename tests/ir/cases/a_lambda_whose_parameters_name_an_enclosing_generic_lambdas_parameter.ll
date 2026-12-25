target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v52 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v52, i8 0, i64 4, i1 false)
  store i32 2, ptr %v52, align 4
  %t0 = call i32 @"?go@S@@QEAAHXZ"(ptr %v52)
  ret i32 %t0
}

define internal zeroext i1 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [24 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  %v45 = alloca i32, align 4
  %v47 = alloca i32, align 4
  %v48 = alloca i8, align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v43, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 8
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v45, align 4
  store i32 1, ptr %v47, align 4
  %t0 = load ptr, ptr %v43, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = load i32, ptr %v47, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %m0, i64 16
  store ptr %t3, ptr %t4, align 8
  %t5 = call zeroext i1 @"??$apply@HV<lambda_2_8d2e32824d274ce3>@?1??go@S@@QEAAHXZ@@@YA_N$$QEAV<lambda_2_8d2e32824d274ce3>@?1??go@S@@QEAAHXZ@@Z"(ptr %m0)
  %t6 = zext i1 %t5 to i8
  store i8 %t6, ptr %v48, align 1
  %t7 = load i8, ptr %v48, align 1
  %t8 = trunc i8 %t7 to i1
  ret i1 %t8
}

define internal zeroext i1 @"lambda.3"(ptr %closure, double %a0) {
L0:
  %m0 = alloca [24 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  %v45 = alloca double, align 8
  %v47 = alloca i32, align 4
  %v48 = alloca i8, align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v43, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 8
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v45, align 8
  store i32 1, ptr %v47, align 4
  %t0 = load ptr, ptr %v43, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = load i32, ptr %v47, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %m0, i64 16
  store ptr %t3, ptr %t4, align 8
  %t5 = call zeroext i1 @"??$apply@NV<lambda_2_883c47ca5639ff1f>@?1??go@S@@QEAAHXZ@@@YA_N$$QEAV<lambda_2_883c47ca5639ff1f>@?1??go@S@@QEAAHXZ@@Z"(ptr %m0)
  %t6 = zext i1 %t5 to i8
  store i8 %t6, ptr %v48, align 1
  %t7 = load i8, ptr %v48, align 1
  %t8 = trunc i8 %t7 to i1
  ret i1 %t8
}

define linkonce_odr dso_local i32 @"?go@S@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v43 = alloca i32, align 4
  %v44 = alloca [16 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 0, ptr %v43, align 4
  store ptr %v43, ptr %m0, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %t0, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v44, ptr align 8 %m0, i64 16, i1 false)
  %t2 = call zeroext i1 @"lambda.1"(ptr %v44, i32 1)
  %t3 = call zeroext i1 @"lambda.3"(ptr %v44, double 0x4000000000000000)
  %t4 = load i32, ptr %v43, align 4
  ret i32 %t4
}

$"?go@S@@QEAAHXZ" = comdat any

define internal void @"lambda.6"(ptr %closure, ptr %a0, i32 %a1) {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  %v47 = alloca ptr, align 8
  %v49 = alloca ptr, align 8
  %v50 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v43, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v47, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 16
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v49, align 8
  store i32 %a1, ptr %v50, align 4
  store i32 2, ptr %m0, align 4
  %t0 = load ptr, ptr %v49, align 8
  %t1 = call zeroext i1 @"?Eq@?$Tr@H@@SA_NAEBH0@Z"(ptr %t0, ptr %m0)
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr %v43, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 100
  store i32 %t4, ptr %t2, align 4
  br label %L2
L2:
  %t5 = load ptr, ptr %v49, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = load i32, ptr %v50, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = mul nsw i32 %t7, %t9
  %t11 = add nsw i32 %t6, %t10
  %t12 = load ptr, ptr %v47, align 8
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t11, %t13
  %t15 = load ptr, ptr %v43, align 8
  %t16 = load i32, ptr %t15, align 4
  %t17 = add nsw i32 %t16, %t14
  store i32 %t17, ptr %t15, align 4
  ret void
}

define internal void @"lambda.5"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v34 = alloca ptr, align 8
  %v35 = alloca i32, align 4
  %v36 = alloca i32, align 4
  %v38 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v34, align 8
  store i32 %a0, ptr %v35, align 4
  store i32 %a1, ptr %v36, align 4
  store i32 0, ptr %v38, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v38, align 4
  %t1 = load i32, ptr %v36, align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load ptr, ptr %v34, align 8
  %t4 = load i32, ptr %v38, align 4
  %t5 = load i32, ptr %v35, align 4
  %t6 = load i32, ptr %v38, align 4
  %t7 = add nsw i32 %t5, %t6
  store i32 %t7, ptr %m0, align 4
  call void @"lambda.6"(ptr %t3, ptr %m0, i32 %t4)
  br label %L3
L3:
  %t8 = load i32, ptr %v38, align 4
  %t9 = add nsw i32 %t8, 1
  store i32 %t9, ptr %v38, align 4
  br label %L1
L4:
  ret void
}

define linkonce_odr dso_local zeroext i1 @"??$apply@HV<lambda_2_8d2e32824d274ce3>@?1??go@S@@QEAAHXZ@@@YA_N$$QEAV<lambda_2_8d2e32824d274ce3>@?1??go@S@@QEAAHXZ@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [24 x i8], align 8
  %v30 = alloca ptr, align 8
  %v33 = alloca [24 x i8], align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %v30, align 8
  %t1 = call ptr @"??$fwd@V<lambda_2_8d2e32824d274ce3>@?1??go@S@@QEAAHXZ@@@YA$$QEAV<lambda_2_8d2e32824d274ce3>@?1??go@S@@QEAAHXZ@AEAV0?1??12@QEAAHXZ@@Z"(ptr %t0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %t1, i64 24, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v33, ptr align 8 %m0, i64 24, i1 false)
  call void @"lambda.5"(ptr %v33, i32 1, i32 3)
  ret i1 true
}

$"??$apply@HV<lambda_2_8d2e32824d274ce3>@?1??go@S@@QEAAHXZ@@@YA_N$$QEAV<lambda_2_8d2e32824d274ce3>@?1??go@S@@QEAAHXZ@@Z" = comdat any

define internal void @"lambda.8"(ptr %closure, ptr %a0, i32 %a1) {
L0:
  %m0 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  %v47 = alloca ptr, align 8
  %v49 = alloca ptr, align 8
  %v50 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v43, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v47, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 16
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v49, align 8
  store i32 %a1, ptr %v50, align 4
  %t0 = sitofp i32 2 to double
  store double %t0, ptr %m0, align 8
  %t1 = load ptr, ptr %v49, align 8
  %t2 = call zeroext i1 @"?Eq@?$Tr@N@@SA_NAEBN0@Z"(ptr %t1, ptr %m0)
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %v43, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, 100
  store i32 %t5, ptr %t3, align 4
  br label %L2
L2:
  %t6 = load ptr, ptr %v49, align 8
  %t7 = load double, ptr %t6, align 8
  %t8 = fptosi double %t7 to i32
  %t9 = load i32, ptr %v50, align 4
  %t10 = load ptr, ptr %this.addr, align 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = mul nsw i32 %t9, %t11
  %t13 = add nsw i32 %t8, %t12
  %t14 = load ptr, ptr %v47, align 8
  %t15 = load i32, ptr %t14, align 4
  %t16 = add nsw i32 %t13, %t15
  %t17 = load ptr, ptr %v43, align 8
  %t18 = load i32, ptr %t17, align 4
  %t19 = add nsw i32 %t18, %t16
  store i32 %t19, ptr %t17, align 4
  ret void
}

define internal void @"lambda.7"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v34 = alloca ptr, align 8
  %v35 = alloca i32, align 4
  %v36 = alloca i32, align 4
  %v38 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v34, align 8
  store i32 %a0, ptr %v35, align 4
  store i32 %a1, ptr %v36, align 4
  store i32 0, ptr %v38, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v38, align 4
  %t1 = load i32, ptr %v36, align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load ptr, ptr %v34, align 8
  %t4 = load i32, ptr %v38, align 4
  %t5 = load i32, ptr %v35, align 4
  %t6 = load i32, ptr %v38, align 4
  %t7 = add nsw i32 %t5, %t6
  %t8 = sitofp i32 %t7 to double
  store double %t8, ptr %m0, align 8
  call void @"lambda.8"(ptr %t3, ptr %m0, i32 %t4)
  br label %L3
L3:
  %t9 = load i32, ptr %v38, align 4
  %t10 = add nsw i32 %t9, 1
  store i32 %t10, ptr %v38, align 4
  br label %L1
L4:
  ret void
}

define linkonce_odr dso_local zeroext i1 @"??$apply@NV<lambda_2_883c47ca5639ff1f>@?1??go@S@@QEAAHXZ@@@YA_N$$QEAV<lambda_2_883c47ca5639ff1f>@?1??go@S@@QEAAHXZ@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [24 x i8], align 8
  %v30 = alloca ptr, align 8
  %v33 = alloca [24 x i8], align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %v30, align 8
  %t1 = call ptr @"??$fwd@V<lambda_2_883c47ca5639ff1f>@?1??go@S@@QEAAHXZ@@@YA$$QEAV<lambda_2_883c47ca5639ff1f>@?1??go@S@@QEAAHXZ@AEAV0?1??12@QEAAHXZ@@Z"(ptr %t0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %t1, i64 24, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v33, ptr align 8 %m0, i64 24, i1 false)
  call void @"lambda.7"(ptr %v33, i32 1, i32 3)
  ret i1 true
}

$"??$apply@NV<lambda_2_883c47ca5639ff1f>@?1??go@S@@QEAAHXZ@@@YA_N$$QEAV<lambda_2_883c47ca5639ff1f>@?1??go@S@@QEAAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$fwd@V<lambda_2_8d2e32824d274ce3>@?1??go@S@@QEAAHXZ@@@YA$$QEAV<lambda_2_8d2e32824d274ce3>@?1??go@S@@QEAAHXZ@AEAV0?1??12@QEAAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v18 = alloca ptr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %v18, align 8
  ret ptr %t0
}

$"??$fwd@V<lambda_2_8d2e32824d274ce3>@?1??go@S@@QEAAHXZ@@@YA$$QEAV<lambda_2_8d2e32824d274ce3>@?1??go@S@@QEAAHXZ@AEAV0?1??12@QEAAHXZ@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"?Eq@?$Tr@H@@SA_NAEBH0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v25 = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  store ptr %a1, ptr %v26, align 8
  %t0 = load ptr, ptr %v25, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v26, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp eq i32 %t1, %t3
  ret i1 %t4
}

$"?Eq@?$Tr@H@@SA_NAEBH0@Z" = comdat any

define linkonce_odr dso_local ptr @"??$fwd@V<lambda_2_883c47ca5639ff1f>@?1??go@S@@QEAAHXZ@@@YA$$QEAV<lambda_2_883c47ca5639ff1f>@?1??go@S@@QEAAHXZ@AEAV0?1??12@QEAAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v18 = alloca ptr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %v18, align 8
  ret ptr %t0
}

$"??$fwd@V<lambda_2_883c47ca5639ff1f>@?1??go@S@@QEAAHXZ@@@YA$$QEAV<lambda_2_883c47ca5639ff1f>@?1??go@S@@QEAAHXZ@AEAV0?1??12@QEAAHXZ@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"?Eq@?$Tr@N@@SA_NAEBN0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v25 = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  store ptr %a1, ptr %v26, align 8
  %t0 = load ptr, ptr %v25, align 8
  %t1 = load double, ptr %t0, align 8
  %t2 = load ptr, ptr %v26, align 8
  %t3 = load double, ptr %t2, align 8
  %t4 = fcmp oeq double %t1, %t3
  ret i1 %t4
}

$"?Eq@?$Tr@N@@SA_NAEBN0@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

