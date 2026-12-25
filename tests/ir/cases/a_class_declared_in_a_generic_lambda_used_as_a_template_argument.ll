target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v41 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v41, i8 0, i64 4, i1 false)
  store i32 1, ptr %v41, align 4
  %t0 = call i32 @"?Go@Reg@@QEAAHXZ"(ptr %v41)
  ret i32 %t0
}

define internal void @"lambda.1"(ptr %closure, ptr %a0, i32 %a1) {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  %v31 = alloca i32, align 4
  %v36 = alloca [36 x i8], align 4
  %v39 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v28, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 8
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v30, align 8
  store i32 %a1, ptr %v31, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v36, i8 0, i64 36, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v30, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  %t2 = getelementptr inbounds i8, ptr %m0, i64 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  store i32 %t4, ptr %t2, align 4
  call void @"?Add@?$Arr@USortable@?1???$?RH@<lambda_1>@?1??Go@Reg@@QEAAHXZ@QEBA@AEBHH@Z@@@QEAAXAEBUSortable@?1???$?RH@<lambda_1>@?1??Go@Reg@@QEAAHXZ@QEBA@AEBHH@Z@@Z"(ptr %v36, ptr %m0)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  %t5 = load ptr, ptr %v30, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = mul nsw i32 %t6, 2
  store i32 %t7, ptr %m1, align 4
  %t8 = getelementptr inbounds i8, ptr %m1, i64 4
  %t9 = load ptr, ptr %this.addr, align 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t10, 1
  store i32 %t11, ptr %t8, align 4
  call void @"?Add@?$Arr@USortable@?1???$?RH@<lambda_1>@?1??Go@Reg@@QEAAHXZ@QEBA@AEBHH@Z@@@QEAAXAEBUSortable@?1???$?RH@<lambda_1>@?1??Go@Reg@@QEAAHXZ@QEBA@AEBHH@Z@@Z"(ptr %v36, ptr %m1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m2, ptr align 1 %m3, i64 1, i1 false)
  %t12 = load i8, ptr %m2, align 1
  call void @"??$Sort@V<lambda_2_d5048e7b7538a491>@?1??Go@Reg@@QEAAHXZ@@?$Arr@USortable@?1???$?RH@<lambda_1>@?1??Go@Reg@@QEAAHXZ@QEBA@AEBHH@Z@@@QEAAXV<lambda_2_d5048e7b7538a491>@?1??Go@Reg@@QEAAHXZ@@Z"(ptr %v36, i8 %t12)
  store i32 0, ptr %v39, align 4
  br label %L1
L1:
  %t13 = load i32, ptr %v39, align 4
  %t14 = getelementptr inbounds i8, ptr %v36, i64 32
  %t15 = load i32, ptr %t14, align 4
  %t16 = icmp slt i32 %t13, %t15
  br i1 %t16, label %L2, label %L4
L2:
  %t17 = load i32, ptr %v39, align 4
  %t18 = sext i32 %t17 to i64
  %t19 = mul i64 %t18, 8
  %t20 = getelementptr inbounds i8, ptr %v36, i64 %t19
  %t21 = load i32, ptr %t20, align 4
  %t22 = load i32, ptr %v31, align 4
  %t23 = mul nsw i32 %t21, %t22
  %t24 = load i32, ptr %v39, align 4
  %t25 = sext i32 %t24 to i64
  %t26 = mul i64 %t25, 8
  %t27 = getelementptr inbounds i8, ptr %v36, i64 %t26
  %t28 = getelementptr inbounds i8, ptr %t27, i64 4
  %t29 = load i32, ptr %t28, align 4
  %t30 = add nsw i32 %t23, %t29
  %t31 = load ptr, ptr %v28, align 8
  %t32 = load i32, ptr %t31, align 4
  %t33 = add nsw i32 %t32, %t30
  store i32 %t33, ptr %t31, align 4
  br label %L3
L3:
  %t34 = load i32, ptr %v39, align 4
  %t35 = add nsw i32 %t34, 1
  store i32 %t35, ptr %v39, align 4
  br label %L1
L4:
  ret void
}

define internal void @"lambda.3"(ptr %closure, ptr %a0, i32 %a1) {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  %v31 = alloca i32, align 4
  %v36 = alloca [36 x i8], align 4
  %v39 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v28, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 8
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v30, align 8
  store i32 %a1, ptr %v31, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v36, i8 0, i64 36, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v30, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  %t2 = getelementptr inbounds i8, ptr %m0, i64 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  store i32 %t4, ptr %t2, align 4
  call void @"?Add@?$Arr@USortable@?1???$?RJ@<lambda_1>@?1??Go@Reg@@QEAAHXZ@QEBA@AEBJH@Z@@@QEAAXAEBUSortable@?1???$?RJ@<lambda_1>@?1??Go@Reg@@QEAAHXZ@QEBA@AEBJH@Z@@Z"(ptr %v36, ptr %m0)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  %t5 = load ptr, ptr %v30, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = mul nsw i32 %t6, 2
  store i32 %t7, ptr %m1, align 4
  %t8 = getelementptr inbounds i8, ptr %m1, i64 4
  %t9 = load ptr, ptr %this.addr, align 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t10, 1
  store i32 %t11, ptr %t8, align 4
  call void @"?Add@?$Arr@USortable@?1???$?RJ@<lambda_1>@?1??Go@Reg@@QEAAHXZ@QEBA@AEBJH@Z@@@QEAAXAEBUSortable@?1???$?RJ@<lambda_1>@?1??Go@Reg@@QEAAHXZ@QEBA@AEBJH@Z@@Z"(ptr %v36, ptr %m1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m2, ptr align 1 %m3, i64 1, i1 false)
  %t12 = load i8, ptr %m2, align 1
  call void @"??$Sort@V<lambda_2_22f6cb2a5150a7fd>@?1??Go@Reg@@QEAAHXZ@@?$Arr@USortable@?1???$?RJ@<lambda_1>@?1??Go@Reg@@QEAAHXZ@QEBA@AEBJH@Z@@@QEAAXV<lambda_2_22f6cb2a5150a7fd>@?1??Go@Reg@@QEAAHXZ@@Z"(ptr %v36, i8 %t12)
  store i32 0, ptr %v39, align 4
  br label %L1
L1:
  %t13 = load i32, ptr %v39, align 4
  %t14 = getelementptr inbounds i8, ptr %v36, i64 32
  %t15 = load i32, ptr %t14, align 4
  %t16 = icmp slt i32 %t13, %t15
  br i1 %t16, label %L2, label %L4
L2:
  %t17 = load i32, ptr %v39, align 4
  %t18 = sext i32 %t17 to i64
  %t19 = mul i64 %t18, 8
  %t20 = getelementptr inbounds i8, ptr %v36, i64 %t19
  %t21 = load i32, ptr %t20, align 4
  %t22 = load i32, ptr %v31, align 4
  %t23 = mul nsw i32 %t21, %t22
  %t24 = load i32, ptr %v39, align 4
  %t25 = sext i32 %t24 to i64
  %t26 = mul i64 %t25, 8
  %t27 = getelementptr inbounds i8, ptr %v36, i64 %t26
  %t28 = getelementptr inbounds i8, ptr %t27, i64 4
  %t29 = load i32, ptr %t28, align 4
  %t30 = add nsw i32 %t23, %t29
  %t31 = load ptr, ptr %v28, align 8
  %t32 = load i32, ptr %t31, align 4
  %t33 = add nsw i32 %t32, %t30
  store i32 %t33, ptr %t31, align 4
  br label %L3
L3:
  %t34 = load i32, ptr %v39, align 4
  %t35 = add nsw i32 %t34, 1
  store i32 %t35, ptr %v39, align 4
  br label %L1
L4:
  ret void
}

define linkonce_odr dso_local i32 @"?Go@Reg@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v28 = alloca i32, align 4
  %v29 = alloca [16 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 0, ptr %v28, align 4
  store ptr %v28, ptr %m0, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %t0, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v29, ptr align 8 %m0, i64 16, i1 false)
  store i32 3, ptr %m1, align 4
  call void @"lambda.1"(ptr %v29, ptr %m1, i32 10)
  store i32 5, ptr %m2, align 4
  call void @"lambda.3"(ptr %v29, ptr %m2, i32 100)
  %t2 = load i32, ptr %v28, align 4
  ret i32 %t2
}

$"?Go@Reg@@QEAAHXZ" = comdat any

define linkonce_odr dso_local void @"?Add@?$Arr@USortable@?1???$?RH@<lambda_1>@?1??Go@Reg@@QEAAHXZ@QEBA@AEBHH@Z@@@QEAAXAEBUSortable@?1???$?RH@<lambda_1>@?1??Go@Reg@@QEAAHXZ@QEBA@AEBHH@Z@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %v17, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 32
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr %t3, align 4
  %t6 = sext i32 %t4 to i64
  %t7 = mul i64 %t6, 8
  %t8 = getelementptr inbounds i8, ptr %t1, i64 %t7
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t8, ptr align 4 %t0, i64 8, i1 false)
  ret void
}

$"?Add@?$Arr@USortable@?1???$?RH@<lambda_1>@?1??Go@Reg@@QEAAHXZ@QEBA@AEBHH@Z@@@QEAAXAEBUSortable@?1???$?RH@<lambda_1>@?1??Go@Reg@@QEAAHXZ@QEBA@AEBHH@Z@@Z" = comdat any

define internal zeroext i1 @"lambda.5"(ptr %closure, ptr %a0, ptr %a1) {
L0:
  %v37 = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  store ptr %a1, ptr %v38, align 8
  %t0 = load ptr, ptr %v37, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v38, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp sgt i32 %t1, %t3
  ret i1 %t4
}

define linkonce_odr dso_local void @"??$Sort@V<lambda_2_d5048e7b7538a491>@?1??Go@Reg@@QEAAHXZ@@?$Arr@USortable@?1???$?RH@<lambda_1>@?1??Go@Reg@@QEAAHXZ@QEBA@AEBHH@Z@@@QEAAXV<lambda_2_d5048e7b7538a491>@?1??Go@Reg@@QEAAHXZ@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca [1 x i8], align 1
  %v23 = alloca [8 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v20, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 32
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t2, 1
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = sext i32 0 to i64
  %t6 = mul i64 %t5, 8
  %t7 = getelementptr inbounds i8, ptr %t4, i64 %t6
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = sext i32 1 to i64
  %t10 = mul i64 %t9, 8
  %t11 = getelementptr inbounds i8, ptr %t8, i64 %t10
  %t12 = call zeroext i1 @"lambda.5"(ptr %v20, ptr %t11, ptr %t7)
  br label %L2
L2:
  %t13 = phi i1 [ false, %L0 ], [ %t12, %L1 ]
  br i1 %t13, label %L3, label %L4
L3:
  %t14 = load ptr, ptr %this.addr, align 8
  %t15 = sext i32 0 to i64
  %t16 = mul i64 %t15, 8
  %t17 = getelementptr inbounds i8, ptr %t14, i64 %t16
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v23, ptr align 4 %t17, i64 8, i1 false)
  %t18 = load ptr, ptr %this.addr, align 8
  %t19 = sext i32 1 to i64
  %t20 = mul i64 %t19, 8
  %t21 = getelementptr inbounds i8, ptr %t18, i64 %t20
  %t22 = load ptr, ptr %this.addr, align 8
  %t23 = sext i32 0 to i64
  %t24 = mul i64 %t23, 8
  %t25 = getelementptr inbounds i8, ptr %t22, i64 %t24
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t25, ptr align 4 %t21, i64 8, i1 false)
  %t26 = load ptr, ptr %this.addr, align 8
  %t27 = sext i32 1 to i64
  %t28 = mul i64 %t27, 8
  %t29 = getelementptr inbounds i8, ptr %t26, i64 %t28
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t29, ptr align 4 %v23, i64 8, i1 false)
  br label %L4
L4:
  ret void
}

$"??$Sort@V<lambda_2_d5048e7b7538a491>@?1??Go@Reg@@QEAAHXZ@@?$Arr@USortable@?1???$?RH@<lambda_1>@?1??Go@Reg@@QEAAHXZ@QEBA@AEBHH@Z@@@QEAAXV<lambda_2_d5048e7b7538a491>@?1??Go@Reg@@QEAAHXZ@@Z" = comdat any

define linkonce_odr dso_local void @"?Add@?$Arr@USortable@?1???$?RJ@<lambda_1>@?1??Go@Reg@@QEAAHXZ@QEBA@AEBJH@Z@@@QEAAXAEBUSortable@?1???$?RJ@<lambda_1>@?1??Go@Reg@@QEAAHXZ@QEBA@AEBJH@Z@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %v17, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 32
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr %t3, align 4
  %t6 = sext i32 %t4 to i64
  %t7 = mul i64 %t6, 8
  %t8 = getelementptr inbounds i8, ptr %t1, i64 %t7
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t8, ptr align 4 %t0, i64 8, i1 false)
  ret void
}

$"?Add@?$Arr@USortable@?1???$?RJ@<lambda_1>@?1??Go@Reg@@QEAAHXZ@QEBA@AEBJH@Z@@@QEAAXAEBUSortable@?1???$?RJ@<lambda_1>@?1??Go@Reg@@QEAAHXZ@QEBA@AEBJH@Z@@Z" = comdat any

define internal zeroext i1 @"lambda.6"(ptr %closure, ptr %a0, ptr %a1) {
L0:
  %v37 = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  store ptr %a1, ptr %v38, align 8
  %t0 = load ptr, ptr %v37, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v38, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp sgt i32 %t1, %t3
  ret i1 %t4
}

define linkonce_odr dso_local void @"??$Sort@V<lambda_2_22f6cb2a5150a7fd>@?1??Go@Reg@@QEAAHXZ@@?$Arr@USortable@?1???$?RJ@<lambda_1>@?1??Go@Reg@@QEAAHXZ@QEBA@AEBJH@Z@@@QEAAXV<lambda_2_22f6cb2a5150a7fd>@?1??Go@Reg@@QEAAHXZ@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca [1 x i8], align 1
  %v23 = alloca [8 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v20, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 32
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t2, 1
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = sext i32 0 to i64
  %t6 = mul i64 %t5, 8
  %t7 = getelementptr inbounds i8, ptr %t4, i64 %t6
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = sext i32 1 to i64
  %t10 = mul i64 %t9, 8
  %t11 = getelementptr inbounds i8, ptr %t8, i64 %t10
  %t12 = call zeroext i1 @"lambda.6"(ptr %v20, ptr %t11, ptr %t7)
  br label %L2
L2:
  %t13 = phi i1 [ false, %L0 ], [ %t12, %L1 ]
  br i1 %t13, label %L3, label %L4
L3:
  %t14 = load ptr, ptr %this.addr, align 8
  %t15 = sext i32 0 to i64
  %t16 = mul i64 %t15, 8
  %t17 = getelementptr inbounds i8, ptr %t14, i64 %t16
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v23, ptr align 4 %t17, i64 8, i1 false)
  %t18 = load ptr, ptr %this.addr, align 8
  %t19 = sext i32 1 to i64
  %t20 = mul i64 %t19, 8
  %t21 = getelementptr inbounds i8, ptr %t18, i64 %t20
  %t22 = load ptr, ptr %this.addr, align 8
  %t23 = sext i32 0 to i64
  %t24 = mul i64 %t23, 8
  %t25 = getelementptr inbounds i8, ptr %t22, i64 %t24
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t25, ptr align 4 %t21, i64 8, i1 false)
  %t26 = load ptr, ptr %this.addr, align 8
  %t27 = sext i32 1 to i64
  %t28 = mul i64 %t27, 8
  %t29 = getelementptr inbounds i8, ptr %t26, i64 %t28
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t29, ptr align 4 %v23, i64 8, i1 false)
  br label %L4
L4:
  ret void
}

$"??$Sort@V<lambda_2_22f6cb2a5150a7fd>@?1??Go@Reg@@QEAAHXZ@@?$Arr@USortable@?1???$?RJ@<lambda_1>@?1??Go@Reg@@QEAAHXZ@QEBA@AEBJH@Z@@@QEAAXV<lambda_2_22f6cb2a5150a7fd>@?1??Go@Reg@@QEAAHXZ@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

