target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v19 = alloca [4 x [4 x i8]], align 4
  %v20 = alloca [3 x [8 x i8]], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v19, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v19, i8 0, i64 4, i1 false)
  store i32 4, ptr %v19, align 4
  %t0 = getelementptr inbounds i8, ptr %v19, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 4, i1 false)
  store i32 8, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v19, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 4, i1 false)
  store i32 12, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v19, i64 12
  call void @llvm.memset.p0.i64(ptr align 4 %t2, i8 0, i64 4, i1 false)
  store i32 18, ptr %t2, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v20, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v20, i8 0, i64 8, i1 false)
  store i32 1, ptr %v20, align 4
  %t3 = getelementptr inbounds i8, ptr %v20, i64 4
  store i32 2, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %v20, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t4, i8 0, i64 8, i1 false)
  store i32 3, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  store i32 4, ptr %t5, align 4
  %t6 = getelementptr inbounds i8, ptr %v20, i64 16
  call void @llvm.memset.p0.i64(ptr align 4 %t6, i8 0, i64 8, i1 false)
  store i32 5, ptr %t6, align 4
  %t7 = sext i32 4 to i64
  %t8 = mul i64 %t7, 4
  %t9 = icmp ne i64 16, %t8
  br i1 %t9, label %L2, label %L1
L1:
  %t10 = sext i32 3 to i64
  %t11 = mul i64 %t10, 8
  %t12 = icmp ne i64 24, %t11
  br label %L2
L2:
  %t13 = phi i1 [ true, %L0 ], [ %t12, %L1 ]
  br i1 %t13, label %L3, label %L4
L3:
  ret i32 0
L4:
  %t14 = sext i32 3 to i64
  %t15 = mul i64 %t14, 4
  %t16 = getelementptr inbounds i8, ptr %v19, i64 %t15
  %t17 = load i32, ptr %t16, align 4
  %t18 = icmp ne i32 %t17, 18
  br i1 %t18, label %L6, label %L5
L5:
  %t19 = sext i32 1 to i64
  %t20 = mul i64 %t19, 8
  %t21 = getelementptr inbounds i8, ptr %v20, i64 %t20
  %t22 = getelementptr inbounds i8, ptr %t21, i64 4
  %t23 = load i32, ptr %t22, align 4
  %t24 = icmp ne i32 %t23, 4
  br label %L6
L6:
  %t25 = phi i1 [ true, %L4 ], [ %t24, %L5 ]
  br i1 %t25, label %L8, label %L7
L7:
  %t26 = sext i32 2 to i64
  %t27 = mul i64 %t26, 8
  %t28 = getelementptr inbounds i8, ptr %v20, i64 %t27
  %t29 = load i32, ptr %t28, align 4
  %t30 = icmp ne i32 %t29, 5
  br label %L8
L8:
  %t31 = phi i1 [ true, %L6 ], [ %t30, %L7 ]
  br i1 %t31, label %L10, label %L9
L9:
  %t32 = sext i32 2 to i64
  %t33 = mul i64 %t32, 8
  %t34 = getelementptr inbounds i8, ptr %v20, i64 %t33
  %t35 = getelementptr inbounds i8, ptr %t34, i64 4
  %t36 = load i32, ptr %t35, align 4
  %t37 = icmp ne i32 %t36, 0
  br label %L10
L10:
  %t38 = phi i1 [ true, %L8 ], [ %t37, %L9 ]
  br i1 %t38, label %L11, label %L12
L11:
  ret i32 0
L12:
  ret i32 7
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

