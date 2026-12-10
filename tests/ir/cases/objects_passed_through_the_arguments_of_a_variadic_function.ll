target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?read_slots@@YAHPEAD@Z"(ptr %a0) {
L0:
  %v24 = alloca ptr, align 8
  %v26 = alloca [8 x i8], align 4
  %v27 = alloca ptr, align 8
  %v28 = alloca [1 x i8], align 1
  %v29 = alloca i32, align 4
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %v24, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v26, ptr align 4 %t0, i64 8, i1 false)
  %t1 = load ptr, ptr %v24, align 8
  %t2 = sext i32 8 to i64
  %t3 = getelementptr inbounds i8, ptr %t1, i64 %t2
  store ptr %t3, ptr %v24, align 8
  %t4 = load ptr, ptr %v24, align 8
  %t5 = load ptr, ptr %t4, align 8
  store ptr %t5, ptr %v27, align 8
  %t6 = load ptr, ptr %v24, align 8
  %t7 = sext i32 8 to i64
  %t8 = getelementptr inbounds i8, ptr %t6, i64 %t7
  store ptr %t8, ptr %v24, align 8
  %t9 = load ptr, ptr %v24, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v28, ptr align 1 %t9, i64 1, i1 false)
  %t10 = load ptr, ptr %v24, align 8
  %t11 = sext i32 8 to i64
  %t12 = getelementptr inbounds i8, ptr %t10, i64 %t11
  store ptr %t12, ptr %v24, align 8
  %t13 = load ptr, ptr %v24, align 8
  %t14 = load i32, ptr %t13, align 4
  store i32 %t14, ptr %v29, align 4
  %t15 = load i32, ptr %v26, align 4
  %t16 = mul nsw i32 %t15, 100000
  %t17 = getelementptr inbounds i8, ptr %v26, i64 4
  %t18 = load i32, ptr %t17, align 4
  %t19 = mul nsw i32 %t18, 10000
  %t20 = add nsw i32 %t16, %t19
  %t21 = load ptr, ptr %v27, align 8
  %t22 = load i32, ptr %t21, align 4
  %t23 = mul nsw i32 %t22, 1000
  %t24 = add nsw i32 %t20, %t23
  %t25 = load ptr, ptr %v27, align 8
  %t26 = getelementptr inbounds i8, ptr %t25, i64 4
  %t27 = load i32, ptr %t26, align 4
  %t28 = mul nsw i32 %t27, 100
  %t29 = add nsw i32 %t24, %t28
  %t30 = load ptr, ptr %v27, align 8
  %t31 = getelementptr inbounds i8, ptr %t30, i64 8
  %t32 = load i32, ptr %t31, align 4
  %t33 = mul nsw i32 %t32, 10
  %t34 = add nsw i32 %t29, %t33
  %t35 = load i8, ptr %v28, align 1
  %t36 = sext i8 %t35 to i32
  %t37 = add nsw i32 %t34, %t36
  %t38 = load i32, ptr %v29, align 4
  %t39 = mul nsw i32 %t38, 1000000
  %t40 = add nsw i32 %t37, %t39
  ret i32 %t40
}

define dso_local i32 @"?take@@YAHHZZ"(i32 %a0, ...) {
L0:
  %v30 = alloca i32, align 4
  %v32 = alloca ptr, align 8
  %v33 = alloca i32, align 4
  store i32 %a0, ptr %v30, align 4
  call void @llvm.va_start.p0(ptr %v32)
  %t0 = load ptr, ptr %v32, align 8
  %t1 = call i32 @"?read_slots@@YAHPEAD@Z"(ptr %t0)
  store i32 %t1, ptr %v33, align 4
  call void @llvm.va_end.p0(ptr %v32)
  %t2 = load i32, ptr %v33, align 4
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [12 x i8], align 4
  %m2 = alloca [1 x i8], align 1
  %v35 = alloca [8 x i8], align 4
  %v36 = alloca [12 x i8], align 4
  %v37 = alloca [1 x i8], align 1
  %v38 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v35, i8 0, i64 8, i1 false)
  store i32 1, ptr %v35, align 4
  %t0 = getelementptr inbounds i8, ptr %v35, i64 4
  store i32 2, ptr %t0, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v36, i8 0, i64 12, i1 false)
  store i32 3, ptr %v36, align 4
  %t1 = getelementptr inbounds i8, ptr %v36, i64 4
  store i32 4, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v36, i64 8
  store i32 5, ptr %t2, align 4
  call void @llvm.memset.p0.i64(ptr align 1 %v37, i8 0, i64 1, i1 false)
  %t3 = trunc i32 6 to i8
  store i8 %t3, ptr %v37, align 1
  store ptr %v35, ptr %v38, align 8
  %t4 = load ptr, ptr %v38, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %t4, i64 8, i1 false)
  %t5 = load i64, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v36, i64 12, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m2, ptr align 1 %v37, i64 1, i1 false)
  %t6 = load i8, ptr %m2, align 1
  %t7 = call i32 (i32, ...) @"?take@@YAHHZZ"(i32 4, i64 %t5, ptr %m1, i8 %t6, i32 7)
  ret i32 %t7
}

declare void @llvm.va_start.p0(ptr)

declare void @llvm.va_end.p0(ptr)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

