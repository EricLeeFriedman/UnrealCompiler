target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?sum_of_captures@@YAHXZ"()
  ret i32 %t0
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v27 = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v27, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v28, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 100
  %t3 = load ptr, ptr %v28, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %v27 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v27, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10000
  ret i32 %t2
}

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %v28 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v28, align 8
  %t0 = load ptr, ptr %v28, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load double, ptr %t1, align 8
  %t3 = sitofp i32 2 to double
  %t4 = fmul double %t2, %t3
  %t5 = fptosi double %t4 to i32
  ret i32 %t5
}

define internal i32 @"lambda.3"(ptr %closure) {
L0:
  %v30 = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v30, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v31, align 8
  %t0 = load ptr, ptr %v30, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v30, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = load ptr, ptr %v31, align 8
  %t6 = load double, ptr %t5, align 8
  %t7 = fptosi double %t6 to i32
  %t8 = add nsw i32 %t4, %t7
  ret i32 %t8
}

define linkonce_odr dso_local i32 @"?sum_of_captures@@YAHXZ"() comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [16 x i8], align 8
  %m7 = alloca [16 x i8], align 8
  %m8 = alloca [16 x i8], align 8
  %m9 = alloca [16 x i8], align 8
  %v24 = alloca [2 x [24 x i8]], align 8
  %v25 = alloca i32, align 4
  %v26 = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  %v29 = alloca [16 x i8], align 8
  %v30 = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v24, i8 0, i64 48, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v24, i8 0, i64 24, i1 false)
  store i32 1, ptr %v24, align 4
  %t0 = getelementptr inbounds i8, ptr %v24, i64 8
  call void @llvm.memset.p0.i64(ptr align 8 %t0, i8 0, i64 16, i1 false)
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  store double 0x400C000000000000, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %v24, i64 24
  call void @llvm.memset.p0.i64(ptr align 8 %t2, i8 0, i64 24, i1 false)
  store i32 4, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  call void @llvm.memset.p0.i64(ptr align 8 %t3, i8 0, i64 16, i1 false)
  store i32 5, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  store double 0x401A000000000000, ptr %t4, align 8
  store i32 0, ptr %v25, align 4
  store ptr %v24, ptr %m0, align 8
  %t5 = getelementptr inbounds i8, ptr %v24, i64 48
  store ptr %t5, ptr %m1, align 8
  br label %L1
L1:
  %t6 = load ptr, ptr %m0, align 8
  %t7 = load ptr, ptr %m1, align 8
  %t8 = icmp ne ptr %t6, %t7
  br i1 %t8, label %L2, label %L4
L2:
  %t9 = load ptr, ptr %m0, align 8
  store ptr %t9, ptr %v26, align 8
  %t10 = load ptr, ptr %v26, align 8
  store ptr %t10, ptr %v27, align 8
  %t11 = load ptr, ptr %v26, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 8
  store ptr %t12, ptr %v28, align 8
  %t13 = load ptr, ptr %v27, align 8
  store ptr %t13, ptr %m3, align 8
  %t14 = getelementptr inbounds i8, ptr %m3, i64 8
  %t15 = load ptr, ptr %v28, align 8
  store ptr %t15, ptr %t14, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m3, i64 16, i1 false)
  %t16 = call i32 @"??$call@V<lambda_1>@?0??sum_of_captures@@YAHXZ@@@YAHV<lambda_1>@?0??sum_of_captures@@YAHXZ@@Z"(ptr %m2)
  %t17 = load i32, ptr %v25, align 4
  %t18 = add nsw i32 %t17, %t16
  store i32 %t18, ptr %v25, align 4
  %t19 = load ptr, ptr %v27, align 8
  %t20 = load i32, ptr %t19, align 4
  store i32 %t20, ptr %m5, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m4, ptr align 4 %m5, i64 4, i1 false)
  %t21 = load i32, ptr %m4, align 4
  %t22 = call i32 @"??$call@V<lambda_2>@?0??sum_of_captures@@YAHXZ@@@YAHV<lambda_2>@?0??sum_of_captures@@YAHXZ@@Z"(i32 %t21)
  %t23 = load i32, ptr %v25, align 4
  %t24 = add nsw i32 %t23, %t22
  store i32 %t24, ptr %v25, align 4
  %t25 = load ptr, ptr %v28, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m7, ptr align 1 %t25, i64 16, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m6, ptr align 8 %m7, i64 16, i1 false)
  %t26 = call i32 @"??$call@V<lambda_3>@?0??sum_of_captures@@YAHXZ@@@YAHV<lambda_3>@?0??sum_of_captures@@YAHXZ@@Z"(ptr %m6)
  %t27 = load i32, ptr %v25, align 4
  %t28 = add nsw i32 %t27, %t26
  store i32 %t28, ptr %v25, align 4
  br label %L3
L3:
  %t29 = load ptr, ptr %m0, align 8
  %t30 = getelementptr inbounds i8, ptr %t29, i64 24
  store ptr %t30, ptr %m0, align 8
  br label %L1
L4:
  call void @llvm.memset.p0.i64(ptr align 8 %v29, i8 0, i64 16, i1 false)
  store i32 7, ptr %v29, align 4
  %t31 = getelementptr inbounds i8, ptr %v29, i64 8
  store double 0x4021000000000000, ptr %t31, align 8
  store ptr %v29, ptr %v30, align 8
  %t32 = getelementptr inbounds i8, ptr %v29, i64 8
  store ptr %t32, ptr %v31, align 8
  %t33 = load ptr, ptr %v30, align 8
  store ptr %t33, ptr %m9, align 8
  %t34 = getelementptr inbounds i8, ptr %m9, i64 8
  %t35 = load ptr, ptr %v31, align 8
  store ptr %t35, ptr %t34, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m8, ptr align 8 %m9, i64 16, i1 false)
  %t36 = call i32 @"??$call@V<lambda_4>@?0??sum_of_captures@@YAHXZ@@@YAHV<lambda_4>@?0??sum_of_captures@@YAHXZ@@Z"(ptr %m8)
  %t37 = mul nsw i32 %t36, 1000000
  %t38 = load i32, ptr %v25, align 4
  %t39 = add nsw i32 %t38, %t37
  store i32 %t39, ptr %v25, align 4
  %t40 = load i32, ptr %v25, align 4
  %t41 = load ptr, ptr %v30, align 8
  %t42 = load i32, ptr %t41, align 4
  %t43 = add nsw i32 %t40, %t42
  ret i32 %t43
}

$"?sum_of_captures@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$call@V<lambda_1>@?0??sum_of_captures@@YAHXZ@@@YAHV<lambda_1>@?0??sum_of_captures@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v20 = alloca ptr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %v20, align 8
  %t1 = call i32 @"lambda.0"(ptr %t0)
  ret i32 %t1
}

$"??$call@V<lambda_1>@?0??sum_of_captures@@YAHXZ@@@YAHV<lambda_1>@?0??sum_of_captures@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@V<lambda_2>@?0??sum_of_captures@@YAHXZ@@@YAHV<lambda_2>@?0??sum_of_captures@@YAHXZ@@Z"(i32 %a0) comdat {
L0:
  %v20 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v20, align 4
  %t0 = call i32 @"lambda.1"(ptr %v20)
  ret i32 %t0
}

$"??$call@V<lambda_2>@?0??sum_of_captures@@YAHXZ@@@YAHV<lambda_2>@?0??sum_of_captures@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@V<lambda_3>@?0??sum_of_captures@@YAHXZ@@@YAHV<lambda_3>@?0??sum_of_captures@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v20 = alloca ptr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %v20, align 8
  %t1 = call i32 @"lambda.2"(ptr %t0)
  ret i32 %t1
}

$"??$call@V<lambda_3>@?0??sum_of_captures@@YAHXZ@@@YAHV<lambda_3>@?0??sum_of_captures@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@V<lambda_4>@?0??sum_of_captures@@YAHXZ@@@YAHV<lambda_4>@?0??sum_of_captures@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v20 = alloca ptr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %v20, align 8
  %t1 = call i32 @"lambda.3"(ptr %t0)
  ret i32 %t1
}

$"??$call@V<lambda_4>@?0??sum_of_captures@@YAHXZ@@@YAHV<lambda_4>@?0??sum_of_captures@@YAHXZ@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

