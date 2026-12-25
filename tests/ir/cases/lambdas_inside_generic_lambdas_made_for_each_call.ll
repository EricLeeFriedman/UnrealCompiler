target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.3"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v76 = alloca i32, align 4
  store i32 %a0, ptr %v76, align 4
  %t0 = load i32, ptr %v76, align 4
  %t1 = call i32 @"??$make@US1@@H@@YA?AU?$Box@US1@@@@H@Z"(i32 %t0)
  store i32 %t1, ptr %m0, align 4
  %t2 = load i32, ptr %m0, align 4
  ret i32 %t2
}

define internal void @"lambda.2"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v72 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v72, align 8
  %t0 = load ptr, ptr %v72, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t1 = load i8, ptr %m0, align 1
  %t2 = call i32 @"?cls@P1@@SAHXZ"()
  call void @"??$reg@V<lambda_5_53402251070de44b>@?1??run@@YAHXZ@@UI@@QEAAXHV<lambda_5_53402251070de44b>@?1??run@@YAHXZ@@Z"(ptr %t0, i32 %t2, i8 %t1)
  ret void
}

define internal i32 @"lambda.5"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v76 = alloca i32, align 4
  store i32 %a0, ptr %v76, align 4
  %t0 = load i32, ptr %v76, align 4
  %t1 = call i32 @"??$make@US2@@H@@YA?AU?$Box@US2@@@@H@Z"(i32 %t0)
  store i32 %t1, ptr %m0, align 4
  %t2 = load i32, ptr %m0, align 4
  ret i32 %t2
}

define internal void @"lambda.4"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v72 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v72, align 8
  %t0 = load ptr, ptr %v72, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t1 = load i8, ptr %m0, align 1
  %t2 = call i32 @"?cls@P2@@SAHXZ"()
  call void @"??$reg@V<lambda_5_699cdc353e7d8b57>@?1??run@@YAHXZ@@UI@@QEAAXHV<lambda_5_699cdc353e7d8b57>@?1??run@@YAHXZ@@Z"(ptr %t0, i32 %t2, i8 %t1)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %v59 = alloca i32, align 4
  %v60 = alloca [3 x i32], align 4
  %v61 = alloca [16 x i8], align 8
  %v71 = alloca i8, align 1
  %v72 = alloca [4 x i8], align 4
  %v73 = alloca [8 x i8], align 8
  store i32 0, ptr %v59, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v60, i8 0, i64 12, i1 false)
  store i32 1, ptr %v60, align 4
  %t0 = getelementptr inbounds i8, ptr %v60, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v60, i64 8
  store i32 3, ptr %t1, align 4
  store ptr %v59, ptr %m0, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v60, ptr %t2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v61, ptr align 8 %m0, i64 16, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %v61, i64 16, i1 false)
  %t3 = call zeroext i1 @"??$with_type@V<lambda_1>@?1??run@@YAHXZ@@@YA?A_THV<lambda_1>@?1??run@@YAHXZ@@Z"(i32 0, ptr %m1)
  br i1 %t3, label %L1, label %L2
L1:
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %v61, i64 16, i1 false)
  %t4 = call zeroext i1 @"??$with_type@V<lambda_1>@?1??run@@YAHXZ@@@YA?A_THV<lambda_1>@?1??run@@YAHXZ@@Z"(i32 1, ptr %m2)
  br label %L2
L2:
  %t5 = phi i1 [ false, %L0 ], [ %t4, %L1 ]
  %t6 = zext i1 %t5 to i8
  store i8 %t6, ptr %v71, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v72, i8 0, i64 4, i1 false)
  store ptr %v72, ptr %m3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v73, ptr align 8 %m3, i64 8, i1 false)
  call void @"lambda.2"(ptr %v73)
  call void @"lambda.4"(ptr %v73)
  %t7 = load i8, ptr %v71, align 1
  %t8 = trunc i8 %t7 to i1
  br i1 %t8, label %L3, label %L4
L3:
  %t9 = load i32, ptr %v59, align 4
  %t10 = mul nsw i32 %t9, 100
  %t11 = load i32, ptr %v72, align 4
  %t12 = add nsw i32 %t10, %t11
  br label %L5
L4:
  %t13 = sub nsw i32 0, 1
  br label %L5
L5:
  %t14 = phi i32 [ %t12, %L3 ], [ %t13, %L4 ]
  ret i32 %t14
}

define internal i32 @"lambda.7"(ptr %closure, i32 %a0) {
L0:
  %v60 = alloca ptr, align 8
  %v65 = alloca i32, align 4
  %v66 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v60, align 8
  store i32 %a0, ptr %v65, align 4
  store i32 0, ptr %v66, align 4
  %t0 = load ptr, ptr %v60, align 8
  %t1 = load i32, ptr %v65, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  store i32 %t5, ptr %v66, align 4
  %t6 = load i32, ptr %v66, align 4
  %t7 = trunc i64 4 to i32
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

define internal zeroext i1 @"lambda.6"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %v59 = alloca ptr, align 8
  %v60 = alloca ptr, align 8
  %v62 = alloca i32, align 4
  %v64 = alloca [8 x i8], align 8
  %v67 = alloca [16 x i8], align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v59, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v60, align 8
  store i32 %a0, ptr %v62, align 4
  %t0 = load ptr, ptr %v60, align 8
  store ptr %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v64, ptr align 8 %m0, i64 8, i1 false)
  store ptr %v64, ptr %m1, align 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  %t2 = load ptr, ptr %v59, align 8
  store ptr %t2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v67, ptr align 8 %m1, i64 16, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %v67, i64 16, i1 false)
  %t3 = call zeroext i1 @"??$with_type@V<lambda_3_8d2e32824d274ce3>@?1??run@@YAHXZ@@@YA?A_THV<lambda_3_8d2e32824d274ce3>@?1??run@@YAHXZ@@Z"(i32 1, ptr %m2)
  br i1 %t3, label %L1, label %L2
L1:
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %v67, i64 16, i1 false)
  %t4 = call zeroext i1 @"??$with_type@V<lambda_3_8d2e32824d274ce3>@?1??run@@YAHXZ@@@YA?A_THV<lambda_3_8d2e32824d274ce3>@?1??run@@YAHXZ@@Z"(i32 0, ptr %m3)
  br label %L2
L2:
  %t5 = phi i1 [ false, %L0 ], [ %t4, %L1 ]
  ret i1 %t5
}

define internal i32 @"lambda.10"(ptr %closure, i32 %a0) {
L0:
  %v60 = alloca ptr, align 8
  %v65 = alloca i32, align 4
  %v66 = alloca double, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v60, align 8
  store i32 %a0, ptr %v65, align 4
  store double 0.0, ptr %v66, align 8
  %t0 = load ptr, ptr %v60, align 8
  %t1 = load i32, ptr %v65, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  %t6 = sitofp i32 %t5 to double
  store double %t6, ptr %v66, align 8
  %t7 = load double, ptr %v66, align 8
  %t8 = fptosi double %t7 to i32
  %t9 = trunc i64 8 to i32
  %t10 = add nsw i32 %t8, %t9
  ret i32 %t10
}

define internal zeroext i1 @"lambda.9"(ptr %closure, double %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %v59 = alloca ptr, align 8
  %v60 = alloca ptr, align 8
  %v62 = alloca double, align 8
  %v64 = alloca [8 x i8], align 8
  %v67 = alloca [16 x i8], align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v59, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v60, align 8
  store double %a0, ptr %v62, align 8
  %t0 = load ptr, ptr %v60, align 8
  store ptr %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v64, ptr align 8 %m0, i64 8, i1 false)
  store ptr %v64, ptr %m1, align 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  %t2 = load ptr, ptr %v59, align 8
  store ptr %t2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v67, ptr align 8 %m1, i64 16, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %v67, i64 16, i1 false)
  %t3 = call zeroext i1 @"??$with_type@V<lambda_3_883c47ca5639ff1f>@?1??run@@YAHXZ@@@YA?A_THV<lambda_3_883c47ca5639ff1f>@?1??run@@YAHXZ@@Z"(i32 1, ptr %m2)
  br i1 %t3, label %L1, label %L2
L1:
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %v67, i64 16, i1 false)
  %t4 = call zeroext i1 @"??$with_type@V<lambda_3_883c47ca5639ff1f>@?1??run@@YAHXZ@@@YA?A_THV<lambda_3_883c47ca5639ff1f>@?1??run@@YAHXZ@@Z"(i32 0, ptr %m3)
  br label %L2
L2:
  %t5 = phi i1 [ false, %L0 ], [ %t4, %L1 ]
  ret i1 %t5
}

define linkonce_odr dso_local zeroext i1 @"??$with_type@V<lambda_1>@?1??run@@YAHXZ@@@YA?A_THV<lambda_1>@?1??run@@YAHXZ@@Z"(i32 %a0, ptr %a1) comdat {
L0:
  %v12 = alloca i32, align 4
  %v13 = alloca ptr, align 8
  store i32 %a0, ptr %v12, align 4
  store ptr %a1, ptr %v13, align 8
  %t0 = load i32, ptr %v12, align 4
  switch i32 %t0, label %L4 [
    i32 0, label %L2
    i32 1, label %L3
  ]
L2:
  %t1 = load ptr, ptr %v13, align 8
  %t2 = call zeroext i1 @"lambda.6"(ptr %t1, i32 0)
  ret i1 %t2
L3:
  %t3 = load ptr, ptr %v13, align 8
  %t4 = call zeroext i1 @"lambda.9"(ptr %t3, double 0.0)
  ret i1 %t4
L4:
  ret i1 false
L1:
  unreachable
}

$"??$with_type@V<lambda_1>@?1??run@@YAHXZ@@@YA?A_THV<lambda_1>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$make@US1@@H@@YA?AU?$Box@US1@@@@H@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v30 = alloca i32, align 4
  store i32 %a0, ptr %v30, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v30, align 4
  %t1 = call ptr @"??0S1@@QEAA@H@Z"(ptr %m0, i32 %t0)
  %t2 = load i32, ptr %m0, align 4
  ret i32 %t2
}

$"??$make@US1@@H@@YA?AU?$Box@US1@@@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"?cls@P1@@SAHXZ"() comdat {
L0:
  ret i32 1
}

$"?cls@P1@@SAHXZ" = comdat any

define linkonce_odr dso_local void @"??$reg@V<lambda_5_53402251070de44b>@?1??run@@YAHXZ@@UI@@QEAAXHV<lambda_5_53402251070de44b>@?1??run@@YAHXZ@@Z"(ptr %this, i32 %a0, i8 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v53 = alloca i32, align 4
  %v54 = alloca [1 x i8], align 1
  %v57 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v53, align 4
  store i8 %a1, ptr %v54, align 1
  %t0 = load i32, ptr %v53, align 4
  %t1 = call i32 @"lambda.3"(ptr %v54, i32 %t0)
  store i32 %t1, ptr %v57, align 4
  %t2 = load i32, ptr %v57, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, %t2
  store i32 %t5, ptr %t3, align 4
  ret void
}

$"??$reg@V<lambda_5_53402251070de44b>@?1??run@@YAHXZ@@UI@@QEAAXHV<lambda_5_53402251070de44b>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$make@US2@@H@@YA?AU?$Box@US2@@@@H@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v30 = alloca i32, align 4
  store i32 %a0, ptr %v30, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v30, align 4
  %t1 = call ptr @"??0S2@@QEAA@H@Z"(ptr %m0, i32 %t0)
  %t2 = load i32, ptr %m0, align 4
  ret i32 %t2
}

$"??$make@US2@@H@@YA?AU?$Box@US2@@@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"?cls@P2@@SAHXZ"() comdat {
L0:
  ret i32 2
}

$"?cls@P2@@SAHXZ" = comdat any

define linkonce_odr dso_local void @"??$reg@V<lambda_5_699cdc353e7d8b57>@?1??run@@YAHXZ@@UI@@QEAAXHV<lambda_5_699cdc353e7d8b57>@?1??run@@YAHXZ@@Z"(ptr %this, i32 %a0, i8 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v53 = alloca i32, align 4
  %v54 = alloca [1 x i8], align 1
  %v57 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v53, align 4
  store i8 %a1, ptr %v54, align 1
  %t0 = load i32, ptr %v53, align 4
  %t1 = call i32 @"lambda.5"(ptr %v54, i32 %t0)
  store i32 %t1, ptr %v57, align 4
  %t2 = load i32, ptr %v57, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, %t2
  store i32 %t5, ptr %t3, align 4
  ret void
}

$"??$reg@V<lambda_5_699cdc353e7d8b57>@?1??run@@YAHXZ@@UI@@QEAAXHV<lambda_5_699cdc353e7d8b57>@?1??run@@YAHXZ@@Z" = comdat any

define internal zeroext i1 @"lambda.12"(ptr %closure, i32 %a0) {
L0:
  %v64 = alloca ptr, align 8
  %v59 = alloca ptr, align 8
  %v68 = alloca i32, align 4
  %v70 = alloca [20 x i8], align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v64, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v59, align 8
  store i32 %a0, ptr %v68, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v70, i8 0, i64 20, i1 false)
  %t0 = load ptr, ptr %v64, align 8
  %t1 = call i32 @"lambda.7"(ptr %t0, i32 0)
  %t2 = call ptr @"?add@?$Arr@H@@QEAAAEAHXZ"(ptr %v70)
  store i32 %t1, ptr %t2, align 4
  %t3 = sext i32 0 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %v70, i64 %t4
  %t6 = load i32, ptr %t5, align 4
  %t7 = trunc i64 4 to i32
  %t8 = mul nsw i32 %t6, %t7
  %t9 = load ptr, ptr %v59, align 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t10, %t8
  store i32 %t11, ptr %t9, align 4
  ret i1 true
}

define internal zeroext i1 @"lambda.13"(ptr %closure, double %a0) {
L0:
  %v64 = alloca ptr, align 8
  %v59 = alloca ptr, align 8
  %v68 = alloca double, align 8
  %v70 = alloca [40 x i8], align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v64, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v59, align 8
  store double %a0, ptr %v68, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v70, i8 0, i64 40, i1 false)
  %t0 = load ptr, ptr %v64, align 8
  %t1 = call i32 @"lambda.7"(ptr %t0, i32 0)
  %t2 = sitofp i32 %t1 to double
  %t3 = call ptr @"?add@?$Arr@N@@QEAAAEANXZ"(ptr %v70)
  store double %t2, ptr %t3, align 8
  %t4 = sext i32 0 to i64
  %t5 = mul i64 %t4, 8
  %t6 = getelementptr inbounds i8, ptr %v70, i64 %t5
  %t7 = load double, ptr %t6, align 8
  %t8 = fptosi double %t7 to i32
  %t9 = trunc i64 8 to i32
  %t10 = mul nsw i32 %t8, %t9
  %t11 = load ptr, ptr %v59, align 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t12, %t10
  store i32 %t13, ptr %t11, align 4
  ret i1 true
}

define linkonce_odr dso_local zeroext i1 @"??$with_type@V<lambda_3_8d2e32824d274ce3>@?1??run@@YAHXZ@@@YA?A_THV<lambda_3_8d2e32824d274ce3>@?1??run@@YAHXZ@@Z"(i32 %a0, ptr %a1) comdat {
L0:
  %v12 = alloca i32, align 4
  %v13 = alloca ptr, align 8
  store i32 %a0, ptr %v12, align 4
  store ptr %a1, ptr %v13, align 8
  %t0 = load i32, ptr %v12, align 4
  switch i32 %t0, label %L4 [
    i32 0, label %L2
    i32 1, label %L3
  ]
L2:
  %t1 = load ptr, ptr %v13, align 8
  %t2 = call zeroext i1 @"lambda.12"(ptr %t1, i32 0)
  ret i1 %t2
L3:
  %t3 = load ptr, ptr %v13, align 8
  %t4 = call zeroext i1 @"lambda.13"(ptr %t3, double 0.0)
  ret i1 %t4
L4:
  ret i1 false
L1:
  unreachable
}

$"??$with_type@V<lambda_3_8d2e32824d274ce3>@?1??run@@YAHXZ@@@YA?A_THV<lambda_3_8d2e32824d274ce3>@?1??run@@YAHXZ@@Z" = comdat any

define internal zeroext i1 @"lambda.14"(ptr %closure, i32 %a0) {
L0:
  %v64 = alloca ptr, align 8
  %v59 = alloca ptr, align 8
  %v68 = alloca i32, align 4
  %v70 = alloca [20 x i8], align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v64, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v59, align 8
  store i32 %a0, ptr %v68, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v70, i8 0, i64 20, i1 false)
  %t0 = load ptr, ptr %v64, align 8
  %t1 = call i32 @"lambda.10"(ptr %t0, i32 0)
  %t2 = call ptr @"?add@?$Arr@H@@QEAAAEAHXZ"(ptr %v70)
  store i32 %t1, ptr %t2, align 4
  %t3 = sext i32 0 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %v70, i64 %t4
  %t6 = load i32, ptr %t5, align 4
  %t7 = trunc i64 4 to i32
  %t8 = mul nsw i32 %t6, %t7
  %t9 = load ptr, ptr %v59, align 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t10, %t8
  store i32 %t11, ptr %t9, align 4
  ret i1 true
}

define internal zeroext i1 @"lambda.15"(ptr %closure, double %a0) {
L0:
  %v64 = alloca ptr, align 8
  %v59 = alloca ptr, align 8
  %v68 = alloca double, align 8
  %v70 = alloca [40 x i8], align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v64, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v59, align 8
  store double %a0, ptr %v68, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v70, i8 0, i64 40, i1 false)
  %t0 = load ptr, ptr %v64, align 8
  %t1 = call i32 @"lambda.10"(ptr %t0, i32 0)
  %t2 = sitofp i32 %t1 to double
  %t3 = call ptr @"?add@?$Arr@N@@QEAAAEANXZ"(ptr %v70)
  store double %t2, ptr %t3, align 8
  %t4 = sext i32 0 to i64
  %t5 = mul i64 %t4, 8
  %t6 = getelementptr inbounds i8, ptr %v70, i64 %t5
  %t7 = load double, ptr %t6, align 8
  %t8 = fptosi double %t7 to i32
  %t9 = trunc i64 8 to i32
  %t10 = mul nsw i32 %t8, %t9
  %t11 = load ptr, ptr %v59, align 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t12, %t10
  store i32 %t13, ptr %t11, align 4
  ret i1 true
}

define linkonce_odr dso_local zeroext i1 @"??$with_type@V<lambda_3_883c47ca5639ff1f>@?1??run@@YAHXZ@@@YA?A_THV<lambda_3_883c47ca5639ff1f>@?1??run@@YAHXZ@@Z"(i32 %a0, ptr %a1) comdat {
L0:
  %v12 = alloca i32, align 4
  %v13 = alloca ptr, align 8
  store i32 %a0, ptr %v12, align 4
  store ptr %a1, ptr %v13, align 8
  %t0 = load i32, ptr %v12, align 4
  switch i32 %t0, label %L4 [
    i32 0, label %L2
    i32 1, label %L3
  ]
L2:
  %t1 = load ptr, ptr %v13, align 8
  %t2 = call zeroext i1 @"lambda.14"(ptr %t1, i32 0)
  ret i1 %t2
L3:
  %t3 = load ptr, ptr %v13, align 8
  %t4 = call zeroext i1 @"lambda.15"(ptr %t3, double 0.0)
  ret i1 %t4
L4:
  ret i1 false
L1:
  unreachable
}

$"??$with_type@V<lambda_3_883c47ca5639ff1f>@?1??run@@YAHXZ@@@YA?A_THV<lambda_3_883c47ca5639ff1f>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0S1@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v36, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v36, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0S1@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0S2@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v41 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v41, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v41, align 4
  %t3 = mul nsw i32 %t2, 2
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0S2@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"?add@?$Arr@H@@QEAAAEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 16
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t2, align 4
  %t5 = sext i32 %t3 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %t0, i64 %t6
  ret ptr %t7
}

$"?add@?$Arr@H@@QEAAAEAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?add@?$Arr@N@@QEAAAEANXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 32
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t2, align 4
  %t5 = sext i32 %t3 to i64
  %t6 = mul i64 %t5, 8
  %t7 = getelementptr inbounds i8, ptr %t0, i64 %t6
  ret ptr %t7
}

$"?add@?$Arr@N@@QEAAAEANXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

