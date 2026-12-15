target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"calls" = internal global i32 0, align 4

define dso_local i32 @"run"() {
L0:
  %m0 = alloca [40 x i8], align 4
  %v18 = alloca i32, align 4
  %v19 = alloca i32, align 4
  %v20 = alloca i32, align 4
  %v21 = alloca i32, align 4
  %v22 = alloca i32, align 4
  %v23 = alloca i32, align 4
  %v24 = alloca i32, align 4
  %v25 = alloca [40 x i8], align 4
  %v26 = alloca i32, align 4
  %v27 = alloca i32, align 4
  %v28 = alloca i32, align 4
  store i32 2, ptr %v19, align 4
  %t0 = load i32, ptr %v19, align 4
  store i32 1, ptr %v20, align 4
  %t1 = load i32, ptr %v20, align 4
  %t2 = sub nsw i32 %t0, %t1
  store i32 %t2, ptr %v18, align 4
  store i32 3, ptr %v22, align 4
  store i32 4, ptr %v23, align 4
  %t3 = load i32, ptr %v22, align 4
  %t4 = load i32, ptr %v23, align 4
  %t5 = icmp sgt i32 %t3, %t4
  br i1 %t5, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t6 = phi ptr [ %v22, %L1 ], [ %v23, %L2 ]
  %t7 = load i32, ptr %t6, align 4
  store i32 %t7, ptr %v21, align 4
  store i32 7, ptr %v25, align 4
  %t8 = getelementptr inbounds i8, ptr %v25, i64 4
  %t9 = sext i32 2 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %t8, i64 %t10
  store i32 9, ptr %t11, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v25, i64 40, i1 false)
  %t12 = getelementptr inbounds i8, ptr %m0, i64 4
  %t13 = sext i32 2 to i64
  %t14 = mul i64 %t13, 4
  %t15 = getelementptr inbounds i8, ptr %t12, i64 %t14
  %t16 = load i32, ptr %t15, align 4
  store i32 %t16, ptr %v24, align 4
  %t17 = load i32, ptr @"calls", align 4
  %t18 = add nsw i32 %t17, 10
  store i32 %t18, ptr @"calls", align 4
  %t19 = load i32, ptr @"calls", align 4
  store i32 0, ptr %v27, align 4
  store i32 0, ptr %v28, align 4
  br label %L4
L4:
  %t20 = load i32, ptr %v28, align 4
  %t21 = icmp slt i32 %t20, 4
  br i1 %t21, label %L5, label %L7
L5:
  %t22 = call i32 @"next"()
  %t23 = load i32, ptr %v27, align 4
  %t24 = add nsw i32 %t23, %t22
  store i32 %t24, ptr %v27, align 4
  br label %L6
L6:
  %t25 = load i32, ptr %v28, align 4
  %t26 = add nsw i32 %t25, 1
  store i32 %t26, ptr %v28, align 4
  br label %L4
L7:
  %t27 = load i32, ptr %v27, align 4
  store i32 %t27, ptr %v26, align 4
  %t28 = load i32, ptr %v18, align 4
  %t29 = load i32, ptr %v21, align 4
  %t30 = mul nsw i32 %t29, 10
  %t31 = add nsw i32 %t28, %t30
  %t32 = load i32, ptr %v24, align 4
  %t33 = mul nsw i32 %t32, 100
  %t34 = add nsw i32 %t31, %t33
  %t35 = load i32, ptr %v26, align 4
  %t36 = mul nsw i32 %t35, 1000
  %t37 = add nsw i32 %t34, %t36
  %t38 = load i32, ptr @"calls", align 4
  %t39 = mul nsw i32 %t38, 100000
  %t40 = add nsw i32 %t37, %t39
  ret i32 %t40
}

define internal i32 @"next"() {
L0:
  %t0 = load i32, ptr @"calls", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"calls", align 4
  %t2 = load i32, ptr @"calls", align 4
  ret i32 %t2
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

