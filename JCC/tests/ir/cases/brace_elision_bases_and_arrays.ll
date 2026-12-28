target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?a@@YAHXZ"() {
L0:
  %v52 = alloca [12 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v52, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v52, i8 0, i64 12, i1 false)
  store i32 1, ptr %v52, align 4
  %t0 = getelementptr inbounds i8, ptr %v52, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v52, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = sext i32 0 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %v52, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  %t6 = sext i32 1 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %v52, i64 %t7
  %t9 = load i32, ptr %t8, align 4
  %t10 = mul nsw i32 %t9, 2
  %t11 = add nsw i32 %t5, %t10
  %t12 = sext i32 2 to i64
  %t13 = mul i64 %t12, 4
  %t14 = getelementptr inbounds i8, ptr %v52, i64 %t13
  %t15 = load i32, ptr %t14, align 4
  %t16 = mul nsw i32 %t15, 3
  %t17 = add nsw i32 %t11, %t16
  ret i32 %t17
}

define dso_local i32 @"?b@@YAHXZ"() {
L0:
  %v54 = alloca [20 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v54, i8 0, i64 20, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v54, i8 0, i64 8, i1 false)
  store i32 1, ptr %v54, align 4
  %t0 = getelementptr inbounds i8, ptr %v54, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v54, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v54, i64 12
  call void @llvm.memset.p0.i64(ptr align 4 %t2, i8 0, i64 8, i1 false)
  store i32 4, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  store i32 5, ptr %t3, align 4
  %t4 = load i32, ptr %v54, align 4
  %t5 = getelementptr inbounds i8, ptr %v54, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t4, %t7
  %t9 = getelementptr inbounds i8, ptr %v54, i64 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = mul nsw i32 %t10, 100
  %t12 = add nsw i32 %t8, %t11
  %t13 = getelementptr inbounds i8, ptr %v54, i64 12
  %t14 = sext i32 0 to i64
  %t15 = mul i64 %t14, 4
  %t16 = getelementptr inbounds i8, ptr %t13, i64 %t15
  %t17 = load i32, ptr %t16, align 4
  %t18 = mul nsw i32 %t17, 1000
  %t19 = add nsw i32 %t12, %t18
  %t20 = getelementptr inbounds i8, ptr %v54, i64 12
  %t21 = sext i32 1 to i64
  %t22 = mul i64 %t21, 4
  %t23 = getelementptr inbounds i8, ptr %t20, i64 %t22
  %t24 = load i32, ptr %t23, align 4
  %t25 = mul nsw i32 %t24, 10000
  %t26 = add nsw i32 %t19, %t25
  ret i32 %t26
}

define dso_local i32 @"?c@@YAHXZ"() {
L0:
  %v56 = alloca [12 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v56, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v56, i8 0, i64 8, i1 false)
  store i32 7, ptr %v56, align 4
  %t0 = getelementptr inbounds i8, ptr %v56, i64 4
  store i32 8, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v56, i64 8
  store i32 9, ptr %t1, align 4
  %t2 = load i32, ptr %v56, align 4
  %t3 = getelementptr inbounds i8, ptr %v56, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t2, %t5
  %t7 = getelementptr inbounds i8, ptr %v56, i64 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul nsw i32 %t8, 100
  %t10 = add nsw i32 %t6, %t9
  ret i32 %t10
}

define dso_local i32 @"?d@@YAHXZ"() {
L0:
  %v58 = alloca [16 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v58, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v58, i8 0, i64 16, i1 false)
  store i32 1, ptr %v58, align 4
  %t0 = getelementptr inbounds i8, ptr %v58, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %v58, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 1 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %v58, i64 %t6
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t4, %t8
  %t10 = sext i32 2 to i64
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr %v58, i64 %t11
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t9, %t13
  %t15 = sext i32 3 to i64
  %t16 = mul i64 %t15, 4
  %t17 = getelementptr inbounds i8, ptr %v58, i64 %t16
  %t18 = load i32, ptr %t17, align 4
  %t19 = add nsw i32 %t14, %t18
  ret i32 %t19
}

define dso_local i32 @"?f@@YAHXZ"() {
L0:
  %v60 = alloca [20 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v60, i8 0, i64 20, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v60, i8 0, i64 8, i1 false)
  store i32 1, ptr %v60, align 4
  %t0 = getelementptr inbounds i8, ptr %v60, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v60, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v60, i64 12
  call void @llvm.memset.p0.i64(ptr align 4 %t2, i8 0, i64 8, i1 false)
  store i32 4, ptr %t2, align 4
  %t3 = load i32, ptr %v60, align 4
  %t4 = getelementptr inbounds i8, ptr %v60, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t3, %t5
  %t7 = getelementptr inbounds i8, ptr %v60, i64 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t6, %t8
  %t10 = getelementptr inbounds i8, ptr %v60, i64 12
  %t11 = sext i32 0 to i64
  %t12 = mul i64 %t11, 4
  %t13 = getelementptr inbounds i8, ptr %t10, i64 %t12
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t9, %t14
  %t16 = getelementptr inbounds i8, ptr %v60, i64 12
  %t17 = sext i32 1 to i64
  %t18 = mul i64 %t17, 4
  %t19 = getelementptr inbounds i8, ptr %t16, i64 %t18
  %t20 = load i32, ptr %t19, align 4
  %t21 = add nsw i32 %t15, %t20
  ret i32 %t21
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?a@@YAHXZ"()
  %t1 = call i32 @"?b@@YAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"?c@@YAHXZ"()
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"?d@@YAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  %t7 = call i32 @"?f@@YAHXZ"()
  %t8 = add nsw i32 %t6, %t7
  %t9 = call i32 @"??$sum@HHH@@YAHHHH@Z"(i32 1, i32 2, i32 3)
  %t10 = add nsw i32 %t8, %t9
  %t11 = call i32 @"??$none@$$V@@YAHXZ"()
  %t12 = add nsw i32 %t10, %t11
  ret i32 %t12
}

define linkonce_odr dso_local i32 @"??$sum@HHH@@YAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v63 = alloca i32, align 4
  %v64 = alloca i32, align 4
  %v65 = alloca i32, align 4
  %v43 = alloca [12 x i8], align 4
  %v44 = alloca i32, align 4
  %v45 = alloca i64, align 8
  store i32 %a0, ptr %v63, align 4
  store i32 %a1, ptr %v64, align 4
  store i32 %a2, ptr %v65, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v43, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v43, i8 0, i64 12, i1 false)
  %t0 = load i32, ptr %v63, align 4
  store i32 %t0, ptr %v43, align 4
  %t1 = getelementptr inbounds i8, ptr %v43, i64 4
  %t2 = load i32, ptr %v64, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %v43, i64 8
  %t4 = load i32, ptr %v65, align 4
  store i32 %t4, ptr %t3, align 4
  store i32 0, ptr %v44, align 4
  %t5 = sext i32 0 to i64
  store i64 %t5, ptr %v45, align 8
  br label %L1
L1:
  %t6 = load i64, ptr %v45, align 8
  %t7 = icmp ult i64 %t6, 3
  br i1 %t7, label %L2, label %L4
L2:
  %t8 = load i64, ptr %v45, align 8
  %t9 = mul i64 %t8, 4
  %t10 = getelementptr inbounds i8, ptr %v43, i64 %t9
  %t11 = load i32, ptr %t10, align 4
  %t12 = load i32, ptr %v44, align 4
  %t13 = add nsw i32 %t12, %t11
  store i32 %t13, ptr %v44, align 4
  br label %L3
L3:
  %t14 = load i64, ptr %v45, align 8
  %t15 = add i64 %t14, 1
  store i64 %t15, ptr %v45, align 8
  br label %L1
L4:
  %t16 = load i32, ptr %v44, align 4
  ret i32 %t16
}

$"??$sum@HHH@@YAHHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$none@$$V@@YAHXZ"() comdat {
L0:
  %v50 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 1 %v50, i8 0, i64 1, i1 false)
  ret i32 1
}

$"??$none@$$V@@YAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

