target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?can@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v31 = alloca i32, align 4
  store i32 %a0, ptr %v31, align 4
  %t0 = load i32, ptr %v31, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t1 = load i8, ptr %m0, align 1
  %t2 = call i32 @"??$call_with_type@V<lambda_1>@?0??can@@YAHH@Z@@@YAHHV<lambda_1>@?0??can@@YAHH@Z@@Z"(i32 %t0, i8 %t1)
  ret i32 %t2
}

define dso_local i32 @"?direct@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v35 = alloca i32, align 4
  store i32 %a0, ptr %v35, align 4
  %t0 = load i32, ptr %v35, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t1 = load i8, ptr %m0, align 1
  %t2 = call i32 @"??$call_with_type@V<lambda_1>@?0??direct@@YAHH@Z@@@YAHHV<lambda_1>@?0??direct@@YAHH@Z@@Z"(i32 %t0, i8 %t1)
  ret i32 %t2
}

define dso_local i32 @"?allocate@@YAHHH@Z"(i32 %a0, i32 %a1) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v38 = alloca i32, align 4
  %v39 = alloca i32, align 4
  store i32 %a0, ptr %v38, align 4
  store i32 %a1, ptr %v39, align 4
  %t0 = load i32, ptr %v38, align 4
  store ptr %v39, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 8
  %t2 = call i32 @"??$call_with_type@V<lambda_1>@?0??allocate@@YAHHH@Z@@@YAHHV<lambda_1>@?0??allocate@@YAHHH@Z@@Z"(i32 %t0, i64 %t1)
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?can@@YAHH@Z"(i32 0)
  %t1 = call i32 @"?can@@YAHH@Z"(i32 1)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?direct@@YAHH@Z"(i32 2)
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?allocate@@YAHHH@Z"(i32 0, i32 3)
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"?allocate@@YAHHH@Z"(i32 1, i32 3)
  %t11 = mul nsw i32 %t10, 100000
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

define internal i32 @"lambda.3"(ptr %closure, i32 %a0) {
L0:
  %v33 = alloca i32, align 4
  store i32 %a0, ptr %v33, align 4
  ret i32 1
}

define internal i32 @"lambda.4"(ptr %closure, i1 zeroext %a0) {
L0:
  %v33 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v33, align 1
  ret i32 0
}

define internal i32 @"lambda.5"(ptr %closure, float %a0) {
L0:
  %v33 = alloca float, align 4
  store float %a0, ptr %v33, align 4
  ret i32 1
}

define linkonce_odr dso_local i32 @"??$call_with_type@V<lambda_1>@?0??can@@YAHH@Z@@@YAHHV<lambda_1>@?0??can@@YAHH@Z@@Z"(i32 %a0, i8 %a1) comdat {
L0:
  %v27 = alloca i32, align 4
  %v28 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v27, align 4
  store i8 %a1, ptr %v28, align 1
  %t0 = load i32, ptr %v27, align 4
  switch i32 %t0, label %L4 [
    i32 0, label %L2
    i32 1, label %L3
  ]
L2:
  %t1 = call i32 @"lambda.3"(ptr %v28, i32 0)
  ret i32 %t1
L3:
  %t2 = call i32 @"lambda.4"(ptr %v28, i1 zeroext false)
  ret i32 %t2
L4:
  %t3 = call i32 @"lambda.5"(ptr %v28, float 0.0)
  ret i32 %t3
L1:
  unreachable
}

$"??$call_with_type@V<lambda_1>@?0??can@@YAHH@Z@@@YAHHV<lambda_1>@?0??can@@YAHH@Z@@Z" = comdat any

define internal i32 @"lambda.6"(ptr %closure, i32 %a0) {
L0:
  %v37 = alloca i32, align 4
  store i32 %a0, ptr %v37, align 4
  %t0 = mul nsw i32 1, 2
  ret i32 %t0
}

define internal i32 @"lambda.7"(ptr %closure, i1 zeroext %a0) {
L0:
  %v37 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v37, align 1
  %t1 = mul nsw i32 0, 2
  ret i32 %t1
}

define internal i32 @"lambda.8"(ptr %closure, float %a0) {
L0:
  %v37 = alloca float, align 4
  store float %a0, ptr %v37, align 4
  %t0 = mul nsw i32 1, 2
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"??$call_with_type@V<lambda_1>@?0??direct@@YAHH@Z@@@YAHHV<lambda_1>@?0??direct@@YAHH@Z@@Z"(i32 %a0, i8 %a1) comdat {
L0:
  %v27 = alloca i32, align 4
  %v28 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v27, align 4
  store i8 %a1, ptr %v28, align 1
  %t0 = load i32, ptr %v27, align 4
  switch i32 %t0, label %L4 [
    i32 0, label %L2
    i32 1, label %L3
  ]
L2:
  %t1 = call i32 @"lambda.6"(ptr %v28, i32 0)
  ret i32 %t1
L3:
  %t2 = call i32 @"lambda.7"(ptr %v28, i1 zeroext false)
  ret i32 %t2
L4:
  %t3 = call i32 @"lambda.8"(ptr %v28, float 0.0)
  ret i32 %t3
L1:
  unreachable
}

$"??$call_with_type@V<lambda_1>@?0??direct@@YAHH@Z@@@YAHHV<lambda_1>@?0??direct@@YAHH@Z@@Z" = comdat any

define internal i32 @"lambda.9"(ptr %closure, i32 %a0) {
L0:
  %v39 = alloca ptr, align 8
  %v41 = alloca i32, align 4
  %v44 = alloca ptr, align 8
  %v45 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v39, align 8
  store i32 %a0, ptr %v41, align 4
  %t0 = load ptr, ptr %v39, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 8
  %t4 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t3)
  store ptr %t4, ptr %v44, align 8
  %t5 = load ptr, ptr %v44, align 8
  %t6 = load ptr, ptr %v39, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = sub nsw i32 %t7, 1
  %t9 = sext i32 %t8 to i64
  %t10 = mul i64 %t9, 8
  %t11 = getelementptr inbounds i8, ptr %t5, i64 %t10
  store double 0x4004000000000000, ptr %t11, align 8
  %t12 = load ptr, ptr %v44, align 8
  %t13 = load ptr, ptr %v39, align 8
  %t14 = load i32, ptr %t13, align 4
  %t15 = sub nsw i32 %t14, 1
  %t16 = sext i32 %t15 to i64
  %t17 = mul i64 %t16, 8
  %t18 = getelementptr inbounds i8, ptr %t12, i64 %t17
  %t19 = load double, ptr %t18, align 8
  %t20 = sitofp i32 4 to double
  %t21 = fmul double %t19, %t20
  %t22 = fptosi double %t21 to i32
  store i32 %t22, ptr %v45, align 4
  %t23 = load ptr, ptr %v44, align 8
  %t24 = icmp ne ptr %t23, null
  br i1 %t24, label %L1, label %L2
L1:
  call void @"??_V@YAXPEAX@Z"(ptr %t23)
  br label %L2
L2:
  %t25 = load i32, ptr %v45, align 4
  ret i32 %t25
L3:
  ret i32 7
}

define internal i32 @"lambda.10"(ptr %closure, i1 zeroext %a0) {
L0:
  %v39 = alloca ptr, align 8
  %v41 = alloca i8, align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v39, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v41, align 1
  ret i32 7
}

define internal i32 @"lambda.11"(ptr %closure, float %a0) {
L0:
  %v39 = alloca ptr, align 8
  %v41 = alloca float, align 4
  %v44 = alloca ptr, align 8
  %v45 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v39, align 8
  store float %a0, ptr %v41, align 4
  %t0 = load ptr, ptr %v39, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 8
  %t4 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t3)
  store ptr %t4, ptr %v44, align 8
  %t5 = load ptr, ptr %v44, align 8
  %t6 = load ptr, ptr %v39, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = sub nsw i32 %t7, 1
  %t9 = sext i32 %t8 to i64
  %t10 = mul i64 %t9, 8
  %t11 = getelementptr inbounds i8, ptr %t5, i64 %t10
  store double 0x4004000000000000, ptr %t11, align 8
  %t12 = load ptr, ptr %v44, align 8
  %t13 = load ptr, ptr %v39, align 8
  %t14 = load i32, ptr %t13, align 4
  %t15 = sub nsw i32 %t14, 1
  %t16 = sext i32 %t15 to i64
  %t17 = mul i64 %t16, 8
  %t18 = getelementptr inbounds i8, ptr %t12, i64 %t17
  %t19 = load double, ptr %t18, align 8
  %t20 = sitofp i32 4 to double
  %t21 = fmul double %t19, %t20
  %t22 = fptosi double %t21 to i32
  store i32 %t22, ptr %v45, align 4
  %t23 = load ptr, ptr %v44, align 8
  %t24 = icmp ne ptr %t23, null
  br i1 %t24, label %L1, label %L2
L1:
  call void @"??_V@YAXPEAX@Z"(ptr %t23)
  br label %L2
L2:
  %t25 = load i32, ptr %v45, align 4
  ret i32 %t25
L3:
  ret i32 7
}

define linkonce_odr dso_local i32 @"??$call_with_type@V<lambda_1>@?0??allocate@@YAHHH@Z@@@YAHHV<lambda_1>@?0??allocate@@YAHHH@Z@@Z"(i32 %a0, i64 %a1) comdat {
L0:
  %v27 = alloca i32, align 4
  %v28 = alloca [8 x i8], align 8
  store i32 %a0, ptr %v27, align 4
  store i64 %a1, ptr %v28, align 8
  %t0 = load i32, ptr %v27, align 4
  switch i32 %t0, label %L4 [
    i32 0, label %L2
    i32 1, label %L3
  ]
L2:
  %t1 = call i32 @"lambda.9"(ptr %v28, i32 0)
  ret i32 %t1
L3:
  %t2 = call i32 @"lambda.10"(ptr %v28, i1 zeroext false)
  ret i32 %t2
L4:
  %t3 = call i32 @"lambda.11"(ptr %v28, float 0.0)
  ret i32 %t3
L1:
  unreachable
}

$"??$call_with_type@V<lambda_1>@?0??allocate@@YAHHH@Z@@@YAHHV<lambda_1>@?0??allocate@@YAHHH@Z@@Z" = comdat any

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)

declare dso_local void @"??_V@YAXPEAX@Z"(ptr)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

