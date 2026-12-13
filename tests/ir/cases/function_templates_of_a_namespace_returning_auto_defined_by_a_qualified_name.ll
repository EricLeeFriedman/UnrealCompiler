target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal zeroext i1 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v49 = alloca i32, align 4
  store i32 %a0, ptr %v49, align 4
  %t0 = load i32, ptr %v49, align 4
  %t1 = icmp sgt i32 %t0, 4
  ret i1 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v47 = alloca i32, align 4
  %v48 = alloca [1 x i8], align 1
  %v50 = alloca i32, align 4
  %v51 = alloca i32, align 4
  store i32 3, ptr %v47, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v48, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v48, i64 1, i1 false)
  %t0 = load i8, ptr %m1, align 1
  %t1 = call zeroext i1 @"??$GetWith@HV<lambda_1>@?0??run@@YAHXZ@@Helpers@@YA?A_TPEBHHV<lambda_1>@?0??run@@YAHXZ@@Z"(ptr %v47, i32 2, i8 %t0)
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  store i32 %t2, ptr %v50, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m2, ptr align 1 %v48, i64 1, i1 false)
  %t3 = load i8, ptr %m2, align 1
  %t4 = call zeroext i1 @"??$GetWith@HV<lambda_1>@?0??run@@YAHXZ@@Helpers@@YA?A_TPEBHHV<lambda_1>@?0??run@@YAHXZ@@Z"(ptr null, i32 2, i8 %t3)
  br i1 %t4, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t5 = phi i32 [ 10, %L4 ], [ 0, %L5 ]
  %t6 = load i32, ptr %v50, align 4
  %t7 = add nsw i32 %t6, %t5
  store i32 %t7, ptr %v50, align 4
  %t8 = call i32 @"??$Scaled@J@Helpers@@YA?A_PJH@Z"(i32 7, i32 3)
  store i32 %t8, ptr %v51, align 4
  %t9 = load i32, ptr %v50, align 4
  %t10 = load i32, ptr %v51, align 4
  %t11 = add nsw i32 %t9, %t10
  %t12 = call i32 @"??$Plain@N@Helpers@@YAHN@Z"(double 0x4004000000000000)
  %t13 = add nsw i32 %t11, %t12
  ret i32 %t13
}

define internal zeroext i1 @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %v32 = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  %v36 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v32, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v30, align 8
  store i32 %a0, ptr %v36, align 4
  %t0 = load ptr, ptr %v32, align 8
  %t1 = load i32, ptr %v36, align 4
  %t2 = load ptr, ptr %v30, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t1, %t4
  %t6 = call zeroext i1 @"lambda.0"(ptr %t0, i32 %t5)
  ret i1 %t6
}

define linkonce_odr dso_local zeroext i1 @"??$GetWith@HV<lambda_1>@?0??run@@YAHXZ@@Helpers@@YA?A_TPEBHHV<lambda_1>@?0??run@@YAHXZ@@Z"(ptr %a0, i32 %a1, i8 %a2) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %v30 = alloca ptr, align 8
  %v31 = alloca i32, align 4
  %v32 = alloca [1 x i8], align 1
  %v35 = alloca [16 x i8], align 8
  store ptr %a0, ptr %v30, align 8
  store i32 %a1, ptr %v31, align 4
  store i8 %a2, ptr %v32, align 1
  %t0 = load ptr, ptr %v30, align 8
  %t1 = icmp ne ptr %t0, null
  %t2 = xor i1 %t1, true
  br i1 %t2, label %L1, label %L2
L1:
  ret i1 false
L2:
  store ptr %v32, ptr %m0, align 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  %t4 = load ptr, ptr %v30, align 8
  store ptr %t4, ptr %t3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v35, ptr align 8 %m0, i64 16, i1 false)
  %t5 = load i32, ptr %v31, align 4
  %t6 = call zeroext i1 @"lambda.2"(ptr %v35, i32 %t5)
  ret i1 %t6
}

$"??$GetWith@HV<lambda_1>@?0??run@@YAHXZ@@Helpers@@YA?A_TPEBHHV<lambda_1>@?0??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Scaled@J@Helpers@@YA?A_PJH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v38 = alloca i32, align 4
  %v39 = alloca i32, align 4
  store i32 %a0, ptr %v38, align 4
  store i32 %a1, ptr %v39, align 4
  %t0 = load i32, ptr %v38, align 4
  %t1 = load i32, ptr %v39, align 4
  %t2 = mul nsw i32 %t0, %t1
  ret i32 %t2
}

$"??$Scaled@J@Helpers@@YA?A_PJH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Plain@N@Helpers@@YAHN@Z"(double %a0) comdat {
L0:
  %v43 = alloca double, align 8
  store double %a0, ptr %v43, align 8
  %t0 = load double, ptr %v43, align 8
  %t1 = fptosi double %t0 to i32
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

$"??$Plain@N@Helpers@@YAHN@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

