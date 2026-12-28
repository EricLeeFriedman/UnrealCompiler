target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?row@@3PERBlock@@Y02$$CBHER1@" = dso_local global [4 x i8] c"\04\00\00\00", align 4

@"?row_of_big@@3PERBig@@Y02$$CBHER1@" = dso_local global [4 x i8] c"\04\00\00\00", align 4

@"?square@@3PERBlock@@Y111$$CBHER1@" = dso_local global [4 x i8] c"\10\00\00\00", align 4

define internal void @"global.init.0"() {
L0:
  store i32 32, ptr @"?links@@3PERBlock@@Y01QEBHER1@", align 4
  ret void
}

@"?links@@3PERBlock@@Y01QEBHER1@" = dso_local global [4 x i8] c"\FF\FF\FF\FF", align 4

define dso_local i32 @"?given@@YAHPERBlock@@Y02$$CBH@Z"(i32 %a0) {
L0:
  %v24 = alloca i32, align 4
  store i32 %a0, ptr %v24, align 4
  ret i32 1
}

define dso_local i32 @"?given@@YAHZZ"(...) {
L0:
  ret i32 2
}

define dso_local i32 @"?nearer@@YAHPEQBlock@@Y02H@Z"(i32 %a0) {
L0:
  %v27 = alloca i32, align 4
  store i32 %a0, ptr %v27, align 4
  ret i32 3
}

define dso_local i32 @"?nearer@@YAHPERBlock@@Y02$$CBH@Z"(i32 %a0) {
L0:
  %v29 = alloca i32, align 4
  store i32 %a0, ptr %v29, align 4
  ret i32 4
}

define dso_local i32 @"?other_bound@@YAHPERBlock@@Y01$$CBH@Z"(i32 %a0) {
L0:
  %v31 = alloca i32, align 4
  store i32 %a0, ptr %v31, align 4
  ret i32 5
}

define dso_local i32 @"?other_bound@@YAHZZ"(...) {
L0:
  ret i32 6
}

define dso_local i32 @"?no_const_between@@YAHPEQBlock@@Y01PEBH@Z"(i32 %a0) {
L0:
  %v34 = alloca i32, align 4
  store i32 %a0, ptr %v34, align 4
  ret i32 7
}

define dso_local i32 @"?no_const_between@@YAHZZ"(...) {
L0:
  ret i32 8
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v38 = alloca [56 x i8], align 8
  %v39 = alloca i32, align 4
  %v40 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v38, i8 0, i64 56, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v38, i8 0, i64 48, i1 false)
  store i32 1, ptr %v38, align 4
  %t0 = getelementptr inbounds i8, ptr %v38, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 12, i1 false)
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t0, i64 8
  store i32 4, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v38, i64 16
  call void @llvm.memset.p0.i64(ptr align 4 %t3, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t3, i8 0, i64 8, i1 false)
  store i32 5, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  store i32 6, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %t3, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t5, i8 0, i64 8, i1 false)
  store i32 7, ptr %t5, align 4
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  store i32 8, ptr %t6, align 4
  %t7 = getelementptr inbounds i8, ptr %v38, i64 32
  call void @llvm.memset.p0.i64(ptr align 8 %t7, i8 0, i64 16, i1 false)
  store ptr %v38, ptr %t7, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 8
  %t9 = getelementptr inbounds i8, ptr %v38, i64 4
  %t10 = sext i32 1 to i64
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr %t9, i64 %t11
  store ptr %t12, ptr %t8, align 8
  %t13 = getelementptr inbounds i8, ptr %v38, i64 48
  store i32 9, ptr %t13, align 4
  %t14 = load i32, ptr @"?row@@3PERBlock@@Y02$$CBHER1@", align 4
  %t15 = sext i32 %t14 to i64
  %t16 = getelementptr inbounds i8, ptr %v38, i64 %t15
  %t17 = sext i32 1 to i64
  %t18 = mul i64 %t17, 4
  %t19 = getelementptr inbounds i8, ptr %t16, i64 %t18
  %t20 = load i32, ptr %t19, align 4
  %t21 = icmp ne i32 %t20, 3
  br i1 %t21, label %L2, label %L1
L1:
  %t22 = load i32, ptr @"?row_of_big@@3PERBig@@Y02$$CBHER1@", align 4
  %t23 = sext i32 %t22 to i64
  %t24 = getelementptr inbounds i8, ptr %v38, i64 %t23
  %t25 = sext i32 2 to i64
  %t26 = mul i64 %t25, 4
  %t27 = getelementptr inbounds i8, ptr %t24, i64 %t26
  %t28 = load i32, ptr %t27, align 4
  %t29 = icmp ne i32 %t28, 4
  br label %L2
L2:
  %t30 = phi i1 [ true, %L0 ], [ %t29, %L1 ]
  br i1 %t30, label %L4, label %L3
L3:
  %t31 = load i32, ptr @"?square@@3PERBlock@@Y111$$CBHER1@", align 4
  %t32 = sext i32 %t31 to i64
  %t33 = getelementptr inbounds i8, ptr %v38, i64 %t32
  %t34 = sext i32 1 to i64
  %t35 = mul i64 %t34, 8
  %t36 = getelementptr inbounds i8, ptr %t33, i64 %t35
  %t37 = sext i32 0 to i64
  %t38 = mul i64 %t37, 4
  %t39 = getelementptr inbounds i8, ptr %t36, i64 %t38
  %t40 = load i32, ptr %t39, align 4
  %t41 = icmp ne i32 %t40, 7
  br label %L4
L4:
  %t42 = phi i1 [ true, %L2 ], [ %t41, %L3 ]
  br i1 %t42, label %L6, label %L5
L5:
  %t43 = load i32, ptr @"?links@@3PERBlock@@Y01QEBHER1@", align 4
  %t44 = sext i32 %t43 to i64
  %t45 = getelementptr inbounds i8, ptr %v38, i64 %t44
  %t46 = sext i32 1 to i64
  %t47 = mul i64 %t46, 8
  %t48 = getelementptr inbounds i8, ptr %t45, i64 %t47
  %t49 = load ptr, ptr %t48, align 8
  %t50 = load i32, ptr %t49, align 4
  %t51 = icmp ne i32 %t50, 3
  br label %L6
L6:
  %t52 = phi i1 [ true, %L4 ], [ %t51, %L5 ]
  br i1 %t52, label %L7, label %L8
L7:
  ret i32 1
L8:
  %t53 = zext i1 true to i32
  store i32 %t53, ptr %v39, align 4
  %t54 = zext i1 false to i32
  store i32 %t54, ptr %v40, align 4
  %t55 = call i32 @"?given@@YAHPERBlock@@Y02$$CBH@Z"(i32 4)
  %t56 = mul nsw i32 %t55, 1000
  %t57 = call i32 @"?nearer@@YAHPEQBlock@@Y02H@Z"(i32 4)
  %t58 = mul nsw i32 %t57, 100
  %t59 = add nsw i32 %t56, %t58
  %t60 = call i32 (...) @"?other_bound@@YAHZZ"(i32 4)
  %t61 = mul nsw i32 %t60, 10
  %t62 = add nsw i32 %t59, %t61
  %t63 = call i32 (...) @"?no_const_between@@YAHZZ"(i32 32)
  %t64 = add nsw i32 %t62, %t63
  %t65 = load i32, ptr %v39, align 4
  %t66 = mul nsw i32 %t65, 20000
  %t67 = add nsw i32 %t64, %t66
  %t68 = load i32, ptr %v40, align 4
  %t69 = mul nsw i32 %t68, 40000
  %t70 = add nsw i32 %t67, %t69
  ret i32 %t70
}

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

