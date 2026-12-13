target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?lists@@YAHXZ"() {
L0:
  %v20 = alloca [3 x [16 x i8]], align 8
  %v21 = alloca [3 x [8 x i8]], align 4
  %v22 = alloca [4 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 8 %v20, i8 0, i64 48, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v20, i8 0, i64 16, i1 false)
  store ptr null, ptr %v20, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v21, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v21, i8 0, i64 8, i1 false)
  store i32 1, ptr %v21, align 4
  %t0 = getelementptr inbounds i8, ptr %v21, i64 4
  %t1 = trunc i32 2 to i16
  store i16 %t1, ptr %t0, align 2
  %t2 = getelementptr inbounds i8, ptr %v21, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t2, i8 0, i64 8, i1 false)
  store i32 3, ptr %t2, align 4
  call void @llvm.memset.p0.i64(ptr align 1 %v22, i8 0, i64 4, i1 false)
  %t3 = icmp ne i32 0, 0
  %t4 = zext i1 %t3 to i8
  store i8 %t4, ptr %v22, align 1
  %t5 = sext i32 2 to i64
  %t6 = mul i64 %t5, 16
  %t7 = getelementptr inbounds i8, ptr %v20, i64 %t6
  %t8 = getelementptr inbounds i8, ptr %t7, i64 8
  %t9 = load i64, ptr %t8, align 8
  %t10 = trunc i64 %t9 to i32
  %t11 = sext i32 0 to i64
  %t12 = mul i64 %t11, 16
  %t13 = getelementptr inbounds i8, ptr %v20, i64 %t12
  %t14 = load ptr, ptr %t13, align 8
  %t15 = icmp eq ptr %t14, null
  %t16 = zext i1 %t15 to i32
  %t17 = add nsw i32 %t10, %t16
  %t18 = sext i32 3 to i64
  %t19 = getelementptr inbounds i8, ptr %v22, i64 %t18
  %t20 = load i8, ptr %t19, align 1
  %t21 = trunc i8 %t20 to i1
  %t22 = zext i1 %t21 to i32
  %t23 = add nsw i32 %t17, %t22
  %t24 = sext i32 0 to i64
  %t25 = mul i64 %t24, 8
  %t26 = getelementptr inbounds i8, ptr %v21, i64 %t25
  %t27 = load i32, ptr %t26, align 4
  %t28 = mul nsw i32 %t27, 10
  %t29 = add nsw i32 %t23, %t28
  %t30 = sext i32 0 to i64
  %t31 = mul i64 %t30, 8
  %t32 = getelementptr inbounds i8, ptr %v21, i64 %t31
  %t33 = getelementptr inbounds i8, ptr %t32, i64 4
  %t34 = load i16, ptr %t33, align 2
  %t35 = sext i16 %t34 to i32
  %t36 = mul nsw i32 %t35, 100
  %t37 = add nsw i32 %t29, %t36
  %t38 = sext i32 1 to i64
  %t39 = mul i64 %t38, 8
  %t40 = getelementptr inbounds i8, ptr %v21, i64 %t39
  %t41 = load i32, ptr %t40, align 4
  %t42 = mul nsw i32 %t41, 1000
  %t43 = add nsw i32 %t37, %t42
  %t44 = sext i32 2 to i64
  %t45 = mul i64 %t44, 8
  %t46 = getelementptr inbounds i8, ptr %v21, i64 %t45
  %t47 = getelementptr inbounds i8, ptr %t46, i64 4
  %t48 = load i16, ptr %t47, align 2
  %t49 = sext i16 %t48 to i32
  %t50 = add nsw i32 %t43, %t49
  ret i32 %t50
}

define dso_local i32 @"?counters@@YAJPEAJPEAI@Z"(ptr %a0, ptr %a1) {
L0:
  %v23 = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  %v26 = alloca i32, align 4
  %v27 = alloca i32, align 4
  %v28 = alloca i32, align 4
  %v29 = alloca i32, align 4
  store ptr %a0, ptr %v23, align 8
  store ptr %a1, ptr %v24, align 8
  %t0 = load ptr, ptr %v23, align 8
  %t1 = atomicrmw sub ptr %t0, i32 1 seq_cst, align 4
  store i32 %t1, ptr %v26, align 4
  %t2 = load ptr, ptr %v23, align 8
  %t3 = atomicrmw add ptr %t2, i32 3 seq_cst, align 4
  store i32 %t3, ptr %v27, align 4
  %t4 = load ptr, ptr %v24, align 8
  %t5 = atomicrmw or ptr %t4, i32 8 seq_cst, align 4
  store i32 %t5, ptr %v28, align 4
  %t6 = load ptr, ptr %v24, align 8
  %t7 = atomicrmw and ptr %t6, i32 12 seq_cst, align 4
  store i32 %t7, ptr %v29, align 4
  %t8 = load i32, ptr %v26, align 4
  %t9 = load i32, ptr %v27, align 4
  %t10 = mul nsw i32 %t9, 10
  %t11 = add nsw i32 %t8, %t10
  %t12 = load i32, ptr %v28, align 4
  %t13 = mul i32 %t12, 100
  %t14 = add i32 %t11, %t13
  %t15 = load i32, ptr %v29, align 4
  %t16 = mul i32 %t15, 1000
  %t17 = add i32 %t14, %t16
  ret i32 %t17
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v31 = alloca i32, align 4
  %v32 = alloca i32, align 4
  store i32 5, ptr %v31, align 4
  store i32 5, ptr %v32, align 4
  %t0 = call i32 @"?lists@@YAHXZ"()
  %t1 = call i32 @"?counters@@YAJPEAJPEAI@Z"(ptr %v31, ptr %v32)
  %t2 = add nsw i32 %t0, %t1
  %t3 = load i32, ptr %v31, align 4
  %t4 = mul nsw i32 %t3, 100000
  %t5 = add nsw i32 %t2, %t4
  %t6 = load i32, ptr %v32, align 4
  %t7 = mul nsw i32 %t6, 1000000
  %t8 = add nsw i32 %t5, %t7
  ret i32 %t8
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

