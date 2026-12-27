target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?sum@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %v11 = alloca i32, align 4
  %v14 = alloca i32, align 4
  %v15 = alloca i32, align 4
  %v16 = alloca i32, align 4
  %v17 = alloca ptr, align 8
  store i32 %a0, ptr %v11, align 4
  %t0 = load i32, ptr %v11, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = call ptr @llvm.stacksave.p0()
  store ptr %t2, ptr %m0, align 8
  %v13 = alloca i32, i64 %t1, align 16
  store i32 1, ptr %v11, align 4
  store i32 0, ptr %v14, align 4
  br label %L1
L1:
  %t3 = load i32, ptr %v14, align 4
  %t4 = icmp slt i32 %t3, 5
  br i1 %t4, label %L2, label %L4
L2:
  %t5 = load i32, ptr %v14, align 4
  %t6 = add nsw i32 %t5, 1
  %t7 = load i32, ptr %v14, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = mul i64 %t8, 4
  %t10 = getelementptr inbounds i8, ptr %v13, i64 %t9
  store i32 %t6, ptr %t10, align 4
  br label %L3
L3:
  %t11 = load i32, ptr %v14, align 4
  %t12 = add nsw i32 %t11, 1
  store i32 %t12, ptr %v14, align 4
  br label %L1
L4:
  store i32 0, ptr %v15, align 4
  store ptr %v13, ptr %m1, align 8
  %t13 = mul i64 %t1, 4
  %t14 = getelementptr inbounds i8, ptr %v13, i64 %t13
  store ptr %t14, ptr %m2, align 8
  br label %L5
L5:
  %t15 = load ptr, ptr %m1, align 8
  %t16 = load ptr, ptr %m2, align 8
  %t17 = icmp ne ptr %t15, %t16
  br i1 %t17, label %L6, label %L8
L6:
  %t18 = load ptr, ptr %m1, align 8
  %t19 = load i32, ptr %t18, align 4
  store i32 %t19, ptr %v16, align 4
  %t20 = load i32, ptr %v15, align 4
  %t21 = mul nsw i32 %t20, 10
  %t22 = load i32, ptr %v16, align 4
  %t23 = add nsw i32 %t21, %t22
  store i32 %t23, ptr %v15, align 4
  br label %L7
L7:
  %t24 = load ptr, ptr %m1, align 8
  %t25 = getelementptr inbounds i8, ptr %t24, i64 4
  store ptr %t25, ptr %m1, align 8
  br label %L5
L8:
  store ptr %v13, ptr %m3, align 8
  %t26 = mul i64 %t1, 4
  %t27 = getelementptr inbounds i8, ptr %v13, i64 %t26
  store ptr %t27, ptr %m4, align 8
  br label %L9
L9:
  %t28 = load ptr, ptr %m3, align 8
  %t29 = load ptr, ptr %m4, align 8
  %t30 = icmp ne ptr %t28, %t29
  br i1 %t30, label %L10, label %L12
L10:
  %t31 = load ptr, ptr %m3, align 8
  store ptr %t31, ptr %v17, align 8
  %t32 = load ptr, ptr %v17, align 8
  store i32 7, ptr %t32, align 4
  br label %L11
L11:
  %t33 = load ptr, ptr %m3, align 8
  %t34 = getelementptr inbounds i8, ptr %t33, i64 4
  store ptr %t34, ptr %m3, align 8
  br label %L9
L12:
  %t35 = load i32, ptr %v15, align 4
  %t36 = sext i32 4 to i64
  %t37 = mul i64 %t36, 4
  %t38 = getelementptr inbounds i8, ptr %v13, i64 %t37
  %t39 = load i32, ptr %t38, align 4
  %t40 = add nsw i32 %t35, %t39
  %t41 = load ptr, ptr %m0, align 8
  call void @llvm.stackrestore.p0(ptr %t41)
  ret i32 %t40
}

define dso_local i32 @"?named@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %v18 = alloca i32, align 4
  %v22 = alloca i32, align 4
  %v23 = alloca ptr, align 8
  %v24 = alloca i8, align 1
  store i32 %a0, ptr %v18, align 4
  %t0 = load i32, ptr %v18, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = call ptr @llvm.stacksave.p0()
  store ptr %t2, ptr %m0, align 8
  %v21 = alloca i8, i64 %t1, align 16
  store i32 0, ptr %v22, align 4
  store ptr %v21, ptr %m1, align 8
  %t3 = mul i64 %t1, 1
  %t4 = getelementptr inbounds i8, ptr %v21, i64 %t3
  store ptr %t4, ptr %m2, align 8
  br label %L1
L1:
  %t5 = load ptr, ptr %m1, align 8
  %t6 = load ptr, ptr %m2, align 8
  %t7 = icmp ne ptr %t5, %t6
  br i1 %t7, label %L2, label %L4
L2:
  %t8 = load ptr, ptr %m1, align 8
  store ptr %t8, ptr %v23, align 8
  %t9 = load ptr, ptr %v23, align 8
  %t10 = trunc i32 1 to i8
  store i8 %t10, ptr %t9, align 1
  br label %L3
L3:
  %t11 = load ptr, ptr %m1, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 1
  store ptr %t12, ptr %m1, align 8
  br label %L1
L4:
  store ptr %v21, ptr %m3, align 8
  %t13 = mul i64 %t1, 1
  %t14 = getelementptr inbounds i8, ptr %v21, i64 %t13
  store ptr %t14, ptr %m4, align 8
  br label %L5
L5:
  %t15 = load ptr, ptr %m3, align 8
  %t16 = load ptr, ptr %m4, align 8
  %t17 = icmp ne ptr %t15, %t16
  br i1 %t17, label %L6, label %L8
L6:
  %t18 = load ptr, ptr %m3, align 8
  %t19 = load i8, ptr %t18, align 1
  store i8 %t19, ptr %v24, align 1
  %t20 = load i8, ptr %v24, align 1
  %t21 = load i32, ptr %v22, align 4
  %t22 = sext i8 %t20 to i32
  %t23 = add nsw i32 %t21, %t22
  store i32 %t23, ptr %v22, align 4
  br label %L7
L7:
  %t24 = load ptr, ptr %m3, align 8
  %t25 = getelementptr inbounds i8, ptr %t24, i64 1
  store ptr %t25, ptr %m3, align 8
  br label %L5
L8:
  %t26 = load i32, ptr %v22, align 4
  %t27 = load ptr, ptr %m0, align 8
  call void @llvm.stackrestore.p0(ptr %t27)
  ret i32 %t26
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?sum@@YAHH@Z"(i32 5)
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"?named@@YAHH@Z"(i32 3)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

declare ptr @llvm.stacksave.p0()

declare void @llvm.stackrestore.p0(ptr)

