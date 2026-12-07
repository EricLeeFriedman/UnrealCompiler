target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local float @"?Size@@YAMXZ"() {
L0:
  ret float 0x4010000000000000
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %v31 = alloca [16 x i8], align 4
  %v32 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v31, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v31, i8 0, i64 8, i1 false)
  store i32 7, ptr %v31, align 4
  %t0 = getelementptr inbounds i8, ptr %v31, i64 8
  call void @llvm.memset.p0.i64(ptr align 1 %t0, i8 0, i64 1, i1 false)
  %t1 = getelementptr inbounds i8, ptr %v31, i64 8
  store i32 2, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v31, i64 12
  store i32 9, ptr %t2, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v32, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %v32, i8 0, i64 1, i1 false)
  %t3 = call float @"?Size@@YAMXZ"()
  store float %t3, ptr %v32, align 4
  %t4 = getelementptr inbounds i8, ptr %v32, i64 4
  store i32 3, ptr %t4, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 1, i1 false)
  %t5 = call float @"?Size@@YAMXZ"()
  store float %t5, ptr %m0, align 4
  %t6 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 3, ptr %t6, align 4
  %t7 = call i32 @"??$take@UCol@@@@YAH$$QEAUCol@@@Z"(ptr %m0)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %m1, i8 0, i64 1, i1 false)
  %t8 = sitofp i32 0 to float
  store float %t8, ptr %m1, align 4
  %t9 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 5, ptr %t9, align 4
  %t10 = call i32 @"??$take@UCol@@@@YAH$$QEAUCol@@@Z"(ptr %m1)
  %t11 = mul nsw i32 %t10, 100
  %t12 = add nsw i32 %t7, %t11
  %t13 = load i32, ptr %v31, align 4
  %t14 = mul nsw i32 %t13, 10000
  %t15 = add nsw i32 %t12, %t14
  %t16 = getelementptr inbounds i8, ptr %v31, i64 4
  %t17 = load i32, ptr %t16, align 4
  %t18 = mul nsw i32 %t17, 100000
  %t19 = add nsw i32 %t15, %t18
  %t20 = getelementptr inbounds i8, ptr %v31, i64 8
  %t21 = load i32, ptr %t20, align 4
  %t22 = mul nsw i32 %t21, 1000000
  %t23 = add nsw i32 %t19, %t22
  %t24 = getelementptr inbounds i8, ptr %v32, i64 4
  %t25 = load i32, ptr %t24, align 4
  %t26 = add nsw i32 %t23, %t25
  %t27 = getelementptr inbounds i8, ptr %v31, i64 12
  %t28 = load i32, ptr %t27, align 4
  %t29 = mul nsw i32 %t28, 10000000
  %t30 = add nsw i32 %t26, %t29
  ret i32 %t30
}

define linkonce_odr dso_local i32 @"??$take@UCol@@@@YAH$$QEAUCol@@@Z"(ptr %a0) comdat {
L0:
  %v27 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load float, ptr %t0, align 4
  %t2 = fptosi float %t1 to i32
  %t3 = load ptr, ptr %v27, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t2, %t6
  ret i32 %t7
}

$"??$take@UCol@@@@YAH$$QEAUCol@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

