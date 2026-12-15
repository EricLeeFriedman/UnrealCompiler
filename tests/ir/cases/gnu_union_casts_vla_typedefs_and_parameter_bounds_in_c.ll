target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"run"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v35 = alloca i32, align 4
  %v36 = alloca [4 x i32], align 4
  %v37 = alloca i128, align 16
  %v38 = alloca i32, align 4
  %v39 = alloca i128, align 16
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  store i64 21474836480, ptr %m0, align 8
  %t0 = load i64, ptr %m0, align 8
  %t1 = call i32 @"high"(i64 %t0)
  %t2 = icmp eq i32 %t1, 5
  %t3 = zext i1 %t2 to i32
  store i32 %t3, ptr %v35, align 4
  %t4 = call i32 @"rows"(i32 3)
  %t5 = trunc i64 4 to i32
  %t6 = mul nsw i32 5, %t5
  %t7 = icmp eq i32 %t4, %t6
  %t8 = zext i1 %t7 to i32
  %t9 = mul nsw i32 %t8, 2
  %t10 = load i32, ptr %v35, align 4
  %t11 = add nsw i32 %t10, %t9
  store i32 %t11, ptr %v35, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v36, i8 0, i64 16, i1 false)
  store i32 0, ptr %v36, align 4
  %t12 = call i32 @"bounded"(i32 1, ptr %v36, i32 1, ptr %v36)
  %t13 = icmp eq i32 %t12, 23
  %t14 = zext i1 %t13 to i32
  %t15 = mul nsw i32 %t14, 4
  %t16 = load i32, ptr %v35, align 4
  %t17 = add nsw i32 %t16, %t15
  store i32 %t17, ptr %v35, align 4
  %t18 = fneg double 0x3FE0000000000000
  %t19 = call i32 @"sign_bit"(double %t18)
  %t20 = icmp eq i32 %t19, 1
  br i1 %t20, label %L1, label %L2
L1:
  %t21 = call i32 @"sign_bit"(double 0x3FE0000000000000)
  %t22 = icmp eq i32 %t21, 0
  br label %L2
L2:
  %t23 = phi i1 [ false, %L0 ], [ %t22, %L1 ]
  %t24 = zext i1 %t23 to i32
  %t25 = mul nsw i32 %t24, 8
  %t26 = load i32, ptr %v35, align 4
  %t27 = add nsw i32 %t26, %t25
  store i32 %t27, ptr %v35, align 4
  %t28 = sext i32 0 to i128
  store i128 %t28, ptr %v37, align 16
  %t29 = trunc i32 4 to i8
  %t30 = zext i8 %t29 to i128
  %t31 = sub nsw i32 0, 16
  %t32 = sext i32 %t31 to i128
  %t33 = mul i128 %t30, %t32
  store i128 %t33, ptr %v37, align 16
  %t36 = icmp slt i128 %t33, 0
  %t37 = zext i1 %t36 to i32
  store i32 %t37, ptr %v38, align 4
  %t38 = load i32, ptr %v38, align 4
  %t39 = icmp ne i32 %t38, 0
  br i1 %t39, label %L3, label %L4
L3:
  %t40 = load i128, ptr %v37, align 16
  %t41 = sub nsw i32 0, 64
  %t42 = sext i32 %t41 to i128
  %t43 = icmp eq i128 %t40, %t42
  br label %L4
L4:
  %t44 = phi i1 [ false, %L2 ], [ %t43, %L3 ]
  %t45 = zext i1 %t44 to i32
  %t46 = mul nsw i32 %t45, 16
  %t47 = load i32, ptr %v35, align 4
  %t48 = add nsw i32 %t47, %t46
  store i32 %t48, ptr %v35, align 4
  %t49 = sext i32 0 to i128
  store i128 %t49, ptr %v39, align 16
  %t50 = sub nsw i32 0, 5
  %t51 = sext i32 %t50 to i128
  %t52 = sext i64 3 to i128
  %t53 = add i128 %t51, %t52
  store i128 %t53, ptr %v39, align 16
  %t56 = icmp slt i128 %t53, -170141183460469231731687303715884105728
  %t57 = xor i1 %t56, true
  br i1 %t57, label %L5, label %L6
L5:
  %t58 = load i128, ptr %v39, align 16
  %t59 = sub nsw i32 0, 2
  %t60 = sext i32 %t59 to i128
  %t61 = icmp eq i128 %t58, %t60
  br label %L6
L6:
  %t62 = phi i1 [ false, %L4 ], [ %t61, %L5 ]
  %t63 = zext i1 %t62 to i32
  %t64 = mul nsw i32 %t63, 32
  %t65 = load i32, ptr %v35, align 4
  %t66 = add nsw i32 %t65, %t64
  store i32 %t66, ptr %v35, align 4
  %t67 = load i32, ptr %v35, align 4
  ret i32 %t67
}

define internal i32 @"high"(i64 %a0) {
L0:
  %v18 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v18, align 8
  %t0 = getelementptr inbounds i8, ptr %v18, i64 4
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"rows"(i32 %a0) {
L0:
  %v20 = alloca i32, align 4
  store i32 %a0, ptr %v20, align 4
  %t0 = load i32, ptr %v20, align 4
  %t1 = add nsw i32 %t0, 2
  %t2 = sext i32 %t1 to i64
  store i32 100, ptr %v20, align 4
  %t3 = mul i64 %t2, 4
  %t4 = trunc i64 %t3 to i32
  ret i32 %t4
}

define internal i32 @"bounded"(i32 %a0, ptr %a1, i32 %a2, ptr %a3) {
L0:
  %v23 = alloca i32, align 4
  %v24 = alloca ptr, align 8
  %v25 = alloca i32, align 4
  %v26 = alloca ptr, align 8
  store i32 %a0, ptr %v23, align 4
  store ptr %a1, ptr %v24, align 8
  store i32 %a2, ptr %v25, align 4
  store ptr %a3, ptr %v26, align 8
  %t0 = load i32, ptr %v23, align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr %v23, align 4
  %t2 = load i32, ptr %v25, align 4
  %t3 = add nsw i32 %t2, 2
  store i32 %t3, ptr %v25, align 4
  %t4 = load i32, ptr %v23, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = load i32, ptr %v25, align 4
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

define internal i32 @"sign_bit"(double %a0) {
L0:
  %v28 = alloca double, align 8
  %v33 = alloca [8 x i8], align 8
  store double %a0, ptr %v28, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v33, i8 0, i64 8, i1 false)
  %t0 = load double, ptr %v28, align 8
  store double %t0, ptr %v33, align 8
  %t1 = load i64, ptr %v33, align 8
  %t2 = sext i32 63 to i64
  %t3 = lshr i64 %t1, %t2
  %t4 = trunc i64 %t3 to i32
  ret i32 %t4
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

