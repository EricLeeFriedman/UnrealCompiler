target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v46 = alloca i32, align 4
  store i32 %a0, ptr %v46, align 4
  %t0 = load i32, ptr %v46, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v47 = alloca i32, align 4
  store i32 %a0, ptr %v47, align 4
  %t0 = load i32, ptr %v47, align 4
  ret i32 %t0
}

define internal i32 @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %v48 = alloca i32, align 4
  store i32 %a0, ptr %v48, align 4
  %t0 = load i32, ptr %v48, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %v45 = alloca [3 x i32], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v45, i8 0, i64 12, i1 false)
  store i32 1, ptr %v45, align 4
  %t0 = getelementptr inbounds i8, ptr %v45, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v45, i64 8
  store i32 3, ptr %t1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t2 = load i8, ptr %m0, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m2, ptr align 1 %m3, i64 1, i1 false)
  %t3 = load i8, ptr %m2, align 1
  call void @"??$apply@V<lambda_1>@?0??run@@YAHXZ@V<lambda_2>@?0??2@YAHXZ@@@YAXPEAHV<lambda_1>@?0??run@@YAHXZ@V<lambda_2>@?0??1@YAHXZ@@Z"(ptr %v45, i8 %t2, i8 %t3)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m4, ptr align 1 %m5, i64 1, i1 false)
  %t4 = load i8, ptr %m4, align 1
  call void @"??$apply@V<lambda_3>@?0??run@@YAHXZ@W4ESkip@L@@@@YAXPEAHV<lambda_3>@?0??run@@YAHXZ@W4ESkip@L@@@Z"(ptr %v45, i8 %t4, i32 0)
  %t5 = sext i32 0 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %v45, i64 %t6
  %t8 = load i32, ptr %t7, align 4
  %t9 = sext i32 1 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %v45, i64 %t10
  %t12 = load i32, ptr %t11, align 4
  %t13 = mul nsw i32 %t12, 10
  %t14 = add nsw i32 %t8, %t13
  %t15 = sext i32 2 to i64
  %t16 = mul i64 %t15, 4
  %t17 = getelementptr inbounds i8, ptr %v45, i64 %t16
  %t18 = load i32, ptr %t17, align 4
  %t19 = mul nsw i32 %t18, 100
  %t20 = add nsw i32 %t14, %t19
  ret i32 %t20
}

define internal void @"lambda.3"(ptr %closure, i32 %a0) {
L0:
  %v38 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  %v43 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v38, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v39, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 16
  %r2 = load ptr, ptr %c2, align 8
  store ptr %r2, ptr %v40, align 8
  store i32 %a0, ptr %v43, align 4
  %t0 = load ptr, ptr %v39, align 8
  %t1 = load ptr, ptr %v38, align 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load i32, ptr %v43, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %t2, i64 %t5
  %t7 = load i32, ptr %t6, align 4
  %t8 = call i32 @"lambda.0"(ptr %t0, i32 %t7)
  %t9 = load ptr, ptr %v38, align 8
  %t10 = load ptr, ptr %t9, align 8
  %t11 = load i32, ptr %v43, align 4
  %t12 = sext i32 %t11 to i64
  %t13 = mul i64 %t12, 4
  %t14 = getelementptr inbounds i8, ptr %t10, i64 %t13
  store i32 %t8, ptr %t14, align 4
  %t15 = load ptr, ptr %v40, align 8
  %t16 = load i32, ptr %v43, align 4
  %t17 = call i32 @"lambda.1"(ptr %t15, i32 %t16)
  %t18 = load ptr, ptr %v38, align 8
  %t19 = load ptr, ptr %t18, align 8
  %t20 = load i32, ptr %v43, align 4
  %t21 = sext i32 %t20 to i64
  %t22 = mul i64 %t21, 4
  %t23 = getelementptr inbounds i8, ptr %t19, i64 %t22
  %t24 = load i32, ptr %t23, align 4
  %t25 = add nsw i32 %t24, %t17
  store i32 %t25, ptr %t23, align 4
  ret void
}

define linkonce_odr dso_local void @"??$apply@V<lambda_1>@?0??run@@YAHXZ@V<lambda_2>@?0??2@YAHXZ@@@YAXPEAHV<lambda_1>@?0??run@@YAHXZ@V<lambda_2>@?0??1@YAHXZ@@Z"(ptr %a0, i8 %a1, i8 %a2) comdat {
L0:
  %m0 = alloca [24 x i8], align 8
  %m1 = alloca [24 x i8], align 8
  %v38 = alloca ptr, align 8
  %v39 = alloca [1 x i8], align 1
  %v40 = alloca [1 x i8], align 1
  store ptr %a0, ptr %v38, align 8
  store i8 %a1, ptr %v39, align 1
  store i8 %a2, ptr %v40, align 1
  %t0 = load ptr, ptr %v38, align 8
  store ptr %t0, ptr %m1, align 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr %v39, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %m1, i64 16
  store ptr %v40, ptr %t2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 24, i1 false)
  call void @"??$each@V<lambda_1>@?0???$apply@V<lambda_1>@?0??run@@YAHXZ@V<lambda_2>@?0??2@YAHXZ@@@YAXPEAHV1?0??run@@YAHXZ@V<lambda_2>@?0??2@YAHXZ@@Z@@@YAXHV<lambda_1>@?0???$apply@V<lambda_1>@?0??run@@YAHXZ@V<lambda_2>@?0??2@YAHXZ@@@YAXPEAHV0?0??run@@YAHXZ@V<lambda_2>@?0??1@YAHXZ@@Z@@Z"(i32 3, ptr %m0)
  ret void
}

$"??$apply@V<lambda_1>@?0??run@@YAHXZ@V<lambda_2>@?0??2@YAHXZ@@@YAXPEAHV<lambda_1>@?0??run@@YAHXZ@V<lambda_2>@?0??1@YAHXZ@@Z" = comdat any

define internal void @"lambda.4"(ptr %closure, i32 %a0) {
L0:
  %v38 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  %v43 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v38, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v39, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 16
  %r2 = load ptr, ptr %c2, align 8
  store ptr %r2, ptr %v40, align 8
  store i32 %a0, ptr %v43, align 4
  %t0 = load ptr, ptr %v39, align 8
  %t1 = load ptr, ptr %v38, align 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load i32, ptr %v43, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %t2, i64 %t5
  %t7 = load i32, ptr %t6, align 4
  %t8 = call i32 @"lambda.2"(ptr %t0, i32 %t7)
  %t9 = load ptr, ptr %v38, align 8
  %t10 = load ptr, ptr %t9, align 8
  %t11 = load i32, ptr %v43, align 4
  %t12 = sext i32 %t11 to i64
  %t13 = mul i64 %t12, 4
  %t14 = getelementptr inbounds i8, ptr %t10, i64 %t13
  store i32 %t8, ptr %t14, align 4
  ret void
}

define linkonce_odr dso_local void @"??$apply@V<lambda_3>@?0??run@@YAHXZ@W4ESkip@L@@@@YAXPEAHV<lambda_3>@?0??run@@YAHXZ@W4ESkip@L@@@Z"(ptr %a0, i8 %a1, i32 %a2) comdat {
L0:
  %m0 = alloca [24 x i8], align 8
  %m1 = alloca [24 x i8], align 8
  %v38 = alloca ptr, align 8
  %v39 = alloca [1 x i8], align 1
  %v40 = alloca i32, align 4
  store ptr %a0, ptr %v38, align 8
  store i8 %a1, ptr %v39, align 1
  store i32 %a2, ptr %v40, align 4
  %t0 = load ptr, ptr %v38, align 8
  store ptr %t0, ptr %m1, align 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr %v39, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %m1, i64 16
  store ptr %v40, ptr %t2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 24, i1 false)
  call void @"??$each@V<lambda_1>@?0???$apply@V<lambda_3>@?0??run@@YAHXZ@W4ESkip@L@@@@YAXPEAHV<lambda_3>@?0??run@@YAHXZ@W4ESkip@L@@@Z@@@YAXHV<lambda_1>@?0???$apply@V<lambda_3>@?0??run@@YAHXZ@W4ESkip@L@@@@YAXPEAHV<lambda_3>@?0??run@@YAHXZ@W4ESkip@L@@@Z@@Z"(i32 3, ptr %m0)
  ret void
}

$"??$apply@V<lambda_3>@?0??run@@YAHXZ@W4ESkip@L@@@@YAXPEAHV<lambda_3>@?0??run@@YAHXZ@W4ESkip@L@@@Z" = comdat any

define linkonce_odr dso_local void @"??$each@V<lambda_1>@?0???$apply@V<lambda_1>@?0??run@@YAHXZ@V<lambda_2>@?0??2@YAHXZ@@@YAXPEAHV1?0??run@@YAHXZ@V<lambda_2>@?0??2@YAHXZ@@Z@@@YAXHV<lambda_1>@?0???$apply@V<lambda_1>@?0??run@@YAHXZ@V<lambda_2>@?0??2@YAHXZ@@@YAXPEAHV0?0??run@@YAHXZ@V<lambda_2>@?0??1@YAHXZ@@Z@@Z"(i32 %a0, ptr %a1) comdat {
L0:
  %v31 = alloca i32, align 4
  %v32 = alloca ptr, align 8
  %v35 = alloca i32, align 4
  store i32 %a0, ptr %v31, align 4
  store ptr %a1, ptr %v32, align 8
  store i32 0, ptr %v35, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v35, align 4
  %t1 = load i32, ptr %v31, align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load ptr, ptr %v32, align 8
  %t4 = load i32, ptr %v35, align 4
  call void @"lambda.3"(ptr %t3, i32 %t4)
  br label %L3
L3:
  %t5 = load i32, ptr %v35, align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr %v35, align 4
  br label %L1
L4:
  ret void
}

$"??$each@V<lambda_1>@?0???$apply@V<lambda_1>@?0??run@@YAHXZ@V<lambda_2>@?0??2@YAHXZ@@@YAXPEAHV1?0??run@@YAHXZ@V<lambda_2>@?0??2@YAHXZ@@Z@@@YAXHV<lambda_1>@?0???$apply@V<lambda_1>@?0??run@@YAHXZ@V<lambda_2>@?0??2@YAHXZ@@@YAXPEAHV0?0??run@@YAHXZ@V<lambda_2>@?0??1@YAHXZ@@Z@@Z" = comdat any

define linkonce_odr dso_local void @"??$each@V<lambda_1>@?0???$apply@V<lambda_3>@?0??run@@YAHXZ@W4ESkip@L@@@@YAXPEAHV<lambda_3>@?0??run@@YAHXZ@W4ESkip@L@@@Z@@@YAXHV<lambda_1>@?0???$apply@V<lambda_3>@?0??run@@YAHXZ@W4ESkip@L@@@@YAXPEAHV<lambda_3>@?0??run@@YAHXZ@W4ESkip@L@@@Z@@Z"(i32 %a0, ptr %a1) comdat {
L0:
  %v31 = alloca i32, align 4
  %v32 = alloca ptr, align 8
  %v35 = alloca i32, align 4
  store i32 %a0, ptr %v31, align 4
  store ptr %a1, ptr %v32, align 8
  store i32 0, ptr %v35, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v35, align 4
  %t1 = load i32, ptr %v31, align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load ptr, ptr %v32, align 8
  %t4 = load i32, ptr %v35, align 4
  call void @"lambda.4"(ptr %t3, i32 %t4)
  br label %L3
L3:
  %t5 = load i32, ptr %v35, align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr %v35, align 4
  br label %L1
L4:
  ret void
}

$"??$each@V<lambda_1>@?0???$apply@V<lambda_3>@?0??run@@YAHXZ@W4ESkip@L@@@@YAXPEAHV<lambda_3>@?0??run@@YAHXZ@W4ESkip@L@@@Z@@@YAXHV<lambda_1>@?0???$apply@V<lambda_3>@?0??run@@YAHXZ@W4ESkip@L@@@@YAXPEAHV<lambda_3>@?0??run@@YAHXZ@W4ESkip@L@@@Z@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

