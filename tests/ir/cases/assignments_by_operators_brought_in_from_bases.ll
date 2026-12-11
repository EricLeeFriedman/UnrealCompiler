target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v38 = alloca [2 x [20 x i8]], align 4
  %v39 = alloca [20 x i8], align 4
  %v40 = alloca [32 x i8], align 8
  %v41 = alloca [20 x i8], align 4
  %v42 = alloca [20 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v38, i8 0, i64 40, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v39, i8 0, i64 20, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v39, i8 0, i64 20, i1 false)
  %t0 = sext i32 1 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr %v39, i64 %t1
  store i32 7, ptr %t2, align 4
  call void @"??$set@UBone@@@@YAXPEAUBone@@HPEBX@Z"(ptr %v38, i32 1, ptr %v39)
  call void @llvm.memset.p0.i64(ptr align 8 %v40, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v40, i8 0, i64 8, i1 false)
  %t3 = getelementptr inbounds i8, ptr %v40, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t3, i8 0, i64 20, i1 false)
  %t4 = sext i32 9 to i64
  store i64 %t4, ptr %v40, align 8
  %t5 = getelementptr inbounds i8, ptr %v40, i64 28
  store i32 5, ptr %t5, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v41, i8 0, i64 20, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v41, i8 0, i64 16, i1 false)
  store i32 6, ptr %v41, align 4
  %t6 = getelementptr inbounds i8, ptr %v41, i64 4
  store i32 0, ptr %t6, align 4
  %t7 = getelementptr inbounds i8, ptr %v41, i64 8
  store i32 0, ptr %t7, align 4
  %t8 = getelementptr inbounds i8, ptr %v41, i64 12
  store i32 2, ptr %t8, align 4
  %t9 = getelementptr inbounds i8, ptr %v41, i64 16
  store float 0x3FF0000000000000, ptr %t9, align 4
  %t10 = getelementptr inbounds i8, ptr %v40, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t10, ptr align 4 %v41, i64 20, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v42, i8 0, i64 20, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v42, i8 0, i64 20, i1 false)
  %t11 = sext i32 1 to i64
  %t12 = mul i64 %t11, 20
  %t13 = getelementptr inbounds i8, ptr %v38, i64 %t12
  %t14 = sext i32 1 to i64
  %t15 = mul i64 %t14, 4
  %t16 = getelementptr inbounds i8, ptr %t13, i64 %t15
  %t17 = load i32, ptr %t16, align 4
  %t18 = call i32 @"??$fill@UBone@@@@YAHAEAUBone@@_N@Z"(ptr %v42, i1 zeroext true)
  %t19 = mul nsw i32 %t18, 10
  %t20 = add nsw i32 %t17, %t19
  %t21 = load i64, ptr %v40, align 8
  %t22 = trunc i64 %t21 to i32
  %t23 = mul nsw i32 %t22, 100
  %t24 = add nsw i32 %t20, %t23
  %t25 = getelementptr inbounds i8, ptr %v40, i64 8
  %t26 = sext i32 0 to i64
  %t27 = mul i64 %t26, 4
  %t28 = getelementptr inbounds i8, ptr %t25, i64 %t27
  %t29 = load i32, ptr %t28, align 4
  %t30 = mul nsw i32 %t29, 1000
  %t31 = add nsw i32 %t24, %t30
  %t32 = getelementptr inbounds i8, ptr %v40, i64 28
  %t33 = load i32, ptr %t32, align 4
  %t34 = mul nsw i32 %t33, 10000
  %t35 = add nsw i32 %t31, %t34
  ret i32 %t35
}

define linkonce_odr dso_local void @"??$set@UBone@@@@YAXPEAUBone@@HPEBX@Z"(ptr %a0, i32 %a1, ptr %a2) comdat {
L0:
  %v26 = alloca ptr, align 8
  %v27 = alloca i32, align 4
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v26, align 8
  store i32 %a1, ptr %v27, align 4
  store ptr %a2, ptr %v28, align 8
  %t0 = load ptr, ptr %v28, align 8
  %t1 = load ptr, ptr %v26, align 8
  %t2 = load i32, ptr %v27, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = mul i64 %t3, 20
  %t5 = getelementptr inbounds i8, ptr %t1, i64 %t4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t5, ptr align 4 %t0, i64 20, i1 false)
  ret void
}

$"??$set@UBone@@@@YAXPEAUBone@@HPEBX@Z" = comdat any

define linkonce_odr dso_local i32 @"??$fill@UBone@@@@YAHAEAUBone@@_N@Z"(ptr %a0, i1 zeroext %a1) comdat {
L0:
  %m0 = alloca [20 x i8], align 4
  %v32 = alloca ptr, align 8
  %v33 = alloca i8, align 1
  %v36 = alloca [20 x i8], align 4
  store ptr %a0, ptr %v32, align 8
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v33, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v36, i8 0, i64 20, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v36, i8 0, i64 20, i1 false)
  %t1 = load i8, ptr %v33, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 20, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 16, i1 false)
  store i32 1, ptr %m0, align 4
  %t3 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %m0, i64 8
  store i32 3, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %m0, i64 12
  store i32 4, ptr %t5, align 4
  %t6 = getelementptr inbounds i8, ptr %m0, i64 16
  store float 0x3FE0000000000000, ptr %t6, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v36, ptr align 4 %m0, i64 20, i1 false)
  br label %L2
L2:
  %t7 = load ptr, ptr %v32, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t7, ptr align 4 %v36, i64 20, i1 false)
  %t8 = load ptr, ptr %v32, align 8
  %t9 = sext i32 3 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %t8, i64 %t10
  %t12 = load i32, ptr %t11, align 4
  ret i32 %t12
}

$"??$fill@UBone@@@@YAHAEAUBone@@_N@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

