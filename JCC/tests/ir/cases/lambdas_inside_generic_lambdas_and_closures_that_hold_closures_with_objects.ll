target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?live26@@3HA" = dso_local global i32 0, align 4

@"?made26@@3HA" = dso_local global i32 0, align 4

define internal zeroext i1 @"lambda.2"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v38 = alloca ptr, align 8
  %v40 = alloca i32, align 4
  %v41 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v38, align 8
  store i32 %a0, ptr %v40, align 4
  store i32 %a1, ptr %v41, align 4
  %t0 = load ptr, ptr %v38, align 8
  %t1 = load i32, ptr %v40, align 4
  %t2 = call i32 @"??AWeights26@@QEBAHH@Z"(ptr %t0, i32 %t1)
  %t3 = load ptr, ptr %v38, align 8
  %t4 = load i32, ptr %v41, align 4
  %t5 = call i32 @"??AWeights26@@QEBAHH@Z"(ptr %t3, i32 %t4)
  %t6 = icmp slt i32 %t2, %t5
  ret i1 %t6
}

define internal void @"lambda.1"(ptr %closure, ptr %a0, ptr %a1) {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %v38 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  store ptr %a0, ptr %v38, align 8
  store ptr %a1, ptr %v39, align 8
  %t0 = load ptr, ptr %v39, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  store i32 0, ptr %t3, align 4
  %t4 = load ptr, ptr %v39, align 8
  %t5 = sext i32 1 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %t4, i64 %t6
  store i32 1, ptr %t7, align 4
  %t8 = load ptr, ptr %v38, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %t8, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %m1, i64 8, i1 false)
  %t9 = load i64, ptr %m0, align 4
  %t10 = load ptr, ptr %v39, align 8
  call void @"??$sort26@V<lambda_2_3a33c435cd385b45>@?1??nested26@@YAHAEBUWeights26@@@Z@@@YAXPEAHV<lambda_2_3a33c435cd385b45>@?1??nested26@@YAHAEBUWeights26@@@Z@@Z"(ptr %t10, i64 %t9)
  ret void
}

define dso_local i32 @"?nested26@@YAHAEBUWeights26@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v35 = alloca ptr, align 8
  %v37 = alloca [1 x i8], align 1
  %v42 = alloca [2 x i32], align 4
  store ptr %a0, ptr %v35, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v37, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v42, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v35, align 8
  call void @"lambda.1"(ptr %v37, ptr %t0, ptr %v42)
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %v42, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = sext i32 1 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %v42, i64 %t7
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t5, %t9
  ret i32 %t10
}

define internal i32 @"lambda.5"(ptr %closure, i32 %a0) {
L0:
  %v46 = alloca ptr, align 8
  %v47 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v46, align 8
  store i32 %a0, ptr %v47, align 4
  %t0 = load ptr, ptr %v46, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v47, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"lambda.4"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v45 = alloca i32, align 4
  %v46 = alloca i32, align 4
  store i32 %a0, ptr %v45, align 4
  store i32 3, ptr %v46, align 4
  store ptr %v46, ptr %m0, align 8
  %t0 = call i32 @"lambda.5"(ptr %m0, i32 4)
  %t1 = load i32, ptr %v45, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define internal i32 @"lambda.7"(ptr %closure, i32 %a0) {
L0:
  %v46 = alloca ptr, align 8
  %v47 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v46, align 8
  store i32 %a0, ptr %v47, align 4
  %t0 = load ptr, ptr %v46, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v47, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"lambda.6"(ptr %closure, double %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v45 = alloca double, align 8
  %v46 = alloca i32, align 4
  store double %a0, ptr %v45, align 8
  store i32 3, ptr %v46, align 4
  store ptr %v46, ptr %m0, align 8
  %t0 = call i32 @"lambda.7"(ptr %m0, i32 4)
  %t1 = load double, ptr %v45, align 8
  %t2 = fptosi double %t1 to i32
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define dso_local i32 @"?unrelated26@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v44 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v44, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i32 @"lambda.4"(ptr %v44, i32 1)
  %t1 = call i32 @"lambda.6"(ptr %v44, double 0x4000000000000000)
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define internal i32 @"lambda.8"(ptr %closure, i32 %a0) {
L0:
  %v71 = alloca ptr, align 8
  %v72 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v71, align 8
  store i32 %a0, ptr %v72, align 4
  %t0 = load ptr, ptr %v71, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 100
  %t3 = load i32, ptr %v72, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define dso_local i32 @"?holds26@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v70 = alloca i32, align 4
  %v71 = alloca [4 x i8], align 4
  store i32 0, ptr %v70, align 4
  %t0 = call ptr @"??0Obj26@@QEAA@H@Z"(ptr %v71, i32 5)
  %t1 = call ptr @"??0Obj26@@QEAA@AEBU0@@Z"(ptr %m0, ptr %v71)
  %t2 = call i32 @"??$pass26@V<lambda_1>@?2??holds26@@YAHXZ@@@YAHV<lambda_1>@?2??holds26@@YAHXZ@@Z"(ptr %m0)
  store i32 %t2, ptr %v70, align 4
  call void @"??1Obj26@@QEAA@XZ"(ptr %v71)
  %t3 = load i32, ptr %v70, align 4
  %t4 = mul nsw i32 %t3, 100
  %t5 = load i32, ptr @"?live26@@3HA", align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  %t8 = load i32, ptr @"?made26@@3HA", align 4
  %t9 = icmp sgt i32 %t8, 3
  br i1 %t9, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t10 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t11 = add nsw i32 %t7, %t10
  ret i32 %t11
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v74 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v74, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v74, i8 0, i64 8, i1 false)
  store i32 5, ptr %v74, align 4
  %t0 = getelementptr inbounds i8, ptr %v74, i64 4
  store i32 3, ptr %t0, align 4
  %t1 = call i32 @"?nested26@@YAHAEBUWeights26@@@Z"(ptr %v74)
  %t2 = mul nsw i32 %t1, 1000000
  %t3 = call i32 @"?unrelated26@@YAHXZ"()
  %t4 = mul nsw i32 %t3, 100000
  %t5 = add nsw i32 %t2, %t4
  %t6 = call i32 @"?holds26@@YAHXZ"()
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

define linkonce_odr dso_local i32 @"??AWeights26@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v33, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v33, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  ret i32 %t5
}

$"??AWeights26@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local void @"??$sort26@V<lambda_2_3a33c435cd385b45>@?1??nested26@@YAHAEBUWeights26@@@Z@@@YAXPEAHV<lambda_2_3a33c435cd385b45>@?1??nested26@@YAHAEBUWeights26@@@Z@@Z"(ptr %a0, i64 %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v24 = alloca ptr, align 8
  %v25 = alloca [8 x i8], align 4
  %v28 = alloca [8 x i8], align 4
  %v29 = alloca i32, align 4
  store ptr %a0, ptr %v24, align 8
  store i64 %a1, ptr %v25, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v25, i64 8, i1 false)
  %t0 = load i64, ptr %m0, align 4
  call void @"??$wrap26@V<lambda_2_3a33c435cd385b45>@?1??nested26@@YAHAEBUWeights26@@@Z@@@YA?AU?$Wrap26@V<lambda_2_3a33c435cd385b45>@?1??nested26@@YAHAEBUWeights26@@@Z@@@V<lambda_2_3a33c435cd385b45>@?1??nested26@@YAHAEBUWeights26@@@Z@@Z"(ptr sret([8 x i8]) align 4 %v28, i64 %t0)
  %t1 = load ptr, ptr %v24, align 8
  %t2 = sext i32 0 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  %t5 = load ptr, ptr %v24, align 8
  %t6 = sext i32 1 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %t5, i64 %t7
  %t9 = call zeroext i1 @"??R?$Wrap26@V<lambda_2_3a33c435cd385b45>@?1??nested26@@YAHAEBUWeights26@@@Z@@@QEBA_NAEAH0@Z"(ptr %v28, ptr %t8, ptr %t4)
  br i1 %t9, label %L1, label %L2
L1:
  %t10 = load ptr, ptr %v24, align 8
  %t11 = sext i32 0 to i64
  %t12 = mul i64 %t11, 4
  %t13 = getelementptr inbounds i8, ptr %t10, i64 %t12
  %t14 = load i32, ptr %t13, align 4
  store i32 %t14, ptr %v29, align 4
  %t15 = load ptr, ptr %v24, align 8
  %t16 = sext i32 1 to i64
  %t17 = mul i64 %t16, 4
  %t18 = getelementptr inbounds i8, ptr %t15, i64 %t17
  %t19 = load i32, ptr %t18, align 4
  %t20 = load ptr, ptr %v24, align 8
  %t21 = sext i32 0 to i64
  %t22 = mul i64 %t21, 4
  %t23 = getelementptr inbounds i8, ptr %t20, i64 %t22
  store i32 %t19, ptr %t23, align 4
  %t24 = load i32, ptr %v29, align 4
  %t25 = load ptr, ptr %v24, align 8
  %t26 = sext i32 1 to i64
  %t27 = mul i64 %t26, 4
  %t28 = getelementptr inbounds i8, ptr %t25, i64 %t27
  store i32 %t24, ptr %t28, align 4
  br label %L2
L2:
  ret void
}

$"??$sort26@V<lambda_2_3a33c435cd385b45>@?1??nested26@@YAHAEBUWeights26@@@Z@@@YAXPEAHV<lambda_2_3a33c435cd385b45>@?1??nested26@@YAHAEBUWeights26@@@Z@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Obj26@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v53 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v53, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v53, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr @"?live26@@3HA", align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?live26@@3HA", align 4
  %t5 = load i32, ptr @"?made26@@3HA", align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr @"?made26@@3HA", align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0Obj26@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Obj26@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v55 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v55, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v55, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t1, align 4
  %t5 = load i32, ptr @"?live26@@3HA", align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr @"?live26@@3HA", align 4
  %t7 = load i32, ptr @"?made26@@3HA", align 4
  %t8 = add nsw i32 %t7, 1
  store i32 %t8, ptr @"?made26@@3HA", align 4
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??0Obj26@@QEAA@AEBU0@@Z" = comdat any

define internal i32 @"lambda.9"(ptr %closure, i32 %a0) {
L0:
  %v66 = alloca ptr, align 8
  %v63 = alloca ptr, align 8
  %v68 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v66, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v63, align 8
  store i32 %a0, ptr %v68, align 4
  %t0 = load ptr, ptr %v63, align 8
  %t1 = load i32, ptr %v68, align 4
  %t2 = call i32 @"lambda.8"(ptr %t0, i32 %t1)
  %t3 = load ptr, ptr %v66, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"??$pass26@V<lambda_1>@?2??holds26@@YAHXZ@@@YAHV<lambda_1>@?2??holds26@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v63 = alloca ptr, align 8
  %v66 = alloca i32, align 4
  %v67 = alloca [8 x i8], align 4
  store ptr %a0, ptr %v63, align 8
  store i32 2, ptr %v66, align 4
  %t0 = load i32, ptr %v66, align 4
  store i32 %t0, ptr %v67, align 4
  %t1 = getelementptr inbounds i8, ptr %v67, i64 4
  %t2 = load ptr, ptr %v63, align 8
  %t3 = call ptr @"??0Obj26@@QEAA@AEBU0@@Z"(ptr %t1, ptr %t2)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v67, i64 4, i1 false)
  %t4 = getelementptr inbounds i8, ptr %m0, i64 4
  %t5 = getelementptr inbounds i8, ptr %v67, i64 4
  %t6 = call ptr @"??0Obj26@@QEAA@AEBU0@@Z"(ptr %t4, ptr %t5)
  %t7 = call i32 @"??$call26@V<lambda_1>@?1???$pass26@V<lambda_1>@?2??holds26@@YAHXZ@@@YAHV1?2??holds26@@YAHXZ@@Z@@@YAHV<lambda_1>@?1???$pass26@V<lambda_1>@?2??holds26@@YAHXZ@@@YAHV0?2??holds26@@YAHXZ@@Z@@Z"(ptr %m0)
  %t8 = getelementptr inbounds i8, ptr %v67, i64 4
  call void @"??1Obj26@@QEAA@XZ"(ptr %t8)
  call void @"??1Obj26@@QEAA@XZ"(ptr %a0)
  ret i32 %t7
}

$"??$pass26@V<lambda_1>@?2??holds26@@YAHXZ@@@YAHV<lambda_1>@?2??holds26@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local void @"??1Obj26@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?live26@@3HA", align 4
  %t1 = add nsw i32 %t0, -1
  store i32 %t1, ptr @"?live26@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Obj26@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??$wrap26@V<lambda_2_3a33c435cd385b45>@?1??nested26@@YAHAEBUWeights26@@@Z@@@YA?AU?$Wrap26@V<lambda_2_3a33c435cd385b45>@?1??nested26@@YAHAEBUWeights26@@@Z@@@V<lambda_2_3a33c435cd385b45>@?1??nested26@@YAHAEBUWeights26@@@Z@@Z"(ptr sret([8 x i8]) align 4 %ret, i64 %a0) comdat {
L0:
  %v20 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v20, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 %v20, i64 8, i1 false)
  ret void
}

$"??$wrap26@V<lambda_2_3a33c435cd385b45>@?1??nested26@@YAHAEBUWeights26@@@Z@@@YA?AU?$Wrap26@V<lambda_2_3a33c435cd385b45>@?1??nested26@@YAHAEBUWeights26@@@Z@@@V<lambda_2_3a33c435cd385b45>@?1??nested26@@YAHAEBUWeights26@@@Z@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??R?$Wrap26@V<lambda_2_3a33c435cd385b45>@?1??nested26@@YAHAEBUWeights26@@@Z@@@QEBA_NAEAH0@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v16, align 8
  store ptr %a1, ptr %v17, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v17, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %v16, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = call zeroext i1 @"lambda.2"(ptr %t0, i32 %t4, i32 %t2)
  ret i1 %t5
}

$"??R?$Wrap26@V<lambda_2_3a33c435cd385b45>@?1??nested26@@YAHAEBUWeights26@@@Z@@@QEBA_NAEAH0@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call26@V<lambda_1>@?1???$pass26@V<lambda_1>@?2??holds26@@YAHXZ@@@YAHV1?2??holds26@@YAHXZ@@Z@@@YAHV<lambda_1>@?1???$pass26@V<lambda_1>@?2??holds26@@YAHXZ@@@YAHV0?2??holds26@@YAHXZ@@Z@@Z"(ptr %a0) comdat {
L0:
  %v59 = alloca ptr, align 8
  store ptr %a0, ptr %v59, align 8
  %t0 = load ptr, ptr %v59, align 8
  %t1 = call i32 @"lambda.9"(ptr %t0, i32 10)
  %t2 = getelementptr inbounds i8, ptr %a0, i64 4
  call void @"??1Obj26@@QEAA@XZ"(ptr %t2)
  ret i32 %t1
}

$"??$call26@V<lambda_1>@?1???$pass26@V<lambda_1>@?2??holds26@@YAHXZ@@@YAHV1?2??holds26@@YAHXZ@@Z@@@YAHV<lambda_1>@?1???$pass26@V<lambda_1>@?2??holds26@@YAHXZ@@@YAHV0?2??holds26@@YAHXZ@@Z@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

