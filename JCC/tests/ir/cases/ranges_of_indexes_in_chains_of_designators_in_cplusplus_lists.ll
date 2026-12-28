target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v18 = alloca [100 x i8], align 4
  %v19 = alloca i32, align 4
  %v20 = alloca i32, align 4
  %v21 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v18, i8 0, i64 100, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v18, i8 0, i64 100, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v18, i8 0, i64 100, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v18, i8 0, i64 20, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v18, i64 20
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 20, i1 false)
  %t1 = getelementptr inbounds i8, ptr %v18, i64 40
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 20, i1 false)
  %t2 = getelementptr inbounds i8, ptr %v18, i64 60
  call void @llvm.memset.p0.i64(ptr align 4 %t2, i8 0, i64 20, i1 false)
  store i32 0, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  store i32 9, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %t2, i64 8
  store i32 9, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %t2, i64 12
  store i32 9, ptr %t5, align 4
  %t6 = getelementptr inbounds i8, ptr %t2, i64 16
  store i32 9, ptr %t6, align 4
  store i32 0, ptr %v19, align 4
  store i32 0, ptr %v20, align 4
  br label %L1
L1:
  %t7 = load i32, ptr %v20, align 4
  %t8 = icmp slt i32 %t7, 5
  br i1 %t8, label %L2, label %L4
L2:
  store i32 0, ptr %v21, align 4
  br label %L5
L5:
  %t9 = load i32, ptr %v21, align 4
  %t10 = icmp slt i32 %t9, 5
  br i1 %t10, label %L6, label %L8
L6:
  %t11 = load i32, ptr %v20, align 4
  %t12 = sext i32 %t11 to i64
  %t13 = mul i64 %t12, 20
  %t14 = getelementptr inbounds i8, ptr %v18, i64 %t13
  %t15 = load i32, ptr %v21, align 4
  %t16 = sext i32 %t15 to i64
  %t17 = mul i64 %t16, 4
  %t18 = getelementptr inbounds i8, ptr %t14, i64 %t17
  %t19 = load i32, ptr %t18, align 4
  %t20 = load i32, ptr %v20, align 4
  %t21 = add nsw i32 %t20, 1
  %t22 = mul nsw i32 %t19, %t21
  %t23 = load i32, ptr %v19, align 4
  %t24 = add nsw i32 %t23, %t22
  store i32 %t24, ptr %v19, align 4
  br label %L7
L7:
  %t25 = load i32, ptr %v21, align 4
  %t26 = add nsw i32 %t25, 1
  store i32 %t26, ptr %v21, align 4
  br label %L5
L8:
  br label %L3
L3:
  %t27 = load i32, ptr %v20, align 4
  %t28 = add nsw i32 %t27, 1
  store i32 %t28, ptr %v20, align 4
  br label %L1
L4:
  %t29 = load i32, ptr %v19, align 4
  ret i32 %t29
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

