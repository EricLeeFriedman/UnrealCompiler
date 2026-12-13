target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 1 @"?Names@@3QAY07$$CBDA", i8 0, i64 32, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 @"?Names@@3QAY07$$CBDA", ptr align 1 @.str.0, i64 3, i1 false)
  %t0 = getelementptr inbounds i8, ptr @"?Names@@3QAY07$$CBDA", i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t0, ptr align 1 @.str.1, i64 4, i1 false)
  %t1 = getelementptr inbounds i8, ptr @"?Names@@3QAY07$$CBDA", i64 16
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t1, ptr align 1 @.str.2, i64 2, i1 false)
  %t2 = getelementptr inbounds i8, ptr @"?Names@@3QAY07$$CBDA", i64 24
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t2, ptr align 1 @.str.3, i64 5, i1 false)
  ret void
}

@"?Names@@3QAY07$$CBDA" = internal global [32 x i8] zeroinitializer, align 1

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v13 = alloca [3 x [8 x i8]], align 1
  %v14 = alloca [2 x [4 x i16]], align 2
  %v15 = alloca [3 x [5 x i8]], align 1
  %v16 = alloca i32, align 4
  %v17 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 1 %v13, i8 0, i64 24, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v13, ptr align 1 @.str.4, i64 3, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v13, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t0, ptr align 1 @.str.5, i64 4, i1 false)
  %t1 = getelementptr inbounds i8, ptr %v13, i64 16
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t1, ptr align 1 @.str.6, i64 2, i1 false)
  call void @llvm.memset.p0.i64(ptr align 2 %v14, i8 0, i64 16, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 2 %v14, ptr align 2 @.str.7, i64 6, i1 false)
  %t2 = getelementptr inbounds i8, ptr %v14, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 2 %t2, ptr align 2 @.str.8, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %v15, i8 0, i64 15, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v15, ptr align 1 @.str.9, i64 5, i1 false)
  %t3 = getelementptr inbounds i8, ptr %v15, i64 5
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t3, ptr align 1 @.str.10, i64 2, i1 false)
  store i32 0, ptr %v16, align 4
  store i32 0, ptr %v17, align 4
  br label %L1
L1:
  %t4 = load i32, ptr %v17, align 4
  %t5 = udiv i64 24, 8
  %t6 = trunc i64 %t5 to i32
  %t7 = icmp slt i32 %t4, %t6
  br i1 %t7, label %L2, label %L4
L2:
  %t8 = load i32, ptr %v17, align 4
  %t9 = sext i32 %t8 to i64
  %t10 = mul i64 %t9, 8
  %t11 = getelementptr inbounds i8, ptr %v13, i64 %t10
  %t12 = sext i32 0 to i64
  %t13 = getelementptr inbounds i8, ptr %t11, i64 %t12
  %t14 = load i8, ptr %t13, align 1
  %t15 = load i32, ptr %v17, align 4
  %t16 = sext i32 %t15 to i64
  %t17 = mul i64 %t16, 8
  %t18 = getelementptr inbounds i8, ptr %v13, i64 %t17
  %t19 = sext i32 1 to i64
  %t20 = getelementptr inbounds i8, ptr %t18, i64 %t19
  %t21 = load i8, ptr %t20, align 1
  %t22 = sext i8 %t14 to i32
  %t23 = sext i8 %t21 to i32
  %t24 = add nsw i32 %t22, %t23
  %t25 = load i32, ptr %v16, align 4
  %t26 = add nsw i32 %t25, %t24
  store i32 %t26, ptr %v16, align 4
  br label %L3
L3:
  %t27 = load i32, ptr %v17, align 4
  %t28 = add nsw i32 %t27, 1
  store i32 %t28, ptr %v17, align 4
  br label %L1
L4:
  %t29 = load i32, ptr %v16, align 4
  %t30 = trunc i64 24 to i32
  %t31 = mul nsw i32 %t30, 1000
  %t32 = add nsw i32 %t29, %t31
  %t33 = sext i32 1 to i64
  %t34 = mul i64 %t33, 8
  %t35 = getelementptr inbounds i8, ptr %v14, i64 %t34
  %t36 = sext i32 0 to i64
  %t37 = mul i64 %t36, 2
  %t38 = getelementptr inbounds i8, ptr %t35, i64 %t37
  %t39 = load i16, ptr %t38, align 2
  %t40 = zext i16 %t39 to i32
  %t41 = add nsw i32 %t32, %t40
  %t42 = sext i32 0 to i64
  %t43 = mul i64 %t42, 8
  %t44 = getelementptr inbounds i8, ptr %v14, i64 %t43
  %t45 = sext i32 2 to i64
  %t46 = mul i64 %t45, 2
  %t47 = getelementptr inbounds i8, ptr %t44, i64 %t46
  %t48 = load i16, ptr %t47, align 2
  %t49 = zext i16 %t48 to i32
  %t50 = add nsw i32 %t41, %t49
  %t51 = sext i32 0 to i64
  %t52 = mul i64 %t51, 5
  %t53 = getelementptr inbounds i8, ptr %v15, i64 %t52
  %t54 = sext i32 3 to i64
  %t55 = getelementptr inbounds i8, ptr %t53, i64 %t54
  %t56 = load i8, ptr %t55, align 1
  %t57 = sext i8 %t56 to i32
  %t58 = add nsw i32 %t50, %t57
  %t59 = sext i32 1 to i64
  %t60 = mul i64 %t59, 5
  %t61 = getelementptr inbounds i8, ptr %v15, i64 %t60
  %t62 = sext i32 1 to i64
  %t63 = getelementptr inbounds i8, ptr %t61, i64 %t62
  %t64 = load i8, ptr %t63, align 1
  %t65 = sext i8 %t64 to i32
  %t66 = add nsw i32 %t58, %t65
  %t67 = sext i32 3 to i64
  %t68 = mul i64 %t67, 8
  %t69 = getelementptr inbounds i8, ptr @"?Names@@3QAY07$$CBDA", i64 %t68
  %t70 = sext i32 2 to i64
  %t71 = getelementptr inbounds i8, ptr %t69, i64 %t70
  %t72 = load i8, ptr %t71, align 1
  %t73 = sext i8 %t72 to i32
  %t74 = add nsw i32 %t66, %t73
  %t75 = trunc i64 32 to i32
  %t76 = mul nsw i32 %t75, 100000
  %t77 = add nsw i32 %t74, %t76
  ret i32 %t77
}

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@.str.0 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.1 = private unnamed_addr constant [4 x i8] c"cde\00", align 1

@.str.2 = private unnamed_addr constant [2 x i8] c"f\00", align 1

@.str.3 = private unnamed_addr constant [5 x i8] c"ghij\00", align 1

@.str.4 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.5 = private unnamed_addr constant [4 x i8] c"cde\00", align 1

@.str.6 = private unnamed_addr constant [2 x i8] c"f\00", align 1

@.str.7 = private unnamed_addr constant [3 x i16] [i16 120, i16 121, i16 0], align 2

@.str.8 = private unnamed_addr constant [2 x i16] [i16 122, i16 0], align 2

@.str.9 = private unnamed_addr constant [5 x i8] c"abcd\00", align 1

@.str.10 = private unnamed_addr constant [2 x i8] c"e\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

