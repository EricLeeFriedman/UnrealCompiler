target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?sum@@YAHAEAY03$$CBE@Z"(ptr %a0) {
L0:
  %v31 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = load ptr, ptr %v31, align 8
  %t1 = sext i32 0 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i8, ptr %t2, align 1
  %t4 = load ptr, ptr %v31, align 8
  %t5 = sext i32 1 to i64
  %t6 = getelementptr inbounds i8, ptr %t4, i64 %t5
  %t7 = load i8, ptr %t6, align 1
  %t8 = zext i8 %t3 to i32
  %t9 = zext i8 %t7 to i32
  %t10 = add nsw i32 %t8, %t9
  %t11 = load ptr, ptr %v31, align 8
  %t12 = sext i32 2 to i64
  %t13 = getelementptr inbounds i8, ptr %t11, i64 %t12
  %t14 = load i8, ptr %t13, align 1
  %t15 = zext i8 %t14 to i32
  %t16 = add nsw i32 %t10, %t15
  %t17 = load ptr, ptr %v31, align 8
  %t18 = sext i32 3 to i64
  %t19 = getelementptr inbounds i8, ptr %t17, i64 %t18
  %t20 = load i8, ptr %t19, align 1
  %t21 = zext i8 %t20 to i32
  %t22 = add nsw i32 %t16, %t21
  ret i32 %t22
}

define dso_local i32 @"?first@@YAHPEAY02$$CBH@Z"(ptr %a0) {
L0:
  %v33 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 12
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = sext i32 2 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %t3, i64 %t5
  %t7 = load i32, ptr %t6, align 4
  ret i32 %t7
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v41 = alloca [4 x i8], align 1
  %v42 = alloca [4 x i8], align 1
  %v43 = alloca [2 x [3 x i32]], align 4
  %v44 = alloca [4 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 1 %v41, i8 0, i64 4, i1 false)
  %t0 = trunc i32 1 to i8
  store i8 %t0, ptr %v41, align 1
  %t1 = getelementptr inbounds i8, ptr %v41, i64 1
  %t2 = trunc i32 2 to i8
  store i8 %t2, ptr %t1, align 1
  %t3 = getelementptr inbounds i8, ptr %v41, i64 2
  %t4 = trunc i32 3 to i8
  store i8 %t4, ptr %t3, align 1
  %t5 = getelementptr inbounds i8, ptr %v41, i64 3
  %t6 = trunc i32 4 to i8
  store i8 %t6, ptr %t5, align 1
  call void @llvm.memset.p0.i64(ptr align 1 %v42, i8 0, i64 4, i1 false)
  %t7 = trunc i32 5 to i8
  store i8 %t7, ptr %v42, align 1
  %t8 = getelementptr inbounds i8, ptr %v42, i64 1
  %t9 = trunc i32 6 to i8
  store i8 %t9, ptr %t8, align 1
  %t10 = getelementptr inbounds i8, ptr %v42, i64 2
  %t11 = trunc i32 7 to i8
  store i8 %t11, ptr %t10, align 1
  %t12 = getelementptr inbounds i8, ptr %v42, i64 3
  %t13 = trunc i32 8 to i8
  store i8 %t13, ptr %t12, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v43, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v43, i8 0, i64 12, i1 false)
  store i32 1, ptr %v43, align 4
  %t14 = getelementptr inbounds i8, ptr %v43, i64 4
  store i32 2, ptr %t14, align 4
  %t15 = getelementptr inbounds i8, ptr %v43, i64 8
  store i32 3, ptr %t15, align 4
  %t16 = getelementptr inbounds i8, ptr %v43, i64 12
  call void @llvm.memset.p0.i64(ptr align 4 %t16, i8 0, i64 12, i1 false)
  store i32 4, ptr %t16, align 4
  %t17 = getelementptr inbounds i8, ptr %t16, i64 4
  store i32 5, ptr %t17, align 4
  %t18 = getelementptr inbounds i8, ptr %t16, i64 8
  store i32 6, ptr %t18, align 4
  call void @llvm.memset.p0.i64(ptr align 1 %v44, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %v44, i8 0, i64 4, i1 false)
  %t19 = trunc i32 9 to i8
  store i8 %t19, ptr %v44, align 1
  %t20 = getelementptr inbounds i8, ptr %v44, i64 1
  %t21 = trunc i32 9 to i8
  store i8 %t21, ptr %t20, align 1
  %t22 = getelementptr inbounds i8, ptr %v44, i64 2
  %t23 = trunc i32 9 to i8
  store i8 %t23, ptr %t22, align 1
  %t24 = getelementptr inbounds i8, ptr %v44, i64 3
  %t25 = trunc i32 9 to i8
  store i8 %t25, ptr %t24, align 1
  %t26 = call i32 @"?sum@@YAHAEAY03$$CBE@Z"(ptr %v41)
  %t27 = call i32 @"?sum@@YAHAEAY03$$CBE@Z"(ptr %v42)
  %t28 = mul nsw i32 %t27, 100
  %t29 = add nsw i32 %t26, %t28
  %t30 = call i32 @"?first@@YAHPEAY02$$CBH@Z"(ptr %v43)
  %t31 = mul nsw i32 %t30, 10000
  %t32 = add nsw i32 %t29, %t31
  %t33 = call i32 @"?get@S@@QEBAHAEAY03$$CBE@Z"(ptr %v44, ptr %v42)
  %t34 = mul nsw i32 %t33, 100000
  %t35 = add nsw i32 %t32, %t34
  %t36 = mul nsw i32 2, 10000000
  %t37 = add nsw i32 %t35, %t36
  %t38 = mul nsw i32 1, 100000000
  %t39 = add nsw i32 %t37, %t38
  ret i32 %t39
}

define linkonce_odr dso_local i32 @"?get@S@@QEBAHAEAY03$$CBE@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = sext i32 0 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i8, ptr %t2, align 1
  %t4 = load ptr, ptr %v38, align 8
  %t5 = sext i32 1 to i64
  %t6 = getelementptr inbounds i8, ptr %t4, i64 %t5
  %t7 = load i8, ptr %t6, align 1
  %t8 = zext i8 %t3 to i32
  %t9 = zext i8 %t7 to i32
  %t10 = add nsw i32 %t8, %t9
  ret i32 %t10
}

$"?get@S@@QEBAHAEAY03$$CBE@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

