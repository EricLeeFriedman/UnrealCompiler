target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?cell@@3HA" = dso_local global i32 5, align 4

@"?calls@Table@@2QAY01Q6AHH@ZA" = dso_local global <{ ptr, ptr, ptr, ptr }> <{ ptr @"?one@@YAHH@Z", ptr @"?two@@YAHH@Z", ptr @"?two@@YAHH@Z", ptr @"?one@@YAHH@Z" }>, align 16

@"?pointers@Table@@2QAY02QEAHA" = dso_local global <{ ptr, [24 x i8], ptr, [8 x i8] }> <{ ptr @"?cell@@3HA", [24 x i8] c"\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", ptr @"?cell@@3HA", [8 x i8] c"\00\00\00\00\00\00\00\00" }>, align 16

@"?members@Table@@2QAY01QEQ1@HA" = dso_local global [16 x i8] c"\00\00\00\00\04\00\00\00\04\00\00\00\00\00\00\00", align 16

@"?numbers@Table@@2QAY01$$CBHA" = dso_local global [16 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00", align 16

@"?both@Table@@2SAY01SEAHA" = dso_local global <{ ptr, [24 x i8] }> <{ ptr @"?cell@@3HA", [24 x i8] c"\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }>, align 16

@"?seen@@3RAY01$$CCHA" = dso_local global [16 x i8] c"\07\00\00\00\08\00\00\00\00\00\00\00\00\00\00\00", align 16

@"?rows@@3QAY02QEAHA" = dso_local global <{ ptr, [40 x i8] }> <{ ptr @"?cell@@3HA", [40 x i8] c"\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }>, align 16

define dso_local i32 @"?one@@YAHH@Z"(i32 %a0) {
L0:
  %v22 = alloca i32, align 4
  store i32 %a0, ptr %v22, align 4
  %t0 = load i32, ptr %v22, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?two@@YAHH@Z"(i32 %a0) {
L0:
  %v24 = alloca i32, align 4
  store i32 %a0, ptr %v24, align 4
  %t0 = load i32, ptr %v24, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

define dso_local i32 @"?of_pointers@@YAHU?$Of@$$BY02QEAH@@@Z"(i32 %a0) {
L0:
  %v41 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v41, align 4
  %t0 = load i32, ptr %v41, align 4
  ret i32 %t0
}

define dso_local i32 @"?of_calls@@YAHU?$Of@$$BY111Q6AHH@Z@@@Z"(i32 %a0) {
L0:
  %v43 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v43, align 4
  %t0 = load i32, ptr %v43, align 4
  ret i32 %t0
}

define dso_local i32 @"?of_rows@@YAHU?$Of@$$BY112QEAH@@@Z"(i32 %a0) {
L0:
  %v45 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v45, align 4
  %t0 = load i32, ptr %v45, align 4
  ret i32 %t0
}

define dso_local i32 @"?of_numbers@@YAHU?$Of@$$BY01$$CBH@@@Z"(i32 %a0) {
L0:
  %v47 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v47, align 4
  %t0 = load i32, ptr %v47, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %v50 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v50, i8 0, i64 8, i1 false)
  store i32 10, ptr %v50, align 4
  %t0 = getelementptr inbounds i8, ptr %v50, i64 4
  store i32 20, ptr %t0, align 4
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 16
  %t3 = getelementptr inbounds i8, ptr @"?calls@Table@@2QAY01Q6AHH@ZA", i64 %t2
  %t4 = sext i32 1 to i64
  %t5 = mul i64 %t4, 8
  %t6 = getelementptr inbounds i8, ptr %t3, i64 %t5
  %t7 = load ptr, ptr %t6, align 8
  %t8 = call i32 %t7(i32 4)
  %t9 = sext i32 1 to i64
  %t10 = mul i64 %t9, 24
  %t11 = getelementptr inbounds i8, ptr @"?pointers@Table@@2QAY02QEAHA", i64 %t10
  %t12 = sext i32 1 to i64
  %t13 = mul i64 %t12, 8
  %t14 = getelementptr inbounds i8, ptr %t11, i64 %t13
  %t15 = load ptr, ptr %t14, align 8
  %t16 = load i32, ptr %t15, align 4
  %t17 = add nsw i32 %t8, %t16
  %t18 = sext i32 1 to i64
  %t19 = mul i64 %t18, 8
  %t20 = getelementptr inbounds i8, ptr @"?members@Table@@2QAY01QEQ1@HA", i64 %t19
  %t21 = sext i32 0 to i64
  %t22 = mul i64 %t21, 4
  %t23 = getelementptr inbounds i8, ptr %t20, i64 %t22
  %t24 = load i32, ptr %t23, align 4
  %t25 = sext i32 %t24 to i64
  %t26 = getelementptr inbounds i8, ptr %v50, i64 %t25
  %t27 = load i32, ptr %t26, align 4
  %t28 = add nsw i32 %t17, %t27
  %t29 = sext i32 1 to i64
  %t30 = mul i64 %t29, 8
  %t31 = getelementptr inbounds i8, ptr @"?numbers@Table@@2QAY01$$CBHA", i64 %t30
  %t32 = sext i32 1 to i64
  %t33 = mul i64 %t32, 4
  %t34 = getelementptr inbounds i8, ptr %t31, i64 %t33
  %t35 = load i32, ptr %t34, align 4
  %t36 = add nsw i32 %t28, %t35
  %t37 = sext i32 0 to i64
  %t38 = mul i64 %t37, 16
  %t39 = getelementptr inbounds i8, ptr @"?both@Table@@2SAY01SEAHA", i64 %t38
  %t40 = sext i32 0 to i64
  %t41 = mul i64 %t40, 8
  %t42 = getelementptr inbounds i8, ptr %t39, i64 %t41
  %t43 = load atomic volatile ptr, ptr %t42 acquire, align 8
  %t44 = load i32, ptr %t43, align 4
  %t45 = add nsw i32 %t36, %t44
  %t46 = sext i32 0 to i64
  %t47 = mul i64 %t46, 8
  %t48 = getelementptr inbounds i8, ptr @"?seen@@3RAY01$$CCHA", i64 %t47
  %t49 = sext i32 1 to i64
  %t50 = mul i64 %t49, 4
  %t51 = getelementptr inbounds i8, ptr %t48, i64 %t50
  %t52 = load atomic volatile i32, ptr %t51 acquire, align 4
  %t53 = add nsw i32 %t45, %t52
  %t54 = sext i32 0 to i64
  %t55 = mul i64 %t54, 24
  %t56 = getelementptr inbounds i8, ptr @"?rows@@3QAY02QEAHA", i64 %t55
  %t57 = sext i32 0 to i64
  %t58 = mul i64 %t57, 8
  %t59 = getelementptr inbounds i8, ptr %t56, i64 %t58
  %t60 = load ptr, ptr %t59, align 8
  %t61 = load i32, ptr %t60, align 4
  %t62 = add nsw i32 %t53, %t61
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 1, ptr %m0, align 4
  %t63 = load i32, ptr %m0, align 4
  %t64 = call i32 @"?of_pointers@@YAHU?$Of@$$BY02QEAH@@@Z"(i32 %t63)
  %t65 = add nsw i32 %t62, %t64
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 2, ptr %m1, align 4
  %t66 = load i32, ptr %m1, align 4
  %t67 = call i32 @"?of_calls@@YAHU?$Of@$$BY111Q6AHH@Z@@@Z"(i32 %t66)
  %t68 = add nsw i32 %t65, %t67
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 4, i1 false)
  store i32 3, ptr %m2, align 4
  %t69 = load i32, ptr %m2, align 4
  %t70 = call i32 @"?of_rows@@YAHU?$Of@$$BY112QEAH@@@Z"(i32 %t69)
  %t71 = add nsw i32 %t68, %t70
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 4, i1 false)
  store i32 4, ptr %m3, align 4
  %t72 = load i32, ptr %m3, align 4
  %t73 = call i32 @"?of_numbers@@YAHU?$Of@$$BY01$$CBH@@@Z"(i32 %t72)
  %t74 = add nsw i32 %t71, %t73
  ret i32 %t74
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

