target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal zeroext i1 @"lambda.3"(ptr %closure, ptr %a0, ptr %a1) {
L0:
  %v24 = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  store ptr %a1, ptr %v25, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = load ptr, ptr %v25, align 8
  %t2 = call zeroext i1 @"?Eq@?$TT@M@@SA_NAEBU1@0@Z"(ptr %t0, ptr %t1)
  ret i1 %t2
}

define internal zeroext i1 @"lambda.4"(ptr %closure, ptr %a0, ptr %a1) {
L0:
  %v24 = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  store ptr %a1, ptr %v25, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = load ptr, ptr %v25, align 8
  %t2 = call zeroext i1 @"?Eq@?$TT@H@@SA_NAEBU1@0@Z"(ptr %t0, ptr %t1)
  ret i1 %t2
}

define internal float @"lambda.5"(ptr %closure, ptr %a0) {
L0:
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %v28, align 8
  %t1 = call float @"?Twice@?$TT@M@@SAMAEBU1@@Z"(ptr %t0)
  ret float %t1
}

define internal i32 @"lambda.6"(ptr %closure, ptr %a0) {
L0:
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %v28, align 8
  %t1 = call i32 @"?Twice@?$TT@H@@SAHAEBU1@@Z"(ptr %t0)
  ret i32 %t1
}

define internal i32 @"lambda.7"(ptr %closure, ptr %a0) {
L0:
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %v30, align 8
  %t1 = call i32 @"?Twice@?$TT@H@@SAHAEBU1@@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v22 = alloca [1 x i8], align 1
  %v26 = alloca [1 x i8], align 1
  %v29 = alloca [1 x i8], align 1
  %v31 = alloca [4 x i8], align 4
  %v32 = alloca [4 x i8], align 4
  %v33 = alloca [4 x i8], align 4
  %v34 = alloca [4 x i8], align 4
  %v35 = alloca i32, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v22, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v26, ptr align 1 %m1, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v29, ptr align 1 %m2, i64 1, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v31, i8 0, i64 4, i1 false)
  store float 0x3FF8000000000000, ptr %v31, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v32, i8 0, i64 4, i1 false)
  store float 0x3FF8000000000000, ptr %v32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v33, i8 0, i64 4, i1 false)
  store i32 1, ptr %v33, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v34, i8 0, i64 4, i1 false)
  store i32 2, ptr %v34, align 4
  %t0 = call zeroext i1 @"lambda.3"(ptr %v22, ptr %v31, ptr %v32)
  br i1 %t0, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t2 = call zeroext i1 @"lambda.4"(ptr %v22, ptr %v33, ptr %v34)
  br i1 %t2, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t3 = phi i32 [ 10, %L4 ], [ 0, %L5 ]
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr %v35, align 4
  %t5 = call float @"lambda.5"(ptr %v26, ptr %v31)
  %t6 = fptosi float %t5 to i32
  %t7 = mul nsw i32 %t6, 100
  %t8 = call i32 @"lambda.6"(ptr %v26, ptr %v34)
  %t9 = mul nsw i32 %t8, 1000
  %t10 = add nsw i32 %t7, %t9
  %t11 = load i32, ptr %v35, align 4
  %t12 = add nsw i32 %t11, %t10
  store i32 %t12, ptr %v35, align 4
  %t13 = call i32 @"lambda.7"(ptr %v29, ptr %v33)
  %t14 = mul nsw i32 %t13, 10000
  %t15 = load i32, ptr %v35, align 4
  %t16 = add nsw i32 %t15, %t14
  store i32 %t16, ptr %v35, align 4
  %t17 = load i32, ptr %v35, align 4
  ret i32 %t17
}

define linkonce_odr dso_local zeroext i1 @"?Eq@?$TT@M@@SA_NAEBU1@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v16 = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %a0, ptr %v16, align 8
  store ptr %a1, ptr %v17, align 8
  %t0 = load ptr, ptr %v16, align 8
  %t1 = load float, ptr %t0, align 4
  %t2 = load ptr, ptr %v17, align 8
  %t3 = load float, ptr %t2, align 4
  %t4 = fcmp oeq float %t1, %t3
  ret i1 %t4
}

$"?Eq@?$TT@M@@SA_NAEBU1@0@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"?Eq@?$TT@H@@SA_NAEBU1@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v16 = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %a0, ptr %v16, align 8
  store ptr %a1, ptr %v17, align 8
  %t0 = load ptr, ptr %v16, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v17, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp eq i32 %t1, %t3
  ret i1 %t4
}

$"?Eq@?$TT@H@@SA_NAEBU1@0@Z" = comdat any

define linkonce_odr dso_local float @"?Twice@?$TT@M@@SAMAEBU1@@Z"(ptr %a0) comdat {
L0:
  %v19 = alloca ptr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %v19, align 8
  %t1 = load float, ptr %t0, align 4
  %t2 = sitofp i32 2 to float
  %t3 = fmul float %t1, %t2
  ret float %t3
}

$"?Twice@?$TT@M@@SAMAEBU1@@Z" = comdat any

define linkonce_odr dso_local i32 @"?Twice@?$TT@H@@SAHAEBU1@@Z"(ptr %a0) comdat {
L0:
  %v19 = alloca ptr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %v19, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

$"?Twice@?$TT@H@@SAHAEBU1@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

