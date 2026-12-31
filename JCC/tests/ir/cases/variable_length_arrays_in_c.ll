target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"run"() {
L0:
  %t0 = call i32 @"filled"(i32 10)
  %t1 = call i32 @"in_a_loop"(i32 4000)
  %t2 = srem i32 %t1, 1000
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"returned_from_a_block"(i32 4)
  %t5 = mul nsw i32 %t4, 7
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"returned_from_a_block"(i32 1)
  %t8 = add nsw i32 %t6, %t7
  %t9 = call i32 @"sized"(i32 5)
  %t10 = add nsw i32 %t8, %t9
  ret i32 %t10
}

define internal i32 @"filled"(i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v11 = alloca i32, align 4
  %v14 = alloca i32, align 4
  %v15 = alloca ptr, align 8
  %v16 = alloca i32, align 4
  %v17 = alloca i32, align 4
  store i32 %a0, ptr %v11, align 4
  %t0 = load i32, ptr %v11, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = call ptr @llvm.stacksave.p0()
  store ptr %t2, ptr %m0, align 8
  %v13 = alloca i32, i64 %t1, align 16
  store i32 0, ptr %v14, align 4
  br label %L1
L1:
  %t3 = load i32, ptr %v14, align 4
  %t4 = load i32, ptr %v11, align 4
  %t5 = icmp slt i32 %t3, %t4
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = load i32, ptr %v14, align 4
  %t7 = mul nsw i32 %t6, 3
  %t8 = load i32, ptr %v14, align 4
  %t9 = sext i32 %t8 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %v13, i64 %t10
  store i32 %t7, ptr %t11, align 4
  br label %L3
L3:
  %t12 = load i32, ptr %v14, align 4
  %t13 = add nsw i32 %t12, 1
  store i32 %t13, ptr %v14, align 4
  br label %L1
L4:
  store ptr %v13, ptr %v15, align 8
  store i32 0, ptr %v16, align 4
  store i32 0, ptr %v17, align 4
  br label %L5
L5:
  %t14 = load i32, ptr %v17, align 4
  %t15 = load i32, ptr %v11, align 4
  %t16 = icmp slt i32 %t14, %t15
  br i1 %t16, label %L6, label %L8
L6:
  %t17 = load ptr, ptr %v15, align 8
  %t18 = load i32, ptr %v17, align 4
  %t19 = sext i32 %t18 to i64
  %t20 = mul i64 %t19, 4
  %t21 = getelementptr inbounds i8, ptr %t17, i64 %t20
  %t22 = load i32, ptr %t21, align 4
  %t23 = load i32, ptr %v16, align 4
  %t24 = add nsw i32 %t23, %t22
  store i32 %t24, ptr %v16, align 4
  br label %L7
L7:
  %t25 = load i32, ptr %v17, align 4
  %t26 = add nsw i32 %t25, 1
  store i32 %t26, ptr %v17, align 4
  br label %L5
L8:
  %t27 = load i32, ptr %v16, align 4
  %t28 = load ptr, ptr %m0, align 8
  call void @llvm.stackrestore.p0(ptr %t28)
  ret i32 %t27
}

define internal i32 @"in_a_loop"(i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v18 = alloca i32, align 4
  %v20 = alloca i32, align 4
  %v21 = alloca i32, align 4
  store i32 %a0, ptr %v18, align 4
  store i32 0, ptr %v20, align 4
  store i32 0, ptr %v21, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v21, align 4
  %t1 = icmp slt i32 %t0, 20000
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load i32, ptr %v18, align 4
  %t3 = load i32, ptr %v21, align 4
  %t4 = and i32 %t3, 7
  %t5 = add nsw i32 %t2, %t4
  %t6 = sext i32 %t5 to i64
  %t7 = call ptr @llvm.stacksave.p0()
  store ptr %t7, ptr %m0, align 8
  %v22 = alloca i8, i64 %t6, align 16
  %t8 = load i32, ptr %v21, align 4
  %t9 = trunc i32 %t8 to i8
  %t10 = sext i32 0 to i64
  %t11 = getelementptr inbounds i8, ptr %v22, i64 %t10
  store i8 %t9, ptr %t11, align 1
  %t12 = load i32, ptr %v21, align 4
  %t13 = ashr i32 %t12, 3
  %t14 = trunc i32 %t13 to i8
  %t15 = load i32, ptr %v18, align 4
  %t16 = sub nsw i32 %t15, 1
  %t17 = sext i32 %t16 to i64
  %t18 = getelementptr inbounds i8, ptr %v22, i64 %t17
  store i8 %t14, ptr %t18, align 1
  %t19 = load i32, ptr %v21, align 4
  %t20 = icmp eq i32 %t19, 19999
  br i1 %t20, label %L5, label %L6
L5:
  %t21 = sext i32 0 to i64
  %t22 = getelementptr inbounds i8, ptr %v22, i64 %t21
  %t23 = load i8, ptr %t22, align 1
  %t24 = load i32, ptr %v20, align 4
  %t25 = zext i8 %t23 to i32
  %t26 = add nsw i32 %t24, %t25
  store i32 %t26, ptr %v20, align 4
  %t27 = load ptr, ptr %m0, align 8
  call void @llvm.stackrestore.p0(ptr %t27)
  br label %L4
L6:
  %t28 = load i32, ptr %v21, align 4
  %t29 = and i32 %t28, 1
  %t30 = icmp ne i32 %t29, 0
  br i1 %t30, label %L7, label %L8
L7:
  %t31 = load ptr, ptr %m0, align 8
  call void @llvm.stackrestore.p0(ptr %t31)
  br label %L3
L8:
  %t32 = load i32, ptr %v18, align 4
  %t33 = sub nsw i32 %t32, 1
  %t34 = sext i32 %t33 to i64
  %t35 = getelementptr inbounds i8, ptr %v22, i64 %t34
  %t36 = load i8, ptr %t35, align 1
  %t37 = load i32, ptr %v20, align 4
  %t38 = zext i8 %t36 to i32
  %t39 = add nsw i32 %t37, %t38
  store i32 %t39, ptr %v20, align 4
  %t40 = load ptr, ptr %m0, align 8
  call void @llvm.stackrestore.p0(ptr %t40)
  br label %L3
L3:
  %t41 = load i32, ptr %v21, align 4
  %t42 = add nsw i32 %t41, 1
  store i32 %t42, ptr %v21, align 4
  br label %L1
L4:
  %t43 = load i32, ptr %v20, align 4
  ret i32 %t43
}

define internal i32 @"returned_from_a_block"(i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v23 = alloca i32, align 4
  store i32 %a0, ptr %v23, align 4
  %t0 = load i32, ptr %v23, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = call ptr @llvm.stacksave.p0()
  store ptr %t2, ptr %m0, align 8
  %v25 = alloca i64, i64 %t1, align 16
  %t3 = sext i32 0 to i64
  %t4 = mul i64 %t3, 8
  %t5 = getelementptr inbounds i8, ptr %v25, i64 %t4
  %t6 = sext i32 5 to i64
  store i64 %t6, ptr %t5, align 8
  %t7 = load i32, ptr %v23, align 4
  %t8 = icmp sgt i32 %t7, 2
  br i1 %t8, label %L1, label %L2
L1:
  %t9 = sext i32 0 to i64
  %t10 = mul i64 %t9, 8
  %t11 = getelementptr inbounds i8, ptr %v25, i64 %t10
  %t12 = load i64, ptr %t11, align 8
  %t13 = trunc i64 %t12 to i32
  %t14 = load i32, ptr %v23, align 4
  %t15 = add nsw i32 %t13, %t14
  %t16 = load ptr, ptr %m0, align 8
  call void @llvm.stackrestore.p0(ptr %t16)
  ret i32 %t15
L2:
  %t17 = load ptr, ptr %m0, align 8
  call void @llvm.stackrestore.p0(ptr %t17)
  %t18 = sub nsw i32 0, 1
  ret i32 %t18
}

define internal i32 @"sized"(i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v26 = alloca i32, align 4
  %v29 = alloca ptr, align 8
  store i32 %a0, ptr %v26, align 4
  %t0 = load i32, ptr %v26, align 4
  %t1 = mul nsw i32 %t0, 2
  %t2 = sext i32 %t1 to i64
  %t3 = call ptr @llvm.stacksave.p0()
  store ptr %t3, ptr %m0, align 8
  %v28 = alloca double, i64 %t2, align 16
  store i32 1, ptr %v26, align 4
  %t4 = load i32, ptr %v26, align 4
  %t5 = add nsw i32 %t4, 2
  %t6 = sext i32 %t5 to i64
  store ptr null, ptr %v29, align 8
  %t7 = mul i64 %t2, 8
  %t8 = trunc i64 %t7 to i32
  %t9 = trunc i64 8 to i32
  %t10 = add nsw i32 %t8, %t9
  %t11 = load i32, ptr %v26, align 4
  %t12 = add nsw i32 %t10, %t11
  %t13 = load ptr, ptr %v29, align 8
  %t14 = icmp eq ptr %t13, null
  %t15 = zext i1 %t14 to i32
  %t16 = add nsw i32 %t12, %t15
  %t17 = load ptr, ptr %m0, align 8
  call void @llvm.stackrestore.p0(ptr %t17)
  ret i32 %t16
}

declare ptr @llvm.stacksave.p0()

declare void @llvm.stackrestore.p0(ptr)

