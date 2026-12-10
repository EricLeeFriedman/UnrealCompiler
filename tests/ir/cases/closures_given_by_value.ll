target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?run_inline@@YAHXZ"()
  ret i32 %t0
}

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v52 = alloca ptr, align 8
  %v54 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v52, align 8
  store i32 %a0, ptr %v54, align 4
  %t0 = load i32, ptr %v54, align 4
  %t1 = load ptr, ptr %v52, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v55 = alloca i32, align 4
  store i32 %a0, ptr %v55, align 4
  %t0 = load i32, ptr %v55, align 4
  %t1 = mul nsw i32 %t0, 3
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"?run_inline@@YAHXZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %v49 = alloca [4 x i8], align 4
  %v50 = alloca [4 x i8], align 4
  %v51 = alloca [4 x [16 x i8]], align 8
  %v52 = alloca i32, align 4
  %v53 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v49, i8 0, i64 4, i1 false)
  store i32 1, ptr %v49, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v50, i8 0, i64 4, i1 false)
  store i32 2, ptr %v50, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v51, i8 0, i64 64, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v51, i8 0, i64 16, i1 false)
  store ptr %v50, ptr %v51, align 8
  %t0 = getelementptr inbounds i8, ptr %v51, i64 8
  store i32 1, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v51, i64 16
  call void @llvm.memset.p0.i64(ptr align 8 %t1, i8 0, i64 16, i1 false)
  store ptr %v49, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 2, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v51, i64 32
  call void @llvm.memset.p0.i64(ptr align 8 %t3, i8 0, i64 16, i1 false)
  store ptr %v49, ptr %t3, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  store i32 5, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %v51, i64 48
  call void @llvm.memset.p0.i64(ptr align 8 %t5, i8 0, i64 16, i1 false)
  store ptr %v50, ptr %t5, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  store i32 7, ptr %t6, align 4
  store i32 3, ptr %v52, align 4
  %t7 = load i32, ptr %v52, align 4
  store i32 %t7, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v53, ptr align 4 %m0, i64 4, i1 false)
  %t8 = call i32 @"?find@Owner@@QEBAHPEBUItem@@H@Z"(ptr %v49, ptr %v51, i32 4)
  %t9 = call i32 @"?find@Owner@@QEBAHPEBUItem@@H@Z"(ptr %v50, ptr %v51, i32 4)
  %t10 = mul nsw i32 %t9, 10
  %t11 = add nsw i32 %t8, %t10
  %t12 = sext i32 1 to i64
  %t13 = call i32 @"?many@Owner@@QEBAHPEBUItem@@HI_J@Z"(ptr %v49, ptr %v51, i32 4, i32 4, i64 %t12)
  %t14 = mul nsw i32 %t13, 100
  %t15 = add nsw i32 %t11, %t14
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v53, i64 4, i1 false)
  %t16 = load i32, ptr %m1, align 4
  %t17 = call i32 @"??$twice@V<lambda_1>@?0??run_inline@@YAHXZ@@@YAHV<lambda_1>@?0??run_inline@@YAHXZ@H@Z"(i32 %t16, i32 1)
  %t18 = mul nsw i32 %t17, 10000
  %t19 = add nsw i32 %t15, %t18
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m2, ptr align 1 %m3, i64 1, i1 false)
  %t20 = load i8, ptr %m2, align 1
  %t21 = call i32 @"??$twice@V<lambda_2>@?0??run_inline@@YAHXZ@@@YAHV<lambda_2>@?0??run_inline@@YAHXZ@H@Z"(i8 %t20, i32 2)
  %t22 = mul nsw i32 %t21, 100000
  %t23 = add nsw i32 %t19, %t22
  ret i32 %t23
}

$"?run_inline@@YAHXZ" = comdat any

define internal zeroext i1 @"lambda.2"(ptr %closure, ptr %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v46, align 8
  %t0 = load ptr, ptr %v46, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = icmp eq ptr %t1, %t2
  ret i1 %t3
}

define linkonce_odr dso_local i32 @"?find@Owner@@QEBAHPEBUItem@@H@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  %v39 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v38, align 8
  store i32 %a1, ptr %v39, align 4
  %t0 = load ptr, ptr %v38, align 8
  %t1 = load i32, ptr %v39, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  store ptr %t2, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t3 = load i64, ptr %m0, align 8
  %t4 = call i32 @"??$index_of@V<lambda_1>@?0??find@Owner@@QEBAHPEBUItem@@H@Z@@@YAHPEBUItem@@HV<lambda_1>@?0??find@Owner@@QEBAH0H@Z@@Z"(ptr %t0, i32 %t1, i64 %t3)
  ret i32 %t4
}

$"?find@Owner@@QEBAHPEBUItem@@H@Z" = comdat any

define internal zeroext i1 @"lambda.3"(ptr %closure, ptr %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  %v47 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v43, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v44, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 16
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v47, align 8
  %t0 = load ptr, ptr %v47, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = icmp eq ptr %t1, %t2
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = load ptr, ptr %v47, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = load ptr, ptr %v44, align 8
  %t8 = load i64, ptr %t7, align 8
  %t9 = zext i32 %t6 to i64
  %t10 = add nsw i64 %t9, %t8
  %t11 = load ptr, ptr %v43, align 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = zext i32 %t12 to i64
  %t14 = icmp sge i64 %t10, %t13
  br label %L2
L2:
  %t15 = phi i1 [ false, %L0 ], [ %t14, %L1 ]
  ret i1 %t15
}

define linkonce_odr dso_local i32 @"?many@Owner@@QEBAHPEBUItem@@HI_J@Z"(ptr %this, ptr %a0, i32 %a1, i32 %a2, i64 %a3) comdat {
L0:
  %m0 = alloca [24 x i8], align 8
  %m1 = alloca [24 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  %v42 = alloca i32, align 4
  %v43 = alloca i32, align 4
  %v44 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v41, align 8
  store i32 %a1, ptr %v42, align 4
  store i32 %a2, ptr %v43, align 4
  store i64 %a3, ptr %v44, align 8
  %t0 = load ptr, ptr %v41, align 8
  %t1 = load i32, ptr %v42, align 4
  %t2 = load i32, ptr %v43, align 4
  store i32 %t2, ptr %m1, align 4
  %t3 = getelementptr inbounds i8, ptr %m1, i64 8
  %t4 = load i64, ptr %v44, align 8
  store i64 %t4, ptr %t3, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = getelementptr inbounds i8, ptr %m1, i64 16
  store ptr %t5, ptr %t6, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 24, i1 false)
  %t7 = call i32 @"??$count_if@V<lambda_1>@?0??many@Owner@@QEBAHPEBUItem@@HI_J@Z@@@YAHPEBUItem@@HV<lambda_1>@?0??many@Owner@@QEBAH0HI_J@Z@@Z"(ptr %t0, i32 %t1, ptr %m0)
  ret i32 %t7
}

$"?many@Owner@@QEBAHPEBUItem@@HI_J@Z" = comdat any

define linkonce_odr dso_local i32 @"??$twice@V<lambda_1>@?0??run_inline@@YAHXZ@@@YAHV<lambda_1>@?0??run_inline@@YAHXZ@H@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v31 = alloca [4 x i8], align 4
  %v32 = alloca i32, align 4
  store i32 %a0, ptr %v31, align 4
  store i32 %a1, ptr %v32, align 4
  %t0 = load i32, ptr %v32, align 4
  %t1 = call i32 @"lambda.0"(ptr %v31, i32 %t0)
  %t2 = call i32 @"lambda.0"(ptr %v31, i32 %t1)
  ret i32 %t2
}

$"??$twice@V<lambda_1>@?0??run_inline@@YAHXZ@@@YAHV<lambda_1>@?0??run_inline@@YAHXZ@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$twice@V<lambda_2>@?0??run_inline@@YAHXZ@@@YAHV<lambda_2>@?0??run_inline@@YAHXZ@H@Z"(i8 %a0, i32 %a1) comdat {
L0:
  %v31 = alloca [1 x i8], align 1
  %v32 = alloca i32, align 4
  store i8 %a0, ptr %v31, align 1
  store i32 %a1, ptr %v32, align 4
  %t0 = load i32, ptr %v32, align 4
  %t1 = call i32 @"lambda.1"(ptr %v31, i32 %t0)
  %t2 = call i32 @"lambda.1"(ptr %v31, i32 %t1)
  ret i32 %t2
}

$"??$twice@V<lambda_2>@?0??run_inline@@YAHXZ@@@YAHV<lambda_2>@?0??run_inline@@YAHXZ@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$index_of@V<lambda_1>@?0??find@Owner@@QEBAHPEBUItem@@H@Z@@@YAHPEBUItem@@HV<lambda_1>@?0??find@Owner@@QEBAH0H@Z@@Z"(ptr %a0, i32 %a1, i64 %a2) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %v16 = alloca ptr, align 8
  %v17 = alloca i32, align 4
  %v18 = alloca [8 x i8], align 8
  %v21 = alloca i32, align 4
  store ptr %a0, ptr %v16, align 8
  store i32 %a1, ptr %v17, align 4
  store i64 %a2, ptr %v18, align 8
  store i32 0, ptr %v21, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v21, align 4
  %t1 = load i32, ptr %v17, align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load ptr, ptr %v16, align 8
  %t4 = load i32, ptr %v21, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = mul i64 %t5, 16
  %t7 = getelementptr inbounds i8, ptr %t3, i64 %t6
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %t7, i64 16, i1 false)
  %t8 = call zeroext i1 @"lambda.2"(ptr %v18, ptr %m0)
  br i1 %t8, label %L5, label %L6
L5:
  %t9 = load i32, ptr %v21, align 4
  ret i32 %t9
L6:
  br label %L3
L3:
  %t10 = load i32, ptr %v21, align 4
  %t11 = add nsw i32 %t10, 1
  store i32 %t11, ptr %v21, align 4
  br label %L1
L4:
  %t12 = sub nsw i32 0, 1
  ret i32 %t12
}

$"??$index_of@V<lambda_1>@?0??find@Owner@@QEBAHPEBUItem@@H@Z@@@YAHPEBUItem@@HV<lambda_1>@?0??find@Owner@@QEBAH0H@Z@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$count_if@V<lambda_1>@?0??many@Owner@@QEBAHPEBUItem@@HI_J@Z@@@YAHPEBUItem@@HV<lambda_1>@?0??many@Owner@@QEBAH0HI_J@Z@@Z"(ptr %a0, i32 %a1, ptr %a2) comdat {
L0:
  %m0 = alloca [24 x i8], align 8
  %v23 = alloca ptr, align 8
  %v24 = alloca i32, align 4
  %v25 = alloca ptr, align 8
  %v28 = alloca i32, align 4
  %v29 = alloca i32, align 4
  store ptr %a0, ptr %v23, align 8
  store i32 %a1, ptr %v24, align 4
  store ptr %a2, ptr %v25, align 8
  store i32 0, ptr %v28, align 4
  store i32 0, ptr %v29, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v29, align 4
  %t1 = load i32, ptr %v24, align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load ptr, ptr %v25, align 8
  %t4 = load ptr, ptr %v23, align 8
  %t5 = load i32, ptr %v29, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = mul i64 %t6, 16
  %t8 = getelementptr inbounds i8, ptr %t4, i64 %t7
  %t9 = call zeroext i1 @"lambda.3"(ptr %t3, ptr %t8)
  br i1 %t9, label %L5, label %L6
L5:
  br label %L7
L6:
  br label %L7
L7:
  %t10 = phi i32 [ 1, %L5 ], [ 0, %L6 ]
  %t11 = load i32, ptr %v28, align 4
  %t12 = add nsw i32 %t11, %t10
  store i32 %t12, ptr %v28, align 4
  br label %L3
L3:
  %t13 = load i32, ptr %v29, align 4
  %t14 = add nsw i32 %t13, 1
  store i32 %t14, ptr %v29, align 4
  br label %L1
L4:
  %t15 = load i32, ptr %v28, align 4
  %t16 = load ptr, ptr %v23, align 8
  %t17 = load i32, ptr %v24, align 4
  %t18 = load ptr, ptr %v25, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %t18, i64 24, i1 false)
  %t19 = call i32 @"??$index_of@V<lambda_1>@?0??many@Owner@@QEBAHPEBUItem@@HI_J@Z@@@YAHPEBUItem@@HV<lambda_1>@?0??many@Owner@@QEBAH0HI_J@Z@@Z"(ptr %t16, i32 %t17, ptr %m0)
  %t20 = mul nsw i32 %t19, 10
  %t21 = add nsw i32 %t15, %t20
  ret i32 %t21
}

$"??$count_if@V<lambda_1>@?0??many@Owner@@QEBAHPEBUItem@@HI_J@Z@@@YAHPEBUItem@@HV<lambda_1>@?0??many@Owner@@QEBAH0HI_J@Z@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$index_of@V<lambda_1>@?0??many@Owner@@QEBAHPEBUItem@@HI_J@Z@@@YAHPEBUItem@@HV<lambda_1>@?0??many@Owner@@QEBAH0HI_J@Z@@Z"(ptr %a0, i32 %a1, ptr %a2) comdat {
L0:
  %v16 = alloca ptr, align 8
  %v17 = alloca i32, align 4
  %v18 = alloca ptr, align 8
  %v21 = alloca i32, align 4
  store ptr %a0, ptr %v16, align 8
  store i32 %a1, ptr %v17, align 4
  store ptr %a2, ptr %v18, align 8
  store i32 0, ptr %v21, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v21, align 4
  %t1 = load i32, ptr %v17, align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load ptr, ptr %v18, align 8
  %t4 = load ptr, ptr %v16, align 8
  %t5 = load i32, ptr %v21, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = mul i64 %t6, 16
  %t8 = getelementptr inbounds i8, ptr %t4, i64 %t7
  %t9 = call zeroext i1 @"lambda.3"(ptr %t3, ptr %t8)
  br i1 %t9, label %L5, label %L6
L5:
  %t10 = load i32, ptr %v21, align 4
  ret i32 %t10
L6:
  br label %L3
L3:
  %t11 = load i32, ptr %v21, align 4
  %t12 = add nsw i32 %t11, 1
  store i32 %t12, ptr %v21, align 4
  br label %L1
L4:
  %t13 = sub nsw i32 0, 1
  ret i32 %t13
}

$"??$index_of@V<lambda_1>@?0??many@Owner@@QEBAHPEBUItem@@HI_J@Z@@@YAHPEBUItem@@HV<lambda_1>@?0??many@Owner@@QEBAH0HI_J@Z@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

