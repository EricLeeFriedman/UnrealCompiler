target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?total@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$a@HDN@@YAHHDN@Z"(i32 1, i8 97, double 0x4000000000000000)
  %t1 = mul nsw i32 3, 34
  %t2 = add nsw i32 %t1, 4
  %t3 = add nsw i32 %t2, 1
  %t4 = add nsw i32 %t3, 8
  %t5 = icmp ne i32 %t0, %t4
  br i1 %t5, label %L1, label %L2
L1:
  ret i32 1
L2:
  %t6 = call i32 @"??$b@$00$01$02@@YAHXZ"()
  %t7 = add nsw i32 4, 16
  %t8 = add nsw i32 %t7, 36
  %t9 = icmp ne i32 %t6, %t8
  br i1 %t9, label %L3, label %L4
L3:
  ret i32 2
L4:
  %t10 = call i32 @"??$b2@$00$01@@YAHXZ"()
  %t11 = icmp ne i32 %t10, 35
  br i1 %t11, label %L5, label %L6
L5:
  ret i32 3
L6:
  %t12 = call i32 @"??$c@HDN@@YAHHDN@Z"(i32 1, i8 97, double 0x4000000000000000)
  %t13 = icmp ne i32 %t12, 100
  br i1 %t13, label %L7, label %L8
L7:
  ret i32 4
L8:
  %t14 = call i32 @"??$d@DHN@?$D@HD_J@@SAHDHN@Z"(i8 97, i32 2, double 0x4008000000000000)
  %t15 = add nsw i32 40, 97
  %t16 = add nsw i32 %t15, 10
  %t17 = add nsw i32 %t16, 2
  %t18 = add nsw i32 %t17, 80
  %t19 = add nsw i32 %t18, 3
  %t20 = icmp ne i32 %t14, %t19
  br i1 %t20, label %L9, label %L10
L9:
  ret i32 5
L10:
  %t21 = call i32 @"??$e@HMN@@YAHHMN@Z"(i32 1, float 0x4000000000000000, double 0x4008000000000000)
  %t22 = icmp ne i32 %t21, 12
  br i1 %t22, label %L12, label %L11
L11:
  %t23 = load i32, ptr @"?total@@3HA", align 4
  %t24 = icmp ne i32 %t23, 16
  br label %L12
L12:
  %t25 = phi i1 [ true, %L10 ], [ %t24, %L11 ]
  br i1 %t25, label %L13, label %L14
L13:
  ret i32 6
L14:
  %t26 = call i32 @"??$f@HDN@@YAHHDN@Z"(i32 1, i8 97, double 0x4000000000000000)
  %t27 = icmp ne i32 %t26, 418
  br i1 %t27, label %L15, label %L16
L15:
  ret i32 7
L16:
  %t28 = call i32 @"??$g@HDN@@YAHHDN@Z"(i32 1, i8 97, double 0x4000000000000000)
  %t29 = icmp ne i32 %t28, 90317
  br i1 %t29, label %L17, label %L18
L17:
  ret i32 8
L18:
  %t30 = call i32 @"??$h@HDN@@YAHHDN@Z"(i32 1, i8 97, double 0x4000000000000000)
  %t31 = add nsw i32 5, 2
  %t32 = add nsw i32 %t31, 9
  %t33 = icmp ne i32 %t30, %t32
  br i1 %t33, label %L19, label %L20
L19:
  ret i32 9
L20:
  %t34 = call i32 @"??$i@HDN@@YAHHDN@Z"(i32 1, i8 97, double 0x4000000000000000)
  %t35 = icmp ne i32 %t34, 9
  br i1 %t35, label %L21, label %L22
L21:
  ret i32 10
L22:
  %t36 = call i32 @"??$j@HDN@@YAHHDN@Z"(i32 1, i8 97, double 0x4000000000000000)
  %t37 = icmp ne i32 %t36, 418
  br i1 %t37, label %L23, label %L24
L23:
  ret i32 11
L24:
  ret i32 0
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v141 = alloca ptr, align 8
  %v142 = alloca ptr, align 8
  %v143 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v141, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v142, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 16
  %r2 = load ptr, ptr %c2, align 8
  store ptr %r2, ptr %v143, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = load ptr, ptr %v141, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  %t2 = call i32 @"?n@L@?1???$?RHH@<lambda_1>@?1???$a@HDN@@YAHHDN@Z@QEBA@XZ@QEAAHXZ"(ptr %m0)
  %t3 = trunc i64 4 to i32
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v141 = alloca ptr, align 8
  %v142 = alloca ptr, align 8
  %v143 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v141, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v142, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 16
  %r2 = load ptr, ptr %c2, align 8
  store ptr %r2, ptr %v143, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 1, i1 false)
  %t0 = load ptr, ptr %v142, align 8
  %t1 = load i8, ptr %t0, align 1
  store i8 %t1, ptr %m0, align 1
  %t2 = call i32 @"?n@L@?1???$?RDD@<lambda_1>@?1???$a@HDN@@YAHHDN@Z@QEBA@XZ@QEAAHXZ"(ptr %m0)
  %t3 = trunc i64 1 to i32
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v141 = alloca ptr, align 8
  %v142 = alloca ptr, align 8
  %v143 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v141, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v142, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 16
  %r2 = load ptr, ptr %c2, align 8
  store ptr %r2, ptr %v143, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v143, align 8
  %t1 = load double, ptr %t0, align 8
  store double %t1, ptr %m0, align 8
  %t2 = call i32 @"?n@L@?1???$?RNN@<lambda_1>@?1???$a@HDN@@YAHHDN@Z@QEBA@XZ@QEAAHXZ"(ptr %m0)
  %t3 = trunc i64 8 to i32
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define linkonce_odr dso_local i32 @"??$a@HDN@@YAHHDN@Z"(i32 %a0, i8 %a1, double %a2) comdat {
L0:
  %m0 = alloca [24 x i8], align 8
  %m1 = alloca [24 x i8], align 8
  %m2 = alloca [24 x i8], align 8
  %v141 = alloca i32, align 4
  %v142 = alloca i8, align 1
  %v143 = alloca double, align 8
  store i32 %a0, ptr %v141, align 4
  store i8 %a1, ptr %v142, align 1
  store double %a2, ptr %v143, align 8
  store ptr %v141, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v142, ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 16
  store ptr %v143, ptr %t1, align 8
  %t2 = call i32 @"lambda.0"(ptr %m0)
  %t3 = add nsw i32 0, %t2
  store ptr %v141, ptr %m1, align 8
  %t4 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr %v142, ptr %t4, align 8
  %t5 = getelementptr inbounds i8, ptr %m1, i64 16
  store ptr %v143, ptr %t5, align 8
  %t6 = call i32 @"lambda.1"(ptr %m1)
  %t7 = add nsw i32 %t3, %t6
  store ptr %v141, ptr %m2, align 8
  %t8 = getelementptr inbounds i8, ptr %m2, i64 8
  store ptr %v142, ptr %t8, align 8
  %t9 = getelementptr inbounds i8, ptr %m2, i64 16
  store ptr %v143, ptr %t9, align 8
  %t10 = call i32 @"lambda.2"(ptr %m2)
  %t11 = add nsw i32 %t7, %t10
  ret i32 %t11
}

$"??$a@HDN@@YAHHDN@Z" = comdat any

define internal i32 @"lambda.3"(ptr %closure) {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = call i32 @"?get@L@?1???$?R$00@<lambda_1>@?1???$b@$00$01$02@@YAHXZ@QEBA@XZ@QEAAHXZ"(ptr %m0)
  %t1 = trunc i64 4 to i32
  %t2 = mul nsw i32 %t0, %t1
  ret i32 %t2
}

define internal i32 @"lambda.4"(ptr %closure) {
L0:
  %m0 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  %t0 = call i32 @"?get@L@?1???$?R$01@<lambda_1>@?1???$b@$00$01$02@@YAHXZ@QEBA@XZ@QEAAHXZ"(ptr %m0)
  %t1 = trunc i64 8 to i32
  %t2 = mul nsw i32 %t0, %t1
  ret i32 %t2
}

define internal i32 @"lambda.5"(ptr %closure) {
L0:
  %m0 = alloca [12 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 12, i1 false)
  %t0 = call i32 @"?get@L@?1???$?R$02@<lambda_1>@?1???$b@$00$01$02@@YAHXZ@QEBA@XZ@QEAAHXZ"(ptr %m0)
  %t1 = trunc i64 12 to i32
  %t2 = mul nsw i32 %t0, %t1
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"??$b@$00$01$02@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %t0 = call i32 @"lambda.3"(ptr %m0)
  %t1 = add nsw i32 0, %t0
  %t2 = call i32 @"lambda.4"(ptr %m1)
  %t3 = add nsw i32 %t1, %t2
  %t4 = call i32 @"lambda.5"(ptr %m2)
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

$"??$b@$00$01$02@@YAHXZ" = comdat any

define internal void @"lambda.6"(ptr %closure) {
L0:
  %v39 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v39, align 8
  %t0 = load ptr, ptr %v39, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t2, 2
  %t4 = sext i8 1 to i32
  %t5 = add nsw i32 %t3, %t4
  %t6 = load ptr, ptr %v39, align 8
  store i32 %t5, ptr %t6, align 4
  ret void
}

define internal void @"lambda.7"(ptr %closure) {
L0:
  %v39 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v39, align 8
  %t0 = load ptr, ptr %v39, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t2, 3
  %t4 = sext i8 2 to i32
  %t5 = add nsw i32 %t3, %t4
  %t6 = load ptr, ptr %v39, align 8
  store i32 %t5, ptr %t6, align 4
  ret void
}

define linkonce_odr dso_local i32 @"??$b2@$00$01@@YAHXZ"() comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v39 = alloca i32, align 4
  store i32 0, ptr %v39, align 4
  store ptr %v39, ptr %m0, align 8
  call void @"lambda.6"(ptr %m0)
  store ptr %v39, ptr %m1, align 8
  call void @"lambda.7"(ptr %m1)
  %t0 = load i32, ptr %v39, align 4
  ret i32 %t0
}

$"??$b2@$00$01@@YAHXZ" = comdat any

define internal i64 @"lambda.8"(ptr %closure) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v143 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v143, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v143, align 8
  %t1 = load double, ptr %t0, align 8
  store double %t1, ptr %m0, align 8
  %t2 = load i64, ptr %m0, align 8
  ret i64 %t2
}

define internal i8 @"lambda.9"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v142 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v142, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 1, i1 false)
  %t0 = load ptr, ptr %v142, align 8
  %t1 = load i8, ptr %t0, align 1
  store i8 %t1, ptr %m0, align 1
  %t2 = load i8, ptr %m0, align 1
  ret i8 %t2
}

define internal i32 @"lambda.10"(ptr %closure) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v141 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v141, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = load ptr, ptr %v141, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  %t2 = load i32, ptr %m0, align 4
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"??$c@HDN@@YAHHDN@Z"(i32 %a0, i8 %a1, double %a2) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [8 x i8], align 8
  %v141 = alloca i32, align 4
  %v142 = alloca i8, align 1
  %v143 = alloca double, align 8
  store i32 %a0, ptr %v141, align 4
  store i8 %a1, ptr %v142, align 1
  store double %a2, ptr %v143, align 8
  store ptr %v143, ptr %m1, align 8
  %t0 = call i64 @"lambda.8"(ptr %m1)
  store i64 %t0, ptr %m0, align 8
  %t1 = load i64, ptr %m0, align 8
  store ptr %v142, ptr %m3, align 8
  %t2 = call i8 @"lambda.9"(ptr %m3)
  store i8 %t2, ptr %m2, align 1
  %t3 = load i8, ptr %m2, align 1
  store ptr %v141, ptr %m5, align 8
  %t4 = call i32 @"lambda.10"(ptr %m5)
  store i32 %t4, ptr %m4, align 4
  %t5 = load i32, ptr %m4, align 4
  %t6 = call i32 @"??$sum@UL@?1???$?RHH@<lambda_1>@?1???$c@HDN@@YAHHDN@Z@QEBA@XZ@U1?1???$?RDD@2?1???$c@HDN@@YAHHDN@Z@QEBA@XZ@U1?1???$?RNN@2?1???$c@HDN@@YAHHDN@Z@QEBA@XZ@@@YAHUL@?1???$?RHH@<lambda_1>@?1???$c@HDN@@YAHHDN@Z@QEBA@XZ@U0?1???$?RDD@1?1???$c@HDN@@YAHHDN@Z@QEBA@XZ@U0?1???$?RNN@1?1???$c@HDN@@YAHHDN@Z@QEBA@XZ@@Z"(i32 %t5, i8 %t3, i64 %t1)
  ret i32 %t6
}

$"??$c@HDN@@YAHHDN@Z" = comdat any

define internal i32 @"lambda.11"(ptr %closure) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v141 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v141, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  %t0 = trunc i64 4 to i32
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load ptr, ptr %v141, align 8
  %t3 = load i8, ptr %t2, align 1
  store i8 %t3, ptr %t1, align 1
  %t4 = call i32 @"?get@L@?1???$?RHDD@<lambda_1>@?1???$d@DHN@?$D@HD_J@@SAHDHN@Z@QEBA@XZ@QEBAHXZ"(ptr %m0)
  ret i32 %t4
}

define internal i32 @"lambda.12"(ptr %closure) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v142 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v142, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  %t0 = trunc i64 1 to i8
  store i8 %t0, ptr %m0, align 1
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load ptr, ptr %v142, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = call i32 @"?get@L@?1???$?RDHH@<lambda_1>@?1???$d@DHN@?$D@HD_J@@SAHDHN@Z@QEBA@XZ@QEBAHXZ"(ptr %m0)
  ret i32 %t4
}

define internal i32 @"lambda.13"(ptr %closure) {
L0:
  %m0 = alloca [16 x i8], align 8
  %v143 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v143, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  store i64 8, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  %t1 = load ptr, ptr %v143, align 8
  %t2 = load double, ptr %t1, align 8
  store double %t2, ptr %t0, align 8
  %t3 = call i32 @"?get@L@?1???$?R_JNN@<lambda_1>@?1???$d@DHN@?$D@HD_J@@SAHDHN@Z@QEBA@XZ@QEBAHXZ"(ptr %m0)
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"??$d@DHN@?$D@HD_J@@SAHDHN@Z"(i8 %a0, i32 %a1, double %a2) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %v141 = alloca i8, align 1
  %v142 = alloca i32, align 4
  %v143 = alloca double, align 8
  store i8 %a0, ptr %v141, align 1
  store i32 %a1, ptr %v142, align 4
  store double %a2, ptr %v143, align 8
  store ptr %v141, ptr %m0, align 8
  %t0 = call i32 @"lambda.11"(ptr %m0)
  %t1 = add nsw i32 0, %t0
  store ptr %v142, ptr %m1, align 8
  %t2 = call i32 @"lambda.12"(ptr %m1)
  %t3 = add nsw i32 %t1, %t2
  store ptr %v143, ptr %m2, align 8
  %t4 = call i32 @"lambda.13"(ptr %m2)
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

$"??$d@DHN@?$D@HD_J@@SAHDHN@Z" = comdat any

define internal void @"lambda.14"(ptr %closure) {
L0:
  %v141 = alloca ptr, align 8
  %v73 = alloca ptr, align 8
  %v81 = alloca [16 x i8], align 8
  %v82 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v141, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v73, align 8
  %t0 = load ptr, ptr %v141, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call ptr @"??0S@?1???$?RHH@<lambda_1>@?1???$e@HMN@@YAHHMN@Z@QEBA@XZ@QEAA@H@Z"(ptr %v81, i32 %t1)
  store ptr %v81, ptr %v82, align 8
  %t3 = load ptr, ptr %v82, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = getelementptr inbounds ptr, ptr %t4, i64 0
  %t6 = load ptr, ptr %t5, align 8
  %t7 = call i32 %t6(ptr %t3)
  %t8 = load ptr, ptr %v73, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t9, %t7
  store i32 %t10, ptr %t8, align 4
  call void @"??1S@?1???$?RHH@<lambda_1>@?1???$e@HMN@@YAHHMN@Z@QEBA@XZ@UEAA@XZ"(ptr %v81)
  ret void
}

define internal void @"lambda.15"(ptr %closure) {
L0:
  %v142 = alloca ptr, align 8
  %v73 = alloca ptr, align 8
  %v81 = alloca [16 x i8], align 8
  %v82 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v142, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v73, align 8
  %t0 = load ptr, ptr %v142, align 8
  %t1 = load float, ptr %t0, align 4
  %t2 = call ptr @"??0S@?1???$?RMM@<lambda_1>@?1???$e@HMN@@YAHHMN@Z@QEBA@XZ@QEAA@M@Z"(ptr %v81, float %t1)
  store ptr %v81, ptr %v82, align 8
  %t3 = load ptr, ptr %v82, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = getelementptr inbounds ptr, ptr %t4, i64 0
  %t6 = load ptr, ptr %t5, align 8
  %t7 = call i32 %t6(ptr %t3)
  %t8 = load ptr, ptr %v73, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t9, %t7
  store i32 %t10, ptr %t8, align 4
  call void @"??1S@?1???$?RMM@<lambda_1>@?1???$e@HMN@@YAHHMN@Z@QEBA@XZ@UEAA@XZ"(ptr %v81)
  ret void
}

define internal void @"lambda.16"(ptr %closure) {
L0:
  %v143 = alloca ptr, align 8
  %v73 = alloca ptr, align 8
  %v81 = alloca [16 x i8], align 8
  %v82 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v143, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v73, align 8
  %t0 = load ptr, ptr %v143, align 8
  %t1 = load double, ptr %t0, align 8
  %t2 = call ptr @"??0S@?1???$?RNN@<lambda_1>@?1???$e@HMN@@YAHHMN@Z@QEBA@XZ@QEAA@N@Z"(ptr %v81, double %t1)
  store ptr %v81, ptr %v82, align 8
  %t3 = load ptr, ptr %v82, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = getelementptr inbounds ptr, ptr %t4, i64 0
  %t6 = load ptr, ptr %t5, align 8
  %t7 = call i32 %t6(ptr %t3)
  %t8 = load ptr, ptr %v73, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t9, %t7
  store i32 %t10, ptr %t8, align 4
  call void @"??1S@?1???$?RNN@<lambda_1>@?1???$e@HMN@@YAHHMN@Z@QEBA@XZ@UEAA@XZ"(ptr %v81)
  ret void
}

define linkonce_odr dso_local i32 @"??$e@HMN@@YAHHMN@Z"(i32 %a0, float %a1, double %a2) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %v141 = alloca i32, align 4
  %v142 = alloca float, align 4
  %v143 = alloca double, align 8
  %v73 = alloca i32, align 4
  store i32 %a0, ptr %v141, align 4
  store float %a1, ptr %v142, align 4
  store double %a2, ptr %v143, align 8
  store i32 0, ptr %v73, align 4
  store ptr %v141, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v73, ptr %t0, align 8
  call void @"lambda.14"(ptr %m0)
  store ptr %v142, ptr %m1, align 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr %v73, ptr %t1, align 8
  call void @"lambda.15"(ptr %m1)
  store ptr %v143, ptr %m2, align 8
  %t2 = getelementptr inbounds i8, ptr %m2, i64 8
  store ptr %v73, ptr %t2, align 8
  call void @"lambda.16"(ptr %m2)
  %t3 = load i32, ptr %v73, align 4
  ret i32 %t3
}

$"??$e@HMN@@YAHHMN@Z" = comdat any

define internal i32 @"lambda.19"(ptr %closure) {
L0:
  %t0 = trunc i64 4 to i32
  ret i32 %t0
}

define internal void @"lambda.18"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v141 = alloca ptr, align 8
  %v87 = alloca ptr, align 8
  %v92 = alloca [8 x i8], align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v141, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v87, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v92, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v141, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %v92, align 4
  %t2 = getelementptr inbounds i8, ptr %v92, i64 4
  %t3 = call i32 @"lambda.19"(ptr %m0)
  store i32 %t3, ptr %t2, align 4
  %t4 = load ptr, ptr %v87, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = getelementptr inbounds i8, ptr %v92, i64 4
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t6, %t8
  %t10 = load ptr, ptr %v87, align 8
  store i32 %t9, ptr %t10, align 4
  ret void
}

define internal void @"lambda.17"(ptr %closure) {
L0:
  %m0 = alloca [16 x i8], align 8
  %v141 = alloca ptr, align 8
  %v87 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v141, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v87, align 8
  %t0 = load ptr, ptr %v141, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = load ptr, ptr %v87, align 8
  store ptr %t2, ptr %t1, align 8
  call void @"lambda.18"(ptr %m0)
  ret void
}

define internal i32 @"lambda.22"(ptr %closure) {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

define internal void @"lambda.21"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v142 = alloca ptr, align 8
  %v87 = alloca ptr, align 8
  %v92 = alloca [8 x i8], align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v142, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v87, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v92, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v142, align 8
  %t1 = load i8, ptr %t0, align 1
  store i8 %t1, ptr %v92, align 1
  %t2 = getelementptr inbounds i8, ptr %v92, i64 4
  %t3 = call i32 @"lambda.22"(ptr %m0)
  store i32 %t3, ptr %t2, align 4
  %t4 = load ptr, ptr %v87, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = getelementptr inbounds i8, ptr %v92, i64 4
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t6, %t8
  %t10 = load ptr, ptr %v87, align 8
  store i32 %t9, ptr %t10, align 4
  ret void
}

define internal void @"lambda.20"(ptr %closure) {
L0:
  %m0 = alloca [16 x i8], align 8
  %v142 = alloca ptr, align 8
  %v87 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v142, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v87, align 8
  %t0 = load ptr, ptr %v142, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = load ptr, ptr %v87, align 8
  store ptr %t2, ptr %t1, align 8
  call void @"lambda.21"(ptr %m0)
  ret void
}

define internal i32 @"lambda.25"(ptr %closure) {
L0:
  %t0 = trunc i64 8 to i32
  ret i32 %t0
}

define internal void @"lambda.24"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v143 = alloca ptr, align 8
  %v87 = alloca ptr, align 8
  %v92 = alloca [16 x i8], align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v143, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v87, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v92, i8 0, i64 16, i1 false)
  %t0 = load ptr, ptr %v143, align 8
  %t1 = load double, ptr %t0, align 8
  store double %t1, ptr %v92, align 8
  %t2 = getelementptr inbounds i8, ptr %v92, i64 8
  %t3 = call i32 @"lambda.25"(ptr %m0)
  store i32 %t3, ptr %t2, align 4
  %t4 = load ptr, ptr %v87, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = getelementptr inbounds i8, ptr %v92, i64 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t6, %t8
  %t10 = load ptr, ptr %v87, align 8
  store i32 %t9, ptr %t10, align 4
  ret void
}

define internal void @"lambda.23"(ptr %closure) {
L0:
  %m0 = alloca [16 x i8], align 8
  %v143 = alloca ptr, align 8
  %v87 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v143, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v87, align 8
  %t0 = load ptr, ptr %v143, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = load ptr, ptr %v87, align 8
  store ptr %t2, ptr %t1, align 8
  call void @"lambda.24"(ptr %m0)
  ret void
}

define linkonce_odr dso_local i32 @"??$f@HDN@@YAHHDN@Z"(i32 %a0, i8 %a1, double %a2) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %v141 = alloca i32, align 4
  %v142 = alloca i8, align 1
  %v143 = alloca double, align 8
  %v87 = alloca i32, align 4
  store i32 %a0, ptr %v141, align 4
  store i8 %a1, ptr %v142, align 1
  store double %a2, ptr %v143, align 8
  store i32 0, ptr %v87, align 4
  store ptr %v141, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v87, ptr %t0, align 8
  call void @"lambda.17"(ptr %m0)
  store ptr %v142, ptr %m1, align 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr %v87, ptr %t1, align 8
  call void @"lambda.20"(ptr %m1)
  store ptr %v143, ptr %m2, align 8
  %t2 = getelementptr inbounds i8, ptr %m2, i64 8
  store ptr %v87, ptr %t2, align 8
  call void @"lambda.23"(ptr %m2)
  %t3 = load i32, ptr %v87, align 4
  ret i32 %t3
}

$"??$f@HDN@@YAHHDN@Z" = comdat any

define internal void @"lambda.27"(ptr %closure, i8 %a0) {
L0:
  %v97 = alloca ptr, align 8
  %v141 = alloca ptr, align 8
  %v98 = alloca i8, align 1
  %v104 = alloca [8 x i8], align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v97, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v141, align 8
  store i8 %a0, ptr %v98, align 1
  %t0 = load ptr, ptr %v97, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 100
  %t3 = call i32 @"?s@L@?1???$?RHDH@<lambda_1>@?1???$g@HDN@@YAHHDN@Z@QEBA@D@Z@SAHXZ"()
  %t4 = add nsw i32 %t2, %t3
  %t5 = load ptr, ptr %v97, align 8
  store i32 %t4, ptr %t5, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v104, i8 0, i64 8, i1 false)
  %t6 = load ptr, ptr %v141, align 8
  %t7 = load i32, ptr %t6, align 4
  store i32 %t7, ptr %v104, align 4
  %t8 = getelementptr inbounds i8, ptr %v104, i64 4
  %t9 = load i8, ptr %v98, align 1
  store i8 %t9, ptr %t8, align 1
  %t10 = load i32, ptr %v104, align 4
  %t11 = load ptr, ptr %v141, align 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = icmp eq i32 %t10, %t12
  %t14 = load ptr, ptr %v97, align 8
  %t15 = load i32, ptr %t14, align 4
  %t16 = zext i1 %t13 to i32
  %t17 = add nsw i32 %t15, %t16
  store i32 %t17, ptr %t14, align 4
  ret void
}

define internal void @"lambda.29"(ptr %closure, i8 %a0) {
L0:
  %v97 = alloca ptr, align 8
  %v142 = alloca ptr, align 8
  %v98 = alloca i8, align 1
  %v104 = alloca [2 x i8], align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v97, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v142, align 8
  store i8 %a0, ptr %v98, align 1
  %t0 = load ptr, ptr %v97, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 100
  %t3 = call i32 @"?s@L@?1???$?RDDD@<lambda_1>@?1???$g@HDN@@YAHHDN@Z@QEBA@D@Z@SAHXZ"()
  %t4 = add nsw i32 %t2, %t3
  %t5 = load ptr, ptr %v97, align 8
  store i32 %t4, ptr %t5, align 4
  call void @llvm.memset.p0.i64(ptr align 1 %v104, i8 0, i64 2, i1 false)
  %t6 = load ptr, ptr %v142, align 8
  %t7 = load i8, ptr %t6, align 1
  store i8 %t7, ptr %v104, align 1
  %t8 = getelementptr inbounds i8, ptr %v104, i64 1
  %t9 = load i8, ptr %v98, align 1
  store i8 %t9, ptr %t8, align 1
  %t10 = load i8, ptr %v104, align 1
  %t11 = load ptr, ptr %v142, align 8
  %t12 = load i8, ptr %t11, align 1
  %t13 = sext i8 %t10 to i32
  %t14 = sext i8 %t12 to i32
  %t15 = icmp eq i32 %t13, %t14
  %t16 = load ptr, ptr %v97, align 8
  %t17 = load i32, ptr %t16, align 4
  %t18 = zext i1 %t15 to i32
  %t19 = add nsw i32 %t17, %t18
  store i32 %t19, ptr %t16, align 4
  ret void
}

define internal void @"lambda.31"(ptr %closure, i8 %a0) {
L0:
  %v97 = alloca ptr, align 8
  %v143 = alloca ptr, align 8
  %v98 = alloca i8, align 1
  %v104 = alloca [16 x i8], align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v97, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v143, align 8
  store i8 %a0, ptr %v98, align 1
  %t0 = load ptr, ptr %v97, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 100
  %t3 = call i32 @"?s@L@?1???$?RNDN@<lambda_1>@?1???$g@HDN@@YAHHDN@Z@QEBA@D@Z@SAHXZ"()
  %t4 = add nsw i32 %t2, %t3
  %t5 = load ptr, ptr %v97, align 8
  store i32 %t4, ptr %t5, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v104, i8 0, i64 16, i1 false)
  %t6 = load ptr, ptr %v143, align 8
  %t7 = load double, ptr %t6, align 8
  store double %t7, ptr %v104, align 8
  %t8 = getelementptr inbounds i8, ptr %v104, i64 8
  %t9 = load i8, ptr %v98, align 1
  store i8 %t9, ptr %t8, align 1
  %t10 = load double, ptr %v104, align 8
  %t11 = load ptr, ptr %v143, align 8
  %t12 = load double, ptr %t11, align 8
  %t13 = fcmp oeq double %t10, %t12
  %t14 = load ptr, ptr %v97, align 8
  %t15 = load i32, ptr %t14, align 4
  %t16 = zext i1 %t13 to i32
  %t17 = add nsw i32 %t15, %t16
  store i32 %t17, ptr %t14, align 4
  ret void
}

define linkonce_odr dso_local i32 @"??$g@HDN@@YAHHDN@Z"(i32 %a0, i8 %a1, double %a2) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %v141 = alloca i32, align 4
  %v142 = alloca i8, align 1
  %v143 = alloca double, align 8
  %v97 = alloca i32, align 4
  store i32 %a0, ptr %v141, align 4
  store i8 %a1, ptr %v142, align 1
  store double %a2, ptr %v143, align 8
  store i32 0, ptr %v97, align 4
  store ptr %v97, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v141, ptr %t0, align 8
  call void @"lambda.27"(ptr %m0, i8 99)
  store ptr %v97, ptr %m1, align 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr %v142, ptr %t1, align 8
  call void @"lambda.29"(ptr %m1, i8 99)
  store ptr %v97, ptr %m2, align 8
  %t2 = getelementptr inbounds i8, ptr %m2, i64 8
  store ptr %v143, ptr %t2, align 8
  call void @"lambda.31"(ptr %m2, i8 99)
  %t3 = load i32, ptr %v97, align 4
  ret i32 %t3
}

$"??$g@HDN@@YAHHDN@Z" = comdat any

define internal i32 @"lambda.32"(ptr %closure) {
L0:
  %t0 = call ptr @"?counter@L@?1???$?RH@<lambda_1>@?1???$h@HDN@@YAHHDN@Z@QEBA@XZ@SAAEAHXZ"()
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = call ptr @"?counter@L@?1???$?RH@<lambda_1>@?1???$h@HDN@@YAHHDN@Z@QEBA@XZ@SAAEAHXZ"()
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

define internal i32 @"lambda.33"(ptr %closure) {
L0:
  %t0 = call ptr @"?counter@L@?1???$?RD@<lambda_1>@?1???$h@HDN@@YAHHDN@Z@QEBA@XZ@SAAEAHXZ"()
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = call ptr @"?counter@L@?1???$?RD@<lambda_1>@?1???$h@HDN@@YAHHDN@Z@QEBA@XZ@SAAEAHXZ"()
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

define internal i32 @"lambda.34"(ptr %closure) {
L0:
  %t0 = call ptr @"?counter@L@?1???$?RN@<lambda_1>@?1???$h@HDN@@YAHHDN@Z@QEBA@XZ@SAAEAHXZ"()
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = call ptr @"?counter@L@?1???$?RN@<lambda_1>@?1???$h@HDN@@YAHHDN@Z@QEBA@XZ@SAAEAHXZ"()
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

define linkonce_odr dso_local i32 @"??$h@HDN@@YAHHDN@Z"(i32 %a0, i8 %a1, double %a2) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v141 = alloca i32, align 4
  %v142 = alloca i8, align 1
  %v143 = alloca double, align 8
  store i32 %a0, ptr %v141, align 4
  store i8 %a1, ptr %v142, align 1
  store double %a2, ptr %v143, align 8
  %t0 = call i32 @"lambda.32"(ptr %m0)
  %t1 = add nsw i32 0, %t0
  %t2 = call i32 @"lambda.33"(ptr %m1)
  %t3 = add nsw i32 %t1, %t2
  %t4 = call i32 @"lambda.34"(ptr %m2)
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

$"??$h@HDN@@YAHHDN@Z" = comdat any

define internal void @"lambda.35"(ptr %closure) {
L0:
  %v141 = alloca ptr, align 8
  %v117 = alloca ptr, align 8
  %v123 = alloca [4 x i8], align 4
  %v124 = alloca [4 x i8], align 4
  %v125 = alloca ptr, align 8
  %v126 = alloca [2 x [4 x i8]], align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v141, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v117, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v123, i8 0, i64 4, i1 false)
  %t0 = load ptr, ptr %v141, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %v123, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v124, i8 0, i64 4, i1 false)
  %t2 = load ptr, ptr %v141, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %v124, align 4
  store ptr %v123, ptr %v125, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v126, i8 0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v126, ptr align 4 %v123, i64 4, i1 false)
  %t4 = getelementptr inbounds i8, ptr %v126, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t4, ptr align 4 %v124, i64 4, i1 false)
  %t5 = load ptr, ptr %v125, align 8
  %t6 = call zeroext i1 @"??8L@?1???$?RHH@<lambda_1>@?1???$i@HDN@@YAHHDN@Z@QEBA@XZ@QEBA_NAEBU0?1???$?RHH@1?1???$i@HDN@@YAHHDN@Z@QEBA@XZ@@Z"(ptr %t5, ptr %v124)
  %t7 = sext i32 1 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %v126, i64 %t8
  %t10 = call zeroext i1 @"??8L@?1???$?RHH@<lambda_1>@?1???$i@HDN@@YAHHDN@Z@QEBA@XZ@QEBA_NAEBU0?1???$?RHH@1?1???$i@HDN@@YAHHDN@Z@QEBA@XZ@@Z"(ptr %t9, ptr %v123)
  %t11 = zext i1 %t6 to i32
  %t12 = zext i1 %t10 to i32
  %t13 = add nsw i32 %t11, %t12
  %t14 = sext i32 2 to i64
  %t15 = mul i64 %t14, 4
  %t16 = icmp eq i64 8, %t15
  %t17 = zext i1 %t16 to i32
  %t18 = add nsw i32 %t13, %t17
  %t19 = load ptr, ptr %v117, align 8
  %t20 = load i32, ptr %t19, align 4
  %t21 = add nsw i32 %t20, %t18
  store i32 %t21, ptr %t19, align 4
  ret void
}

define internal void @"lambda.36"(ptr %closure) {
L0:
  %v142 = alloca ptr, align 8
  %v117 = alloca ptr, align 8
  %v123 = alloca [1 x i8], align 1
  %v124 = alloca [1 x i8], align 1
  %v125 = alloca ptr, align 8
  %v126 = alloca [2 x [1 x i8]], align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v142, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v117, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %v123, i8 0, i64 1, i1 false)
  %t0 = load ptr, ptr %v142, align 8
  %t1 = load i8, ptr %t0, align 1
  store i8 %t1, ptr %v123, align 1
  call void @llvm.memset.p0.i64(ptr align 1 %v124, i8 0, i64 1, i1 false)
  %t2 = load ptr, ptr %v142, align 8
  %t3 = load i8, ptr %t2, align 1
  store i8 %t3, ptr %v124, align 1
  store ptr %v123, ptr %v125, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %v126, i8 0, i64 2, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v126, ptr align 1 %v123, i64 1, i1 false)
  %t4 = getelementptr inbounds i8, ptr %v126, i64 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t4, ptr align 1 %v124, i64 1, i1 false)
  %t5 = load ptr, ptr %v125, align 8
  %t6 = call zeroext i1 @"??8L@?1???$?RDD@<lambda_1>@?1???$i@HDN@@YAHHDN@Z@QEBA@XZ@QEBA_NAEBU0?1???$?RDD@1?1???$i@HDN@@YAHHDN@Z@QEBA@XZ@@Z"(ptr %t5, ptr %v124)
  %t7 = sext i32 1 to i64
  %t8 = getelementptr inbounds i8, ptr %v126, i64 %t7
  %t9 = call zeroext i1 @"??8L@?1???$?RDD@<lambda_1>@?1???$i@HDN@@YAHHDN@Z@QEBA@XZ@QEBA_NAEBU0?1???$?RDD@1?1???$i@HDN@@YAHHDN@Z@QEBA@XZ@@Z"(ptr %t8, ptr %v123)
  %t10 = zext i1 %t6 to i32
  %t11 = zext i1 %t9 to i32
  %t12 = add nsw i32 %t10, %t11
  %t13 = sext i32 2 to i64
  %t14 = mul i64 %t13, 1
  %t15 = icmp eq i64 2, %t14
  %t16 = zext i1 %t15 to i32
  %t17 = add nsw i32 %t12, %t16
  %t18 = load ptr, ptr %v117, align 8
  %t19 = load i32, ptr %t18, align 4
  %t20 = add nsw i32 %t19, %t17
  store i32 %t20, ptr %t18, align 4
  ret void
}

define internal void @"lambda.37"(ptr %closure) {
L0:
  %v143 = alloca ptr, align 8
  %v117 = alloca ptr, align 8
  %v123 = alloca [8 x i8], align 8
  %v124 = alloca [8 x i8], align 8
  %v125 = alloca ptr, align 8
  %v126 = alloca [2 x [8 x i8]], align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v143, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v117, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v123, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v143, align 8
  %t1 = load double, ptr %t0, align 8
  store double %t1, ptr %v123, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v124, i8 0, i64 8, i1 false)
  %t2 = load ptr, ptr %v143, align 8
  %t3 = load double, ptr %t2, align 8
  store double %t3, ptr %v124, align 8
  store ptr %v123, ptr %v125, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v126, i8 0, i64 16, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v126, ptr align 8 %v123, i64 8, i1 false)
  %t4 = getelementptr inbounds i8, ptr %v126, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t4, ptr align 8 %v124, i64 8, i1 false)
  %t5 = load ptr, ptr %v125, align 8
  %t6 = call zeroext i1 @"??8L@?1???$?RNN@<lambda_1>@?1???$i@HDN@@YAHHDN@Z@QEBA@XZ@QEBA_NAEBU0?1???$?RNN@1?1???$i@HDN@@YAHHDN@Z@QEBA@XZ@@Z"(ptr %t5, ptr %v124)
  %t7 = sext i32 1 to i64
  %t8 = mul i64 %t7, 8
  %t9 = getelementptr inbounds i8, ptr %v126, i64 %t8
  %t10 = call zeroext i1 @"??8L@?1???$?RNN@<lambda_1>@?1???$i@HDN@@YAHHDN@Z@QEBA@XZ@QEBA_NAEBU0?1???$?RNN@1?1???$i@HDN@@YAHHDN@Z@QEBA@XZ@@Z"(ptr %t9, ptr %v123)
  %t11 = zext i1 %t6 to i32
  %t12 = zext i1 %t10 to i32
  %t13 = add nsw i32 %t11, %t12
  %t14 = sext i32 2 to i64
  %t15 = mul i64 %t14, 8
  %t16 = icmp eq i64 16, %t15
  %t17 = zext i1 %t16 to i32
  %t18 = add nsw i32 %t13, %t17
  %t19 = load ptr, ptr %v117, align 8
  %t20 = load i32, ptr %t19, align 4
  %t21 = add nsw i32 %t20, %t18
  store i32 %t21, ptr %t19, align 4
  ret void
}

define linkonce_odr dso_local i32 @"??$i@HDN@@YAHHDN@Z"(i32 %a0, i8 %a1, double %a2) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %v141 = alloca i32, align 4
  %v142 = alloca i8, align 1
  %v143 = alloca double, align 8
  %v117 = alloca i32, align 4
  store i32 %a0, ptr %v141, align 4
  store i8 %a1, ptr %v142, align 1
  store double %a2, ptr %v143, align 8
  store i32 0, ptr %v117, align 4
  store ptr %v141, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v117, ptr %t0, align 8
  call void @"lambda.35"(ptr %m0)
  store ptr %v142, ptr %m1, align 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr %v117, ptr %t1, align 8
  call void @"lambda.36"(ptr %m1)
  store ptr %v143, ptr %m2, align 8
  %t2 = getelementptr inbounds i8, ptr %m2, i64 8
  store ptr %v117, ptr %t2, align 8
  call void @"lambda.37"(ptr %m2)
  %t3 = load i32, ptr %v117, align 4
  ret i32 %t3
}

$"??$i@HDN@@YAHHDN@Z" = comdat any

define internal void @"lambda.38"(ptr %closure) {
L0:
  %v141 = alloca ptr, align 8
  %v131 = alloca ptr, align 8
  %v136 = alloca [4 x i8], align 4
  %v137 = alloca [4 x i8], align 4
  %v138 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v141, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v131, align 8
  %t0 = load ptr, ptr %v141, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %v136, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v137, ptr align 4 %v136, i64 4, i1 false)
  store ptr %v137, ptr %v138, align 8
  %t2 = load ptr, ptr %v131, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = sext i32 %t4 to i64
  %t6 = add i64 %t5, 4
  %t7 = load ptr, ptr %v131, align 8
  %t8 = trunc i64 %t6 to i32
  store i32 %t8, ptr %t7, align 4
  ret void
}

define internal void @"lambda.39"(ptr %closure) {
L0:
  %v142 = alloca ptr, align 8
  %v131 = alloca ptr, align 8
  %v136 = alloca [1 x i8], align 1
  %v137 = alloca [1 x i8], align 1
  %v138 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v142, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v131, align 8
  %t0 = load ptr, ptr %v142, align 8
  %t1 = load i8, ptr %t0, align 1
  store i8 %t1, ptr %v136, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v137, ptr align 1 %v136, i64 1, i1 false)
  store ptr %v137, ptr %v138, align 8
  %t2 = load ptr, ptr %v131, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = sext i32 %t4 to i64
  %t6 = add i64 %t5, 1
  %t7 = load ptr, ptr %v131, align 8
  %t8 = trunc i64 %t6 to i32
  store i32 %t8, ptr %t7, align 4
  ret void
}

define internal void @"lambda.40"(ptr %closure) {
L0:
  %v143 = alloca ptr, align 8
  %v131 = alloca ptr, align 8
  %v136 = alloca [8 x i8], align 8
  %v137 = alloca [8 x i8], align 8
  %v138 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v143, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v131, align 8
  %t0 = load ptr, ptr %v143, align 8
  %t1 = load double, ptr %t0, align 8
  store double %t1, ptr %v136, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v137, ptr align 8 %v136, i64 8, i1 false)
  store ptr %v137, ptr %v138, align 8
  %t2 = load ptr, ptr %v131, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = sext i32 %t4 to i64
  %t6 = add i64 %t5, 8
  %t7 = load ptr, ptr %v131, align 8
  %t8 = trunc i64 %t6 to i32
  store i32 %t8, ptr %t7, align 4
  ret void
}

define linkonce_odr dso_local i32 @"??$j@HDN@@YAHHDN@Z"(i32 %a0, i8 %a1, double %a2) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %v141 = alloca i32, align 4
  %v142 = alloca i8, align 1
  %v143 = alloca double, align 8
  %v131 = alloca i32, align 4
  store i32 %a0, ptr %v141, align 4
  store i8 %a1, ptr %v142, align 1
  store double %a2, ptr %v143, align 8
  store i32 0, ptr %v131, align 4
  store ptr %v141, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v131, ptr %t0, align 8
  call void @"lambda.38"(ptr %m0)
  store ptr %v142, ptr %m1, align 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr %v131, ptr %t1, align 8
  call void @"lambda.39"(ptr %m1)
  store ptr %v143, ptr %m2, align 8
  %t2 = getelementptr inbounds i8, ptr %m2, i64 8
  store ptr %v131, ptr %t2, align 8
  call void @"lambda.40"(ptr %m2)
  %t3 = load i32, ptr %v131, align 4
  ret i32 %t3
}

$"??$j@HDN@@YAHHDN@Z" = comdat any

define linkonce_odr dso_local i32 @"?n@L@?1???$?RHH@<lambda_1>@?1???$a@HDN@@YAHHDN@Z@QEBA@XZ@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sext i32 10 to i64
  %t1 = mul i64 3, %t0
  %t2 = sext i32 4 to i64
  %t3 = add i64 %t1, %t2
  %t4 = trunc i64 %t3 to i32
  ret i32 %t4
}

$"?n@L@?1???$?RHH@<lambda_1>@?1???$a@HDN@@YAHHDN@Z@QEBA@XZ@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?n@L@?1???$?RDD@<lambda_1>@?1???$a@HDN@@YAHHDN@Z@QEBA@XZ@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sext i32 10 to i64
  %t1 = mul i64 3, %t0
  %t2 = sext i32 4 to i64
  %t3 = add i64 %t1, %t2
  %t4 = trunc i64 %t3 to i32
  ret i32 %t4
}

$"?n@L@?1???$?RDD@<lambda_1>@?1???$a@HDN@@YAHHDN@Z@QEBA@XZ@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?n@L@?1???$?RNN@<lambda_1>@?1???$a@HDN@@YAHHDN@Z@QEBA@XZ@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sext i32 10 to i64
  %t1 = mul i64 3, %t0
  %t2 = sext i32 4 to i64
  %t3 = add i64 %t1, %t2
  %t4 = trunc i64 %t3 to i32
  ret i32 %t4
}

$"?n@L@?1???$?RNN@<lambda_1>@?1???$a@HDN@@YAHHDN@Z@QEBA@XZ@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?get@L@?1???$?R$00@<lambda_1>@?1???$b@$00$01$02@@YAHXZ@QEBA@XZ@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?get@L@?1???$?R$00@<lambda_1>@?1???$b@$00$01$02@@YAHXZ@QEBA@XZ@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?get@L@?1???$?R$01@<lambda_1>@?1???$b@$00$01$02@@YAHXZ@QEBA@XZ@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"?get@L@?1???$?R$01@<lambda_1>@?1???$b@$00$01$02@@YAHXZ@QEBA@XZ@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?get@L@?1???$?R$02@<lambda_1>@?1???$b@$00$01$02@@YAHXZ@QEBA@XZ@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 3
}

$"?get@L@?1???$?R$02@<lambda_1>@?1???$b@$00$01$02@@YAHXZ@QEBA@XZ@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$sum@UL@?1???$?RHH@<lambda_1>@?1???$c@HDN@@YAHHDN@Z@QEBA@XZ@U1?1???$?RDD@2?1???$c@HDN@@YAHHDN@Z@QEBA@XZ@U1?1???$?RNN@2?1???$c@HDN@@YAHHDN@Z@QEBA@XZ@@@YAHUL@?1???$?RHH@<lambda_1>@?1???$c@HDN@@YAHHDN@Z@QEBA@XZ@U0?1???$?RDD@1?1???$c@HDN@@YAHHDN@Z@QEBA@XZ@U0?1???$?RNN@1?1???$c@HDN@@YAHHDN@Z@QEBA@XZ@@Z"(i32 %a0, i8 %a1, i64 %a2) comdat {
L0:
  %v141 = alloca [4 x i8], align 4
  %v142 = alloca [1 x i8], align 1
  %v143 = alloca [8 x i8], align 8
  store i32 %a0, ptr %v141, align 4
  store i8 %a1, ptr %v142, align 1
  store i64 %a2, ptr %v143, align 8
  %t0 = load i32, ptr %v141, align 4
  %t1 = add nsw i32 0, %t0
  %t2 = load i8, ptr %v142, align 1
  %t3 = sext i8 %t2 to i32
  %t4 = add nsw i32 %t1, %t3
  %t5 = load double, ptr %v143, align 8
  %t6 = fptosi double %t5 to i32
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

$"??$sum@UL@?1???$?RHH@<lambda_1>@?1???$c@HDN@@YAHHDN@Z@QEBA@XZ@U1?1???$?RDD@2?1???$c@HDN@@YAHHDN@Z@QEBA@XZ@U1?1???$?RNN@2?1???$c@HDN@@YAHHDN@Z@QEBA@XZ@@@YAHUL@?1???$?RHH@<lambda_1>@?1???$c@HDN@@YAHHDN@Z@QEBA@XZ@U0?1???$?RDD@1?1???$c@HDN@@YAHHDN@Z@QEBA@XZ@U0?1???$?RNN@1?1???$c@HDN@@YAHHDN@Z@QEBA@XZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"?get@L@?1???$?RHDD@<lambda_1>@?1???$d@DHN@?$D@HD_J@@SAHDHN@Z@QEBA@XZ@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i8, ptr %t4, align 1
  %t6 = sext i8 %t5 to i32
  %t7 = add nsw i32 %t2, %t6
  ret i32 %t7
}

$"?get@L@?1???$?RHDD@<lambda_1>@?1???$d@DHN@?$D@HD_J@@SAHDHN@Z@QEBA@XZ@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?get@L@?1???$?RDHH@<lambda_1>@?1???$d@DHN@?$D@HD_J@@SAHDHN@Z@QEBA@XZ@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = mul nsw i32 %t2, 10
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t3, %t6
  ret i32 %t7
}

$"?get@L@?1???$?RDHH@<lambda_1>@?1???$d@DHN@?$D@HD_J@@SAHDHN@Z@QEBA@XZ@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?get@L@?1???$?R_JNN@<lambda_1>@?1???$d@DHN@?$D@HD_J@@SAHDHN@Z@QEBA@XZ@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i64, ptr %t0, align 8
  %t2 = trunc i64 %t1 to i32
  %t3 = mul nsw i32 %t2, 10
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = load double, ptr %t5, align 8
  %t7 = fptosi double %t6 to i32
  %t8 = add nsw i32 %t3, %t7
  ret i32 %t8
}

$"?get@L@?1???$?R_JNN@<lambda_1>@?1???$d@DHN@?$D@HD_J@@SAHDHN@Z@QEBA@XZ@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0S@?1???$?RHH@<lambda_1>@?1???$e@HMN@@YAHHMN@Z@QEBA@XZ@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v77 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v77, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Shape@@6B@", ptr %t0, align 8
  store ptr @"??_7S@?1???$?RHH@<lambda_1>@?1???$e@HMN@@YAHHMN@Z@QEBA@XZ@6B@", ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %v77, align 4
  store i32 %t3, ptr %t2, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0S@?1???$?RHH@<lambda_1>@?1???$e@HMN@@YAHHMN@Z@QEBA@XZ@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??1S@?1???$?RHH@<lambda_1>@?1???$e@HMN@@YAHHMN@Z@QEBA@XZ@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7S@?1???$?RHH@<lambda_1>@?1???$e@HMN@@YAHHMN@Z@QEBA@XZ@6B@", ptr %t0, align 8
  %t1 = load i32, ptr @"?total@@3HA", align 4
  %t2 = sext i32 %t1 to i64
  %t3 = add i64 %t2, 4
  %t4 = trunc i64 %t3 to i32
  store i32 %t4, ptr @"?total@@3HA", align 4
  br label %L1
L1:
  %t5 = load ptr, ptr %this.addr, align 8
  call void @"??1Shape@@UEAA@XZ"(ptr %t5)
  ret void
}

$"??1S@?1???$?RHH@<lambda_1>@?1???$e@HMN@@YAHHMN@Z@QEBA@XZ@UEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0S@?1???$?RMM@<lambda_1>@?1???$e@HMN@@YAHHMN@Z@QEBA@XZ@QEAA@M@Z"(ptr %this, float %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v77 = alloca float, align 4
  store ptr %this, ptr %this.addr, align 8
  store float %a0, ptr %v77, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Shape@@6B@", ptr %t0, align 8
  store ptr @"??_7S@?1???$?RMM@<lambda_1>@?1???$e@HMN@@YAHHMN@Z@QEBA@XZ@6B@", ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load float, ptr %v77, align 4
  store float %t3, ptr %t2, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0S@?1???$?RMM@<lambda_1>@?1???$e@HMN@@YAHHMN@Z@QEBA@XZ@QEAA@M@Z" = comdat any

define linkonce_odr dso_local void @"??1S@?1???$?RMM@<lambda_1>@?1???$e@HMN@@YAHHMN@Z@QEBA@XZ@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7S@?1???$?RMM@<lambda_1>@?1???$e@HMN@@YAHHMN@Z@QEBA@XZ@6B@", ptr %t0, align 8
  %t1 = load i32, ptr @"?total@@3HA", align 4
  %t2 = sext i32 %t1 to i64
  %t3 = add i64 %t2, 4
  %t4 = trunc i64 %t3 to i32
  store i32 %t4, ptr @"?total@@3HA", align 4
  br label %L1
L1:
  %t5 = load ptr, ptr %this.addr, align 8
  call void @"??1Shape@@UEAA@XZ"(ptr %t5)
  ret void
}

$"??1S@?1???$?RMM@<lambda_1>@?1???$e@HMN@@YAHHMN@Z@QEBA@XZ@UEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0S@?1???$?RNN@<lambda_1>@?1???$e@HMN@@YAHHMN@Z@QEBA@XZ@QEAA@N@Z"(ptr %this, double %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v77 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v77, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Shape@@6B@", ptr %t0, align 8
  store ptr @"??_7S@?1???$?RNN@<lambda_1>@?1???$e@HMN@@YAHHMN@Z@QEBA@XZ@6B@", ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load double, ptr %v77, align 8
  store double %t3, ptr %t2, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0S@?1???$?RNN@<lambda_1>@?1???$e@HMN@@YAHHMN@Z@QEBA@XZ@QEAA@N@Z" = comdat any

define linkonce_odr dso_local void @"??1S@?1???$?RNN@<lambda_1>@?1???$e@HMN@@YAHHMN@Z@QEBA@XZ@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7S@?1???$?RNN@<lambda_1>@?1???$e@HMN@@YAHHMN@Z@QEBA@XZ@6B@", ptr %t0, align 8
  %t1 = load i32, ptr @"?total@@3HA", align 4
  %t2 = sext i32 %t1 to i64
  %t3 = add i64 %t2, 8
  %t4 = trunc i64 %t3 to i32
  store i32 %t4, ptr @"?total@@3HA", align 4
  br label %L1
L1:
  %t5 = load ptr, ptr %this.addr, align 8
  call void @"??1Shape@@UEAA@XZ"(ptr %t5)
  ret void
}

$"??1S@?1???$?RNN@<lambda_1>@?1???$e@HMN@@YAHHMN@Z@QEBA@XZ@UEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?s@L@?1???$?RHDH@<lambda_1>@?1???$g@HDN@@YAHHDN@Z@QEBA@D@Z@SAHXZ"() comdat {
L0:
  %t0 = trunc i64 8 to i32
  ret i32 %t0
}

$"?s@L@?1???$?RHDH@<lambda_1>@?1???$g@HDN@@YAHHDN@Z@QEBA@D@Z@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?s@L@?1???$?RDDD@<lambda_1>@?1???$g@HDN@@YAHHDN@Z@QEBA@D@Z@SAHXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"?s@L@?1???$?RDDD@<lambda_1>@?1???$g@HDN@@YAHHDN@Z@QEBA@D@Z@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?s@L@?1???$?RNDN@<lambda_1>@?1???$g@HDN@@YAHHDN@Z@QEBA@D@Z@SAHXZ"() comdat {
L0:
  %t0 = trunc i64 16 to i32
  ret i32 %t0
}

$"?s@L@?1???$?RNDN@<lambda_1>@?1???$g@HDN@@YAHHDN@Z@QEBA@D@Z@SAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?counter@L@?1???$?RH@<lambda_1>@?1???$h@HDN@@YAHHDN@Z@QEBA@XZ@SAAEAHXZ"() comdat {
L0:
  ret ptr @"?n@?1??counter@L@?1???$?RH@<lambda_1>@?1???$h@HDN@@YAHHDN@Z@QEBA@XZ@SAAEAHXZ@4HA"
}

$"?counter@L@?1???$?RH@<lambda_1>@?1???$h@HDN@@YAHHDN@Z@QEBA@XZ@SAAEAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?counter@L@?1???$?RD@<lambda_1>@?1???$h@HDN@@YAHHDN@Z@QEBA@XZ@SAAEAHXZ"() comdat {
L0:
  ret ptr @"?n@?1??counter@L@?1???$?RD@<lambda_1>@?1???$h@HDN@@YAHHDN@Z@QEBA@XZ@SAAEAHXZ@4HA"
}

$"?counter@L@?1???$?RD@<lambda_1>@?1???$h@HDN@@YAHHDN@Z@QEBA@XZ@SAAEAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?counter@L@?1???$?RN@<lambda_1>@?1???$h@HDN@@YAHHDN@Z@QEBA@XZ@SAAEAHXZ"() comdat {
L0:
  ret ptr @"?n@?1??counter@L@?1???$?RN@<lambda_1>@?1???$h@HDN@@YAHHDN@Z@QEBA@XZ@SAAEAHXZ@4HA"
}

$"?counter@L@?1???$?RN@<lambda_1>@?1???$h@HDN@@YAHHDN@Z@QEBA@XZ@SAAEAHXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8L@?1???$?RHH@<lambda_1>@?1???$i@HDN@@YAHHDN@Z@QEBA@XZ@QEBA_NAEBU0?1???$?RHH@1?1???$i@HDN@@YAHHDN@Z@QEBA@XZ@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v121 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v121, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v121, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp eq i32 %t1, %t3
  ret i1 %t4
}

$"??8L@?1???$?RHH@<lambda_1>@?1???$i@HDN@@YAHHDN@Z@QEBA@XZ@QEBA_NAEBU0?1???$?RHH@1?1???$i@HDN@@YAHHDN@Z@QEBA@XZ@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8L@?1???$?RDD@<lambda_1>@?1???$i@HDN@@YAHHDN@Z@QEBA@XZ@QEBA_NAEBU0?1???$?RDD@1?1???$i@HDN@@YAHHDN@Z@QEBA@XZ@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v121 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v121, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = load ptr, ptr %v121, align 8
  %t3 = load i8, ptr %t2, align 1
  %t4 = sext i8 %t1 to i32
  %t5 = sext i8 %t3 to i32
  %t6 = icmp eq i32 %t4, %t5
  ret i1 %t6
}

$"??8L@?1???$?RDD@<lambda_1>@?1???$i@HDN@@YAHHDN@Z@QEBA@XZ@QEBA_NAEBU0?1???$?RDD@1?1???$i@HDN@@YAHHDN@Z@QEBA@XZ@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8L@?1???$?RNN@<lambda_1>@?1???$i@HDN@@YAHHDN@Z@QEBA@XZ@QEBA_NAEBU0?1???$?RNN@1?1???$i@HDN@@YAHHDN@Z@QEBA@XZ@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v121 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v121, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load double, ptr %t0, align 8
  %t2 = load ptr, ptr %v121, align 8
  %t3 = load double, ptr %t2, align 8
  %t4 = fcmp oeq double %t1, %t3
  ret i1 %t4
}

$"??8L@?1???$?RNN@<lambda_1>@?1???$i@HDN@@YAHHDN@Z@QEBA@XZ@QEBA_NAEBU0?1???$?RNN@1?1???$i@HDN@@YAHHDN@Z@QEBA@XZ@@Z" = comdat any

define linkonce_odr dso_local void @"??1Shape@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Shape@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Shape@@UEAA@XZ" = comdat any

@"??_7Shape@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"_purecall", ptr @"??_GShape@@UEAAPEAXI@Z"], comdat, align 8

$"??_7Shape@@6B@" = comdat any

@"??_7S@?1???$?RHH@<lambda_1>@?1???$e@HMN@@YAHHMN@Z@QEBA@XZ@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?area@S@?1???$?RHH@<lambda_1>@?1???$e@HMN@@YAHHMN@Z@QEBA@XZ@UEBAHXZ", ptr @"??_GS@?1???$?RHH@<lambda_1>@?1???$e@HMN@@YAHHMN@Z@QEBA@XZ@UEAAPEAXI@Z"], comdat, align 8

$"??_7S@?1???$?RHH@<lambda_1>@?1???$e@HMN@@YAHHMN@Z@QEBA@XZ@6B@" = comdat any

@"??_7S@?1???$?RMM@<lambda_1>@?1???$e@HMN@@YAHHMN@Z@QEBA@XZ@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?area@S@?1???$?RMM@<lambda_1>@?1???$e@HMN@@YAHHMN@Z@QEBA@XZ@UEBAHXZ", ptr @"??_GS@?1???$?RMM@<lambda_1>@?1???$e@HMN@@YAHHMN@Z@QEBA@XZ@UEAAPEAXI@Z"], comdat, align 8

$"??_7S@?1???$?RMM@<lambda_1>@?1???$e@HMN@@YAHHMN@Z@QEBA@XZ@6B@" = comdat any

@"??_7S@?1???$?RNN@<lambda_1>@?1???$e@HMN@@YAHHMN@Z@QEBA@XZ@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?area@S@?1???$?RNN@<lambda_1>@?1???$e@HMN@@YAHHMN@Z@QEBA@XZ@UEBAHXZ", ptr @"??_GS@?1???$?RNN@<lambda_1>@?1???$e@HMN@@YAHHMN@Z@QEBA@XZ@UEAAPEAXI@Z"], comdat, align 8

$"??_7S@?1???$?RNN@<lambda_1>@?1???$e@HMN@@YAHHMN@Z@QEBA@XZ@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_GShape@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Shape@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 8)
  br label %L2
L2:
  ret ptr %this
}

$"??_GShape@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GS@?1???$?RHH@<lambda_1>@?1???$e@HMN@@YAHHMN@Z@QEBA@XZ@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1S@?1???$?RHH@<lambda_1>@?1???$e@HMN@@YAHHMN@Z@QEBA@XZ@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GS@?1???$?RHH@<lambda_1>@?1???$e@HMN@@YAHHMN@Z@QEBA@XZ@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GS@?1???$?RMM@<lambda_1>@?1???$e@HMN@@YAHHMN@Z@QEBA@XZ@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1S@?1???$?RMM@<lambda_1>@?1???$e@HMN@@YAHHMN@Z@QEBA@XZ@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GS@?1???$?RMM@<lambda_1>@?1???$e@HMN@@YAHHMN@Z@QEBA@XZ@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GS@?1???$?RNN@<lambda_1>@?1???$e@HMN@@YAHHMN@Z@QEBA@XZ@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1S@?1???$?RNN@<lambda_1>@?1???$e@HMN@@YAHHMN@Z@QEBA@XZ@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GS@?1???$?RNN@<lambda_1>@?1???$e@HMN@@YAHHMN@Z@QEBA@XZ@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local i32 @"?area@S@?1???$?RHH@<lambda_1>@?1???$e@HMN@@YAHHMN@Z@QEBA@XZ@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 2
  ret i32 %t3
}

$"?area@S@?1???$?RHH@<lambda_1>@?1???$e@HMN@@YAHHMN@Z@QEBA@XZ@UEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?area@S@?1???$?RMM@<lambda_1>@?1???$e@HMN@@YAHHMN@Z@QEBA@XZ@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load float, ptr %t1, align 4
  %t3 = sitofp i32 2 to float
  %t4 = fmul float %t2, %t3
  %t5 = fptosi float %t4 to i32
  ret i32 %t5
}

$"?area@S@?1???$?RMM@<lambda_1>@?1???$e@HMN@@YAHHMN@Z@QEBA@XZ@UEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?area@S@?1???$?RNN@<lambda_1>@?1???$e@HMN@@YAHHMN@Z@QEBA@XZ@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load double, ptr %t1, align 8
  %t3 = sitofp i32 2 to double
  %t4 = fmul double %t2, %t3
  %t5 = fptosi double %t4 to i32
  ret i32 %t5
}

$"?area@S@?1???$?RNN@<lambda_1>@?1???$e@HMN@@YAHHMN@Z@QEBA@XZ@UEBAHXZ" = comdat any

declare dso_local void @_purecall()

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

$"?n@?1??counter@L@?1???$?RH@<lambda_1>@?1???$h@HDN@@YAHHDN@Z@QEBA@XZ@SAAEAHXZ@4HA" = comdat any

@"?n@?1??counter@L@?1???$?RH@<lambda_1>@?1???$h@HDN@@YAHHDN@Z@QEBA@XZ@SAAEAHXZ@4HA" = linkonce_odr dso_local global i32 4, comdat, align 4

$"?n@?1??counter@L@?1???$?RD@<lambda_1>@?1???$h@HDN@@YAHHDN@Z@QEBA@XZ@SAAEAHXZ@4HA" = comdat any

@"?n@?1??counter@L@?1???$?RD@<lambda_1>@?1???$h@HDN@@YAHHDN@Z@QEBA@XZ@SAAEAHXZ@4HA" = linkonce_odr dso_local global i32 1, comdat, align 4

$"?n@?1??counter@L@?1???$?RN@<lambda_1>@?1???$h@HDN@@YAHHDN@Z@QEBA@XZ@SAAEAHXZ@4HA" = comdat any

@"?n@?1??counter@L@?1???$?RN@<lambda_1>@?1???$h@HDN@@YAHHDN@Z@QEBA@XZ@SAAEAHXZ@4HA" = linkonce_odr dso_local global i32 8, comdat, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

