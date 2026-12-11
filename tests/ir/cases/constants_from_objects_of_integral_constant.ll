target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v42 = alloca [3 x i32], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v42, i8 0, i64 12, i1 false)
  store i32 1, ptr %v42, align 4
  %t0 = getelementptr inbounds i8, ptr %v42, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v42, i64 8
  store i32 3, ptr %t1, align 4
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 1, i1 false)
  %t2 = load i8, ptr %m0, align 1
  %t3 = call i32 @"??$by_parameter@$02@@YAHU?$integral_constant@_K$01@@@Z"(i8 %t2)
  call void @llvm.memset.p0.i64(ptr align 1 %m1, i8 0, i64 1, i1 false)
  %t4 = load i8, ptr %m1, align 1
  %t5 = call i32 @"??$by_parameter@$00@@YAHU?$integral_constant@_K$01@@@Z"(i8 %t4)
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$by_lambda@$0A@@@YAHXZ"()
  %t8 = add nsw i32 %t6, %t7
  %t9 = call i32 @"??$by_lambda@$04@@YAHXZ"()
  %t10 = add nsw i32 %t8, %t9
  %t11 = call i32 @"??$by_local@$01@@YAHAEAY02$$CBH@Z"(ptr %v42)
  %t12 = add nsw i32 %t10, %t11
  %t13 = call i32 @"??$by_local@$0A@@@YAHAEAY02$$CBH@Z"(ptr %v42)
  %t14 = add nsw i32 %t12, %t13
  ret i32 %t14
}

define linkonce_odr dso_local i32 @"??$by_parameter@$02@@YAHU?$integral_constant@_K$01@@@Z"(i8 %a0) comdat {
L0:
  %v20 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v20, align 1
  ret i32 1
L1:
  ret i32 2
}

$"??$by_parameter@$02@@YAHU?$integral_constant@_K$01@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$by_parameter@$00@@YAHU?$integral_constant@_K$01@@@Z"(i8 %a0) comdat {
L0:
  %v20 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v20, align 1
  ret i32 2
}

$"??$by_parameter@$00@@YAHU?$integral_constant@_K$01@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$by_lambda@$0A@@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call zeroext i1 @"??$call@$0A@V<lambda_1>@?0???$by_lambda@$0A@@@YAHXZ@@@YA_NV<lambda_1>@?0???$by_lambda@$0A@@@YAHXZ@@Z"(i8 %t0)
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ 4, %L1 ], [ 8, %L2 ]
  ret i32 %t2
}

$"??$by_lambda@$0A@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$by_lambda@$04@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call zeroext i1 @"??$call@$04V<lambda_1>@?0???$by_lambda@$04@@YAHXZ@@@YA_NV<lambda_1>@?0???$by_lambda@$04@@YAHXZ@@Z"(i8 %t0)
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ 4, %L1 ], [ 8, %L2 ]
  ret i32 %t2
}

$"??$by_lambda@$04@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$by_local@$01@@YAHAEAY02$$CBH@Z"(ptr %a0) comdat {
L0:
  %v37 = alloca ptr, align 8
  %v40 = alloca [1 x i8], align 1
  store ptr %a0, ptr %v37, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %v40, i8 0, i64 1, i1 false)
  %t0 = load ptr, ptr %v37, align 8
  %t1 = call i32 @"??$at@$01@@YAHAEAY02$$CBH@Z"(ptr %t0)
  %t2 = mul nsw i32 %t1, 16
  ret i32 %t2
L1:
  ret i32 0
}

$"??$by_local@$01@@YAHAEAY02$$CBH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$by_local@$0A@@@YAHAEAY02$$CBH@Z"(ptr %a0) comdat {
L0:
  %v37 = alloca ptr, align 8
  %v40 = alloca [1 x i8], align 1
  store ptr %a0, ptr %v37, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %v40, i8 0, i64 1, i1 false)
  ret i32 0
}

$"??$by_local@$0A@@@YAHAEAY02$$CBH@Z" = comdat any

define internal zeroext i1 @"lambda.2"(ptr %closure, i8 %a0) {
L0:
  %v31 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v31, align 1
  ret i1 true
}

define linkonce_odr dso_local zeroext i1 @"??$call@$0A@V<lambda_1>@?0???$by_lambda@$0A@@@YAHXZ@@@YA_NV<lambda_1>@?0???$by_lambda@$0A@@@YAHXZ@@Z"(i8 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v25 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v25, align 1
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call zeroext i1 @"lambda.2"(ptr %v25, i8 %t0)
  ret i1 %t1
}

$"??$call@$0A@V<lambda_1>@?0???$by_lambda@$0A@@@YAHXZ@@@YA_NV<lambda_1>@?0???$by_lambda@$0A@@@YAHXZ@@Z" = comdat any

define internal zeroext i1 @"lambda.3"(ptr %closure, i8 %a0) {
L0:
  %v31 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v31, align 1
  ret i1 false
L1:
  ret i1 true
}

define linkonce_odr dso_local zeroext i1 @"??$call@$04V<lambda_1>@?0???$by_lambda@$04@@YAHXZ@@@YA_NV<lambda_1>@?0???$by_lambda@$04@@YAHXZ@@Z"(i8 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v25 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v25, align 1
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call zeroext i1 @"lambda.3"(ptr %v25, i8 %t0)
  ret i1 %t1
}

$"??$call@$04V<lambda_1>@?0???$by_lambda@$04@@YAHXZ@@@YA_NV<lambda_1>@?0???$by_lambda@$04@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$at@$01@@YAHAEAY02$$CBH@Z"(ptr %a0) comdat {
L0:
  %v33 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  %t1 = mul i64 2, 4
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i32, ptr %t2, align 4
  ret i32 %t3
}

$"??$at@$01@@YAHAEAY02$$CBH@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

