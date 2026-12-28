target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v16 = alloca i32, align 4
  %v17 = alloca i32, align 4
  %v18 = alloca [24 x i8], align 4
  %v19 = alloca [3 x i32], align 4
  %v20 = alloca [3 x i32], align 4
  %v21 = alloca [3 x i32], align 4
  %v22 = alloca i32, align 4
  %v23 = alloca i32, align 4
  %v24 = alloca i32, align 4
  store i32 0, ptr %v16, align 4
  store i32 12, ptr %v17, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v18, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v18, i8 0, i64 12, i1 false)
  store i32 1, ptr %v18, align 4
  %t0 = getelementptr inbounds i8, ptr %v18, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v18, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v18, i64 12
  call void @llvm.memset.p0.i64(ptr align 4 %t2, i8 0, i64 12, i1 false)
  store i32 4, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  store i32 5, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %t2, i64 8
  store i32 6, ptr %t4, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v19, i8 0, i64 12, i1 false)
  store i32 7, ptr %v19, align 4
  %t5 = getelementptr inbounds i8, ptr %v19, i64 4
  store i32 8, ptr %t5, align 4
  %t6 = getelementptr inbounds i8, ptr %v19, i64 8
  store i32 9, ptr %t6, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v20, i8 0, i64 12, i1 false)
  store i32 10, ptr %v20, align 4
  %t7 = getelementptr inbounds i8, ptr %v20, i64 4
  store i32 11, ptr %t7, align 4
  %t8 = getelementptr inbounds i8, ptr %v20, i64 8
  store i32 12, ptr %t8, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v21, i8 0, i64 12, i1 false)
  store i32 13, ptr %v21, align 4
  %t9 = getelementptr inbounds i8, ptr %v21, i64 4
  store i32 14, ptr %t9, align 4
  %t10 = getelementptr inbounds i8, ptr %v21, i64 8
  store i32 15, ptr %t10, align 4
  store i32 0, ptr %v22, align 4
  store i32 0, ptr %v23, align 4
  br label %L1
L1:
  %t11 = load i32, ptr %v23, align 4
  %t12 = icmp slt i32 %t11, 2
  br i1 %t12, label %L2, label %L4
L2:
  %t13 = load i32, ptr %v23, align 4
  %t14 = icmp ne i32 %t13, 0
  br i1 %t14, label %L5, label %L6
L5:
  %t15 = load i32, ptr %v16, align 4
  br label %L7
L6:
  %t16 = load i32, ptr %v17, align 4
  br label %L7
L7:
  %t17 = phi i32 [ %t15, %L5 ], [ %t16, %L6 ]
  store i32 %t17, ptr %v24, align 4
  %t18 = load i32, ptr %v22, align 4
  %t19 = mul nsw i32 %t18, 100
  %t20 = load i32, ptr %v24, align 4
  %t21 = sext i32 %t20 to i64
  %t22 = getelementptr inbounds i8, ptr %v18, i64 %t21
  %t23 = sext i32 1 to i64
  %t24 = mul i64 %t23, 4
  %t25 = getelementptr inbounds i8, ptr %t22, i64 %t24
  %t26 = load i32, ptr %t25, align 4
  %t27 = add nsw i32 %t19, %t26
  %t28 = load i32, ptr %v23, align 4
  %t29 = icmp ne i32 %t28, 0
  br i1 %t29, label %L8, label %L9
L8:
  br label %L10
L9:
  br label %L10
L10:
  %t30 = phi ptr [ %v19, %L8 ], [ %v20, %L9 ]
  %t31 = sext i32 2 to i64
  %t32 = mul i64 %t31, 4
  %t33 = getelementptr inbounds i8, ptr %t30, i64 %t32
  %t34 = load atomic volatile i32, ptr %t33 acquire, align 4
  %t35 = add nsw i32 %t27, %t34
  %t36 = load i32, ptr %v23, align 4
  %t37 = icmp ne i32 %t36, 0
  br i1 %t37, label %L11, label %L12
L11:
  br label %L13
L12:
  br label %L13
L13:
  %t38 = phi ptr [ %v20, %L11 ], [ %v21, %L12 ]
  %t39 = sext i32 0 to i64
  %t40 = mul i64 %t39, 4
  %t41 = getelementptr inbounds i8, ptr %t38, i64 %t40
  %t42 = load atomic volatile i32, ptr %t41 acquire, align 4
  %t43 = add nsw i32 %t35, %t42
  store i32 %t43, ptr %v22, align 4
  br label %L3
L3:
  %t44 = load i32, ptr %v23, align 4
  %t45 = add nsw i32 %t44, 1
  store i32 %t45, ptr %v23, align 4
  br label %L1
L4:
  %t46 = load i32, ptr %v22, align 4
  ret i32 %t46
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

