target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?total@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %t0 = call i32 @"??$one@HDN@@YAHHDN@Z"(i32 1, i8 97, double 0x4000000000000000)
  %t1 = add nsw i32 800, 3
  %t2 = add nsw i32 %t1, 800
  %t3 = add nsw i32 %t2, 99
  %t4 = add nsw i32 %t3, 1600
  %t5 = add nsw i32 %t4, 4
  %t6 = icmp ne i32 %t0, %t5
  br i1 %t6, label %L1, label %L2
L1:
  ret i32 1
L2:
  %t7 = call i32 @"??$two@HDN@@YAHHDN@Z"(i32 1, i8 97, double 0x4000000000000000)
  %t8 = add nsw i32 2, 4
  %t9 = add nsw i32 %t8, 1
  %t10 = add nsw i32 %t9, 194
  %t11 = add nsw i32 %t10, 1
  %t12 = add nsw i32 %t11, 1
  %t13 = add nsw i32 %t12, 4
  %t14 = add nsw i32 %t13, 8
  %t15 = add nsw i32 %t14, 1
  %t16 = icmp ne i32 %t7, %t15
  br i1 %t16, label %L3, label %L4
L3:
  ret i32 2
L4:
  %t17 = call i32 @"??$five@HDN@@YAHHDN@Z"(i32 1, i8 97, double 0x4000000000000000)
  %t18 = icmp ne i32 %t17, 418
  br i1 %t18, label %L5, label %L6
L5:
  ret i32 5
L6:
  %t19 = call ptr @"??0Loud@@QEAA@H@Z"(ptr %m0, i32 2)
  %t20 = call ptr @"??0Loud@@QEAA@H@Z"(ptr %m1, i32 1)
  %t21 = call i32 @"??$three@ULoud@@U1@@@YAHAEBULoud@@0@Z"(ptr %m1, ptr %m0)
  %t22 = icmp ne i32 %t21, 45
  call void @"??1Loud@@QEAA@XZ"(ptr %m1)
  call void @"??1Loud@@QEAA@XZ"(ptr %m0)
  br i1 %t22, label %L7, label %L8
L7:
  ret i32 3
L8:
  %t23 = load i32, ptr @"?total@@3HA", align 4
  %t24 = icmp ne i32 %t23, 422
  br i1 %t24, label %L9, label %L10
L9:
  %t25 = load i32, ptr @"?total@@3HA", align 4
  ret i32 %t25
L10:
  store i32 0, ptr @"?total@@3HA", align 4
  %t26 = call ptr @"??0Loud@@QEAA@H@Z"(ptr %m2, i32 2)
  %t27 = call ptr @"??0Loud@@QEAA@H@Z"(ptr %m3, i32 1)
  %t28 = call i32 @"??$four@ULoud@@U1@@@YAHAEBULoud@@0@Z"(ptr %m3, ptr %m2)
  %t29 = icmp ne i32 %t28, 12
  call void @"??1Loud@@QEAA@XZ"(ptr %m3)
  call void @"??1Loud@@QEAA@XZ"(ptr %m2)
  br i1 %t29, label %L11, label %L12
L11:
  ret i32 4
L12:
  %t30 = load i32, ptr @"?total@@3HA", align 4
  %t31 = icmp ne i32 %t30, 2422
  br i1 %t31, label %L13, label %L14
L13:
  %t32 = load i32, ptr @"?total@@3HA", align 4
  ret i32 %t32
L14:
  ret i32 0
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v69 = alloca ptr, align 8
  %v28 = alloca [8 x i8], align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v69, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v28, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v69, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %v28, align 4
  %t2 = getelementptr inbounds i8, ptr %v28, i64 4
  store i32 2, ptr %t2, align 4
  %t3 = trunc i64 8 to i32
  %t4 = mul nsw i32 %t3, 100
  %t5 = load i32, ptr %v28, align 4
  %t6 = add nsw i32 %t4, %t5
  %t7 = getelementptr inbounds i8, ptr %v28, i64 4
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %v70 = alloca ptr, align 8
  %v28 = alloca [8 x i8], align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v70, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v28, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v70, align 8
  %t1 = load i8, ptr %t0, align 1
  store i8 %t1, ptr %v28, align 1
  %t2 = getelementptr inbounds i8, ptr %v28, i64 4
  store i32 2, ptr %t2, align 4
  %t3 = trunc i64 8 to i32
  %t4 = mul nsw i32 %t3, 100
  %t5 = load i8, ptr %v28, align 1
  %t6 = sext i8 %t5 to i32
  %t7 = add nsw i32 %t4, %t6
  %t8 = getelementptr inbounds i8, ptr %v28, i64 4
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t7, %t9
  ret i32 %t10
}

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %v71 = alloca ptr, align 8
  %v28 = alloca [16 x i8], align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v71, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v28, i8 0, i64 16, i1 false)
  %t0 = load ptr, ptr %v71, align 8
  %t1 = load double, ptr %t0, align 8
  store double %t1, ptr %v28, align 8
  %t2 = getelementptr inbounds i8, ptr %v28, i64 8
  store i32 2, ptr %t2, align 4
  %t3 = trunc i64 16 to i32
  %t4 = mul nsw i32 %t3, 100
  %t5 = load double, ptr %v28, align 8
  %t6 = fptosi double %t5 to i32
  %t7 = add nsw i32 %t4, %t6
  %t8 = getelementptr inbounds i8, ptr %v28, i64 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t7, %t9
  ret i32 %t10
}

define linkonce_odr dso_local i32 @"??$one@HDN@@YAHHDN@Z"(i32 %a0, i8 %a1, double %a2) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %v69 = alloca i32, align 4
  %v70 = alloca i8, align 1
  %v71 = alloca double, align 8
  store i32 %a0, ptr %v69, align 4
  store i8 %a1, ptr %v70, align 1
  store double %a2, ptr %v71, align 8
  store ptr %v69, ptr %m0, align 8
  %t0 = call i32 @"lambda.0"(ptr %m0)
  %t1 = add nsw i32 0, %t0
  store ptr %v70, ptr %m1, align 8
  %t2 = call i32 @"lambda.1"(ptr %m1)
  %t3 = add nsw i32 %t1, %t2
  store ptr %v71, ptr %m2, align 8
  %t4 = call i32 @"lambda.2"(ptr %m2)
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

$"??$one@HDN@@YAHHDN@Z" = comdat any

define internal i32 @"lambda.4"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v69 = alloca ptr, align 8
  %v33 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v69, align 8
  store i32 %a0, ptr %v33, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = load ptr, ptr %v69, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  %t2 = call i32 @"?get@L@?1???$?RHHH@<lambda_1>@?1???$two@HDN@@YAHHDN@Z@QEBA@H@Z@QEAAHXZ"(ptr %m0)
  %t3 = trunc i64 4 to i32
  %t4 = add nsw i32 %t2, %t3
  %t5 = load i32, ptr %v33, align 4
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define internal i32 @"lambda.6"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v70 = alloca ptr, align 8
  %v33 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v70, align 8
  store i32 %a0, ptr %v33, align 4
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 1, i1 false)
  %t0 = load ptr, ptr %v70, align 8
  %t1 = load i8, ptr %t0, align 1
  store i8 %t1, ptr %m0, align 1
  %t2 = call i32 @"?get@L@?1???$?RDHD@<lambda_1>@?1???$two@HDN@@YAHHDN@Z@QEBA@H@Z@QEAAHXZ"(ptr %m0)
  %t3 = trunc i64 1 to i32
  %t4 = add nsw i32 %t2, %t3
  %t5 = load i32, ptr %v33, align 4
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define internal i32 @"lambda.8"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v71 = alloca ptr, align 8
  %v33 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v71, align 8
  store i32 %a0, ptr %v33, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v71, align 8
  %t1 = load double, ptr %t0, align 8
  store double %t1, ptr %m0, align 8
  %t2 = call i32 @"?get@L@?1???$?RNHN@<lambda_1>@?1???$two@HDN@@YAHHDN@Z@QEBA@H@Z@QEAAHXZ"(ptr %m0)
  %t3 = trunc i64 8 to i32
  %t4 = add nsw i32 %t2, %t3
  %t5 = load i32, ptr %v33, align 4
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"??$two@HDN@@YAHHDN@Z"(i32 %a0, i8 %a1, double %a2) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %v69 = alloca i32, align 4
  %v70 = alloca i8, align 1
  %v71 = alloca double, align 8
  store i32 %a0, ptr %v69, align 4
  store i8 %a1, ptr %v70, align 1
  store double %a2, ptr %v71, align 8
  store ptr %v69, ptr %m0, align 8
  %t0 = call i32 @"lambda.4"(ptr %m0, i32 1)
  %t1 = add nsw i32 0, %t0
  store ptr %v70, ptr %m1, align 8
  %t2 = call i32 @"lambda.6"(ptr %m1, i32 1)
  %t3 = add nsw i32 %t1, %t2
  store ptr %v71, ptr %m2, align 8
  %t4 = call i32 @"lambda.8"(ptr %m2, i32 1)
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

$"??$two@HDN@@YAHHDN@Z" = comdat any

define internal void @"lambda.9"(ptr %closure) {
L0:
  %v63 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v63, align 8
  %t0 = load ptr, ptr %v63, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = call i32 @"?size@L@?1???$?RH@<lambda_1>@?1???$five@HDN@@YAHHDN@Z@QEBA@XZ@SAHXZ"()
  %t4 = add nsw i32 %t2, %t3
  %t5 = load ptr, ptr %v63, align 8
  store i32 %t4, ptr %t5, align 4
  ret void
}

define internal void @"lambda.10"(ptr %closure) {
L0:
  %v63 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v63, align 8
  %t0 = load ptr, ptr %v63, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = call i32 @"?size@L@?1???$?RD@<lambda_1>@?1???$five@HDN@@YAHHDN@Z@QEBA@XZ@SAHXZ"()
  %t4 = add nsw i32 %t2, %t3
  %t5 = load ptr, ptr %v63, align 8
  store i32 %t4, ptr %t5, align 4
  ret void
}

define internal void @"lambda.11"(ptr %closure) {
L0:
  %v63 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v63, align 8
  %t0 = load ptr, ptr %v63, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = call i32 @"?size@L@?1???$?RN@<lambda_1>@?1???$five@HDN@@YAHHDN@Z@QEBA@XZ@SAHXZ"()
  %t4 = add nsw i32 %t2, %t3
  %t5 = load ptr, ptr %v63, align 8
  store i32 %t4, ptr %t5, align 4
  ret void
}

define linkonce_odr dso_local i32 @"??$five@HDN@@YAHHDN@Z"(i32 %a0, i8 %a1, double %a2) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %v69 = alloca i32, align 4
  %v70 = alloca i8, align 1
  %v71 = alloca double, align 8
  %v63 = alloca i32, align 4
  store i32 %a0, ptr %v69, align 4
  store i8 %a1, ptr %v70, align 1
  store double %a2, ptr %v71, align 8
  store i32 0, ptr %v63, align 4
  store ptr %v63, ptr %m0, align 8
  call void @"lambda.9"(ptr %m0)
  store ptr %v63, ptr %m1, align 8
  call void @"lambda.10"(ptr %m1)
  store ptr %v63, ptr %m2, align 8
  call void @"lambda.11"(ptr %m2)
  %t0 = load i32, ptr %v63, align 4
  ret i32 %t0
}

$"??$five@HDN@@YAHHDN@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Loud@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v15, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr @"?total@@3HA", align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?total@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Loud@@QEAA@H@Z" = comdat any

define internal void @"lambda.12"(ptr %closure) {
L0:
  %v69 = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  %v47 = alloca [8 x i8], align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v69, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v42, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v47, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v69, align 8
  %t1 = call ptr @"??0Loud@@QEAA@AEBU0@@Z"(ptr %v47, ptr %t0)
  %t2 = getelementptr inbounds i8, ptr %v47, i64 4
  store i32 3, ptr %t2, align 4
  %t3 = load ptr, ptr %v42, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = load i32, ptr %v47, align 4
  %t7 = add nsw i32 %t5, %t6
  %t8 = getelementptr inbounds i8, ptr %v47, i64 4
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t7, %t9
  %t11 = load ptr, ptr %v42, align 8
  store i32 %t10, ptr %t11, align 4
  call void @"??1Loud@@QEAA@XZ"(ptr %v47)
  ret void
}

define internal void @"lambda.13"(ptr %closure) {
L0:
  %v70 = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  %v47 = alloca [8 x i8], align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v70, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v42, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v47, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v70, align 8
  %t1 = call ptr @"??0Loud@@QEAA@AEBU0@@Z"(ptr %v47, ptr %t0)
  %t2 = getelementptr inbounds i8, ptr %v47, i64 4
  store i32 3, ptr %t2, align 4
  %t3 = load ptr, ptr %v42, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = load i32, ptr %v47, align 4
  %t7 = add nsw i32 %t5, %t6
  %t8 = getelementptr inbounds i8, ptr %v47, i64 4
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t7, %t9
  %t11 = load ptr, ptr %v42, align 8
  store i32 %t10, ptr %t11, align 4
  call void @"??1Loud@@QEAA@XZ"(ptr %v47)
  ret void
}

define linkonce_odr dso_local i32 @"??$three@ULoud@@U1@@@YAHAEBULoud@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %v69 = alloca ptr, align 8
  %v70 = alloca ptr, align 8
  %v42 = alloca i32, align 4
  store ptr %a0, ptr %v69, align 8
  store ptr %a1, ptr %v70, align 8
  store i32 0, ptr %v42, align 4
  %t0 = load ptr, ptr %v69, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v42, ptr %t1, align 8
  call void @"lambda.12"(ptr %m0)
  %t2 = load ptr, ptr %v70, align 8
  store ptr %t2, ptr %m1, align 8
  %t3 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr %v42, ptr %t3, align 8
  call void @"lambda.13"(ptr %m1)
  %t4 = load i32, ptr %v42, align 4
  ret i32 %t4
}

$"??$three@ULoud@@U1@@@YAHAEBULoud@@0@Z" = comdat any

define linkonce_odr dso_local void @"??1Loud@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?total@@3HA", align 4
  %t1 = add nsw i32 %t0, 100
  store i32 %t1, ptr @"?total@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Loud@@QEAA@XZ" = comdat any

define internal void @"lambda.14"(ptr %closure) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v52 = alloca ptr, align 8
  %v69 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v52, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v69, align 8
  %t0 = load ptr, ptr %v52, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %v69, align 8
  %t4 = call ptr @"??0L@?1???$?RULoud@@AEBU0@@<lambda_1>@?1???$four@ULoud@@U1@@@YAHAEBULoud@@0@Z@QEBA@XZ@QEAA@0@Z"(ptr %m0, ptr %t3)
  %t5 = load i32, ptr %m0, align 4
  %t6 = add nsw i32 %t2, %t5
  %t7 = load ptr, ptr %v52, align 8
  store i32 %t6, ptr %t7, align 4
  call void @"??1L@?1???$?RULoud@@AEBU0@@<lambda_1>@?1???$four@ULoud@@U1@@@YAHAEBULoud@@0@Z@QEBA@XZ@QEAA@XZ"(ptr %m0)
  ret void
}

define internal void @"lambda.15"(ptr %closure) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v52 = alloca ptr, align 8
  %v70 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v52, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v70, align 8
  %t0 = load ptr, ptr %v52, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %v70, align 8
  %t4 = call ptr @"??0L@?1???$?RULoud@@AEBU0@@<lambda_1>@?1???$four@ULoud@@U1@@@YAHAEBULoud@@0@Z@QEBA@XZ@QEAA@0@Z"(ptr %m0, ptr %t3)
  %t5 = load i32, ptr %m0, align 4
  %t6 = add nsw i32 %t2, %t5
  %t7 = load ptr, ptr %v52, align 8
  store i32 %t6, ptr %t7, align 4
  call void @"??1L@?1???$?RULoud@@AEBU0@@<lambda_1>@?1???$four@ULoud@@U1@@@YAHAEBULoud@@0@Z@QEBA@XZ@QEAA@XZ"(ptr %m0)
  ret void
}

define linkonce_odr dso_local i32 @"??$four@ULoud@@U1@@@YAHAEBULoud@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %v69 = alloca ptr, align 8
  %v70 = alloca ptr, align 8
  %v52 = alloca i32, align 4
  store ptr %a0, ptr %v69, align 8
  store ptr %a1, ptr %v70, align 8
  store i32 0, ptr %v52, align 4
  store ptr %v52, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  %t1 = load ptr, ptr %v69, align 8
  store ptr %t1, ptr %t0, align 8
  call void @"lambda.14"(ptr %m0)
  store ptr %v52, ptr %m1, align 8
  %t2 = getelementptr inbounds i8, ptr %m1, i64 8
  %t3 = load ptr, ptr %v70, align 8
  store ptr %t3, ptr %t2, align 8
  call void @"lambda.15"(ptr %m1)
  %t4 = load i32, ptr %v52, align 4
  ret i32 %t4
}

$"??$four@ULoud@@U1@@@YAHAEBULoud@@0@Z" = comdat any

define linkonce_odr dso_local i32 @"?get@L@?1???$?RHHH@<lambda_1>@?1???$two@HDN@@YAHHDN@Z@QEBA@H@Z@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

$"?get@L@?1???$?RHHH@<lambda_1>@?1???$two@HDN@@YAHHDN@Z@QEBA@H@Z@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?get@L@?1???$?RDHD@<lambda_1>@?1???$two@HDN@@YAHHDN@Z@QEBA@H@Z@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = mul nsw i32 %t2, 2
  ret i32 %t3
}

$"?get@L@?1???$?RDHD@<lambda_1>@?1???$two@HDN@@YAHHDN@Z@QEBA@H@Z@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?get@L@?1???$?RNHN@<lambda_1>@?1???$two@HDN@@YAHHDN@Z@QEBA@H@Z@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load double, ptr %t0, align 8
  %t2 = fptosi double %t1 to i32
  %t3 = mul nsw i32 %t2, 2
  ret i32 %t3
}

$"?get@L@?1???$?RNHN@<lambda_1>@?1???$two@HDN@@YAHHDN@Z@QEBA@H@Z@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?size@L@?1???$?RH@<lambda_1>@?1???$five@HDN@@YAHHDN@Z@QEBA@XZ@SAHXZ"() comdat {
L0:
  %t0 = trunc i64 4 to i32
  ret i32 %t0
}

$"?size@L@?1???$?RH@<lambda_1>@?1???$five@HDN@@YAHHDN@Z@QEBA@XZ@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?size@L@?1???$?RD@<lambda_1>@?1???$five@HDN@@YAHHDN@Z@QEBA@XZ@SAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"?size@L@?1???$?RD@<lambda_1>@?1???$five@HDN@@YAHHDN@Z@QEBA@XZ@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?size@L@?1???$?RN@<lambda_1>@?1???$five@HDN@@YAHHDN@Z@QEBA@XZ@SAHXZ"() comdat {
L0:
  %t0 = trunc i64 8 to i32
  ret i32 %t0
}

$"?size@L@?1???$?RN@<lambda_1>@?1???$five@HDN@@YAHHDN@Z@QEBA@XZ@SAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0Loud@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v17, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load i32, ptr @"?total@@3HA", align 4
  %t5 = add nsw i32 %t4, 10
  store i32 %t5, ptr @"?total@@3HA", align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Loud@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0L@?1???$?RULoud@@AEBU0@@<lambda_1>@?1???$four@ULoud@@U1@@@YAHAEBULoud@@0@Z@QEBA@XZ@QEAA@0@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v56 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v56, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v56, align 8
  %t3 = call ptr @"??0Loud@@QEAA@AEBU0@@Z"(ptr %t1, ptr %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0L@?1???$?RULoud@@AEBU0@@<lambda_1>@?1???$four@ULoud@@U1@@@YAHAEBULoud@@0@Z@QEBA@XZ@QEAA@0@Z" = comdat any

define linkonce_odr dso_local void @"??1L@?1???$?RULoud@@AEBU0@@<lambda_1>@?1???$four@ULoud@@U1@@@YAHAEBULoud@@0@Z@QEBA@XZ@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?total@@3HA", align 4
  %t1 = add nsw i32 %t0, 1000
  store i32 %t1, ptr @"?total@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  call void @"??1Loud@@QEAA@XZ"(ptr %t2)
  ret void
}

$"??1L@?1???$?RULoud@@AEBU0@@<lambda_1>@?1???$four@ULoud@@U1@@@YAHAEBULoud@@0@Z@QEBA@XZ@QEAA@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

