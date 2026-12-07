target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i64 @"?AtOf@@YA_KAEBUGap@@@Z"(ptr %a0) {
L0:
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %v21, align 8
  %t1 = load i64, ptr %t0, align 8
  ret i64 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?go@@YAHXZ"()
  ret i32 %t0
}

define internal i64 @"lambda.0"(ptr %closure, ptr %a0) {
L0:
  %v43 = alloca ptr, align 8
  store ptr %a0, ptr %v43, align 8
  %t0 = load ptr, ptr %v43, align 8
  %t1 = load i64, ptr %t0, align 8
  ret i64 %t1
}

define linkonce_odr dso_local i32 @"?go@@YAHXZ"() comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [8 x i8], align 8
  %m6 = alloca [1 x i8], align 1
  %m7 = alloca [1 x i8], align 1
  %v37 = alloca [5 x [16 x i8]], align 8
  %v38 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  %v41 = alloca float, align 4
  %v42 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v37, i8 0, i64 80, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v37, i8 0, i64 16, i1 false)
  %t0 = sext i32 1 to i64
  store i64 %t0, ptr %v37, align 8
  %t1 = getelementptr inbounds i8, ptr %v37, i64 8
  store i32 0, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v37, i64 16
  call void @llvm.memset.p0.i64(ptr align 8 %t2, i8 0, i64 16, i1 false)
  %t3 = sext i32 3 to i64
  store i64 %t3, ptr %t2, align 8
  %t4 = getelementptr inbounds i8, ptr %t2, i64 8
  store i32 0, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %v37, i64 32
  call void @llvm.memset.p0.i64(ptr align 8 %t5, i8 0, i64 16, i1 false)
  %t6 = sext i32 5 to i64
  store i64 %t6, ptr %t5, align 8
  %t7 = getelementptr inbounds i8, ptr %t5, i64 8
  store i32 0, ptr %t7, align 4
  %t8 = getelementptr inbounds i8, ptr %v37, i64 48
  call void @llvm.memset.p0.i64(ptr align 8 %t8, i8 0, i64 16, i1 false)
  %t9 = sext i32 7 to i64
  store i64 %t9, ptr %t8, align 8
  %t10 = getelementptr inbounds i8, ptr %t8, i64 8
  store i32 0, ptr %t10, align 4
  %t11 = getelementptr inbounds i8, ptr %v37, i64 64
  call void @llvm.memset.p0.i64(ptr align 8 %t11, i8 0, i64 16, i1 false)
  %t12 = sext i32 9 to i64
  store i64 %t12, ptr %t11, align 8
  %t13 = getelementptr inbounds i8, ptr %t11, i64 8
  store i32 0, ptr %t13, align 4
  %t14 = sitofp i32 2 to double
  store double %t14, ptr %m0, align 8
  store ptr %m0, ptr %v38, align 8
  store i32 40, ptr %m1, align 4
  store ptr %m1, ptr %v39, align 8
  %t15 = load ptr, ptr %v39, align 8
  %t16 = load i32, ptr %t15, align 4
  %t17 = add nsw i32 %t16, 2
  store i32 %t17, ptr %t15, align 4
  %t18 = sext i32 1 to i64
  %t19 = mul i64 %t18, 16
  %t20 = getelementptr inbounds i8, ptr %v37, i64 %t19
  %t21 = getelementptr inbounds i8, ptr %t20, i64 8
  %t22 = load i32, ptr %t21, align 4
  %t23 = add nsw i32 %t22, 6
  %t24 = sext i32 %t23 to i64
  store i64 %t24, ptr %m2, align 8
  store ptr %m2, ptr %v40, align 8
  store float 0x3FF8000000000000, ptr %v41, align 4
  %t25 = load float, ptr %v41, align 4
  %t26 = sitofp i32 2 to float
  %t27 = fmul float %t25, %t26
  store float %t27, ptr %m3, align 4
  store ptr %m3, ptr %v42, align 8
  %t28 = sext i32 6 to i64
  store i64 %t28, ptr %m4, align 8
  %t29 = call i32 @"??$lower@UGap@@P6A_KAEBU1@@Z@@YAHPEBUGap@@HAEB_KP6A_KAEBU0@@Z@Z"(ptr %v37, i32 5, ptr %m4, ptr @"?AtOf@@YA_KAEBUGap@@@Z")
  %t30 = sext i32 4 to i64
  store i64 %t30, ptr %m5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m6, ptr align 1 %m7, i64 1, i1 false)
  %t31 = load i8, ptr %m6, align 1
  %t32 = call i32 @"??$lower@UGap@@V<lambda_1>@?0??go@@YAHXZ@@@YAHPEBUGap@@HAEB_KV<lambda_1>@?0??go@@YAHXZ@@Z"(ptr %v37, i32 5, ptr %m5, i8 %t31)
  %t33 = mul nsw i32 %t32, 10
  %t34 = add nsw i32 %t29, %t33
  %t35 = load ptr, ptr %v38, align 8
  %t36 = load double, ptr %t35, align 8
  %t37 = fptosi double %t36 to i32
  %t38 = mul nsw i32 %t37, 100
  %t39 = add nsw i32 %t34, %t38
  %t40 = load ptr, ptr %v39, align 8
  %t41 = load i32, ptr %t40, align 4
  %t42 = mul nsw i32 %t41, 1000
  %t43 = add nsw i32 %t39, %t42
  %t44 = load ptr, ptr %v40, align 8
  %t45 = load i64, ptr %t44, align 8
  %t46 = trunc i64 %t45 to i32
  %t47 = mul nsw i32 %t46, 100000
  %t48 = add nsw i32 %t43, %t47
  %t49 = load ptr, ptr %v42, align 8
  %t50 = load float, ptr %t49, align 4
  %t51 = fptosi float %t50 to i32
  %t52 = mul nsw i32 %t51, 1000000
  %t53 = add nsw i32 %t48, %t52
  ret i32 %t53
}

$"?go@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$lower@UGap@@P6A_KAEBU1@@Z@@YAHPEBUGap@@HAEB_KP6A_KAEBU0@@Z@Z"(ptr %a0, i32 %a1, ptr %a2, ptr %a3) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v25 = alloca ptr, align 8
  %v26 = alloca i32, align 4
  %v27 = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  %v31 = alloca i32, align 4
  %v32 = alloca i32, align 4
  %v33 = alloca i32, align 4
  %v34 = alloca i32, align 4
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  store i32 %a1, ptr %v26, align 4
  store ptr %a2, ptr %v27, align 8
  store ptr %a3, ptr %v28, align 8
  store i32 0, ptr %v31, align 4
  %t0 = load i32, ptr %v26, align 4
  store i32 %t0, ptr %v32, align 4
  br label %L1
L1:
  %t1 = load i32, ptr %v32, align 4
  %t2 = icmp sgt i32 %t1, 0
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = load i32, ptr %v32, align 4
  %t4 = srem i32 %t3, 2
  store i32 %t4, ptr %v33, align 4
  %t5 = load i32, ptr %v32, align 4
  %t6 = sdiv i32 %t5, 2
  store i32 %t6, ptr %v32, align 4
  %t7 = load i32, ptr %v31, align 4
  %t8 = load i32, ptr %v32, align 4
  %t9 = add nsw i32 %t7, %t8
  store i32 %t9, ptr %v34, align 4
  %t10 = load ptr, ptr %v25, align 8
  %t11 = load i32, ptr %v34, align 4
  %t12 = sext i32 %t11 to i64
  %t13 = mul i64 %t12, 16
  %t14 = getelementptr inbounds i8, ptr %t10, i64 %t13
  %t15 = call i64 @"??$Invoke@AEAP6A_KAEBUGap@@@ZAEBU1@@@YA_KAEAP6A_KAEBUGap@@@Z0@Z"(ptr %v28, ptr %t14)
  store i64 %t15, ptr %m0, align 8
  store ptr %m0, ptr %v35, align 8
  %t16 = load ptr, ptr %v35, align 8
  %t17 = load i64, ptr %t16, align 8
  %t18 = load ptr, ptr %v27, align 8
  %t19 = load i64, ptr %t18, align 8
  %t20 = icmp ult i64 %t17, %t19
  br i1 %t20, label %L4, label %L5
L4:
  %t21 = load i32, ptr %v34, align 4
  %t22 = load i32, ptr %v33, align 4
  %t23 = add nsw i32 %t21, %t22
  br label %L6
L5:
  %t24 = load i32, ptr %v31, align 4
  br label %L6
L6:
  %t25 = phi i32 [ %t23, %L4 ], [ %t24, %L5 ]
  store i32 %t25, ptr %v31, align 4
  br label %L1
L3:
  %t26 = load i32, ptr %v31, align 4
  ret i32 %t26
}

$"??$lower@UGap@@P6A_KAEBU1@@Z@@YAHPEBUGap@@HAEB_KP6A_KAEBU0@@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$lower@UGap@@V<lambda_1>@?0??go@@YAHXZ@@@YAHPEBUGap@@HAEB_KV<lambda_1>@?0??go@@YAHXZ@@Z"(ptr %a0, i32 %a1, ptr %a2, i8 %a3) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v25 = alloca ptr, align 8
  %v26 = alloca i32, align 4
  %v27 = alloca ptr, align 8
  %v28 = alloca [1 x i8], align 1
  %v31 = alloca i32, align 4
  %v32 = alloca i32, align 4
  %v33 = alloca i32, align 4
  %v34 = alloca i32, align 4
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  store i32 %a1, ptr %v26, align 4
  store ptr %a2, ptr %v27, align 8
  store i8 %a3, ptr %v28, align 1
  store i32 0, ptr %v31, align 4
  %t0 = load i32, ptr %v26, align 4
  store i32 %t0, ptr %v32, align 4
  br label %L1
L1:
  %t1 = load i32, ptr %v32, align 4
  %t2 = icmp sgt i32 %t1, 0
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = load i32, ptr %v32, align 4
  %t4 = srem i32 %t3, 2
  store i32 %t4, ptr %v33, align 4
  %t5 = load i32, ptr %v32, align 4
  %t6 = sdiv i32 %t5, 2
  store i32 %t6, ptr %v32, align 4
  %t7 = load i32, ptr %v31, align 4
  %t8 = load i32, ptr %v32, align 4
  %t9 = add nsw i32 %t7, %t8
  store i32 %t9, ptr %v34, align 4
  %t10 = load ptr, ptr %v25, align 8
  %t11 = load i32, ptr %v34, align 4
  %t12 = sext i32 %t11 to i64
  %t13 = mul i64 %t12, 16
  %t14 = getelementptr inbounds i8, ptr %t10, i64 %t13
  %t15 = call i64 @"??$Invoke@AEAV<lambda_1>@?0??go@@YAHXZ@AEBUGap@@@@YA_KAEAV<lambda_1>@?0??go@@YAHXZ@AEBUGap@@@Z"(ptr %v28, ptr %t14)
  store i64 %t15, ptr %m0, align 8
  store ptr %m0, ptr %v35, align 8
  %t16 = load ptr, ptr %v35, align 8
  %t17 = load i64, ptr %t16, align 8
  %t18 = load ptr, ptr %v27, align 8
  %t19 = load i64, ptr %t18, align 8
  %t20 = icmp ult i64 %t17, %t19
  br i1 %t20, label %L4, label %L5
L4:
  %t21 = load i32, ptr %v34, align 4
  %t22 = load i32, ptr %v33, align 4
  %t23 = add nsw i32 %t21, %t22
  br label %L6
L5:
  %t24 = load i32, ptr %v31, align 4
  br label %L6
L6:
  %t25 = phi i32 [ %t23, %L4 ], [ %t24, %L5 ]
  store i32 %t25, ptr %v31, align 4
  br label %L1
L3:
  %t26 = load i32, ptr %v31, align 4
  ret i32 %t26
}

$"??$lower@UGap@@V<lambda_1>@?0??go@@YAHXZ@@@YAHPEBUGap@@HAEB_KV<lambda_1>@?0??go@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i64 @"??$Invoke@AEAP6A_KAEBUGap@@@ZAEBU1@@@YA_KAEAP6A_KAEBUGap@@@Z0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v13 = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  store ptr %a0, ptr %v13, align 8
  store ptr %a1, ptr %v46, align 8
  %t0 = load ptr, ptr %v13, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %v46, align 8
  %t3 = call i64 %t1(ptr %t2)
  ret i64 %t3
}

$"??$Invoke@AEAP6A_KAEBUGap@@@ZAEBU1@@@YA_KAEAP6A_KAEBUGap@@@Z0@Z" = comdat any

define linkonce_odr dso_local i64 @"??$Invoke@AEAV<lambda_1>@?0??go@@YAHXZ@AEBUGap@@@@YA_KAEAV<lambda_1>@?0??go@@YAHXZ@AEBUGap@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v13 = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  store ptr %a0, ptr %v13, align 8
  store ptr %a1, ptr %v46, align 8
  %t0 = load ptr, ptr %v13, align 8
  %t1 = load ptr, ptr %v46, align 8
  %t2 = call i64 @"lambda.0"(ptr %t0, ptr %t1)
  ret i64 %t2
}

$"??$Invoke@AEAV<lambda_1>@?0??go@@YAHXZ@AEBUGap@@@@YA_KAEAV<lambda_1>@?0??go@@YAHXZ@AEBUGap@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

