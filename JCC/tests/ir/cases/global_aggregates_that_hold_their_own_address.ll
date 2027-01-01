target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?made@@3UNode@@A" = dso_local global <{ [8 x i8], ptr, ptr, [16 x i8], ptr }> <{ [8 x i8] c"\03\00\00\00\00\00\00\00", ptr @"?made@@3UNode@@A", ptr @"?made@@3UNode@@A", [16 x i8] c"\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", ptr getelementptr inbounds (i8, ptr @"?made@@3UNode@@A", i64 28) }>, align 8

@"?listed@@3UNode@@A" = dso_local global <{ [8 x i8], ptr, ptr, [16 x i8], ptr }> <{ [8 x i8] c"\05\00\00\00\00\00\00\00", ptr @"?listed@@3UNode@@A", ptr @"?listed@@3UNode@@A", [16 x i8] c"\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", ptr getelementptr inbounds (i8, ptr @"?listed@@3UNode@@A", i64 28) }>, align 8

@"?either@@3TEither@@A" = dso_local global <{ ptr }> <{ ptr @"?either@@3TEither@@A" }>, align 8

@"?outer@@3PAUOuter@@A" = dso_local global <{ [16 x i8], ptr, ptr, [16 x i8], ptr, [16 x i8], ptr, ptr, [16 x i8], ptr }> <{ [16 x i8] c"\01\00\00\00\00\00\00\00\03\00\00\00\00\00\00\00", ptr getelementptr inbounds (i8, ptr @"?outer@@3PAUOuter@@A", i64 8), ptr getelementptr inbounds (i8, ptr @"?outer@@3PAUOuter@@A", i64 8), [16 x i8] c"\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", ptr getelementptr inbounds (i8, ptr @"?outer@@3PAUOuter@@A", i64 36), [16 x i8] c"\02\00\00\00\00\00\00\00\03\00\00\00\00\00\00\00", ptr getelementptr inbounds (i8, ptr @"?outer@@3PAUOuter@@A", i64 64), ptr getelementptr inbounds (i8, ptr @"?outer@@3PAUOuter@@A", i64 64), [16 x i8] c"\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", ptr getelementptr inbounds (i8, ptr @"?outer@@3PAUOuter@@A", i64 92) }>, align 16

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v32 = alloca [48 x i8], align 8
  %v33 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v32, i8 0, i64 48, i1 false)
  store i32 3, ptr %v32, align 4
  %t0 = getelementptr inbounds i8, ptr %v32, i64 8
  store ptr %v32, ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %v32, i64 16
  store ptr %v32, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %v32, i64 40
  %t3 = getelementptr inbounds i8, ptr %v32, i64 24
  %t4 = sext i32 1 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %t3, i64 %t5
  store ptr %t6, ptr %t2, align 8
  %t7 = getelementptr inbounds i8, ptr @"?made@@3UNode@@A", i64 8
  %t8 = load ptr, ptr %t7, align 8
  %t9 = icmp eq ptr %t8, @"?made@@3UNode@@A"
  %t10 = getelementptr inbounds i8, ptr @"?made@@3UNode@@A", i64 16
  %t11 = load ptr, ptr %t10, align 8
  %t12 = icmp eq ptr %t11, @"?made@@3UNode@@A"
  %t13 = zext i1 %t12 to i32
  %t14 = mul nsw i32 %t13, 2
  %t15 = zext i1 %t9 to i32
  %t16 = add nsw i32 %t15, %t14
  %t17 = getelementptr inbounds i8, ptr @"?made@@3UNode@@A", i64 40
  %t18 = load ptr, ptr %t17, align 8
  %t19 = getelementptr inbounds i8, ptr @"?made@@3UNode@@A", i64 24
  %t20 = sext i32 1 to i64
  %t21 = mul i64 %t20, 4
  %t22 = getelementptr inbounds i8, ptr %t19, i64 %t21
  %t23 = icmp eq ptr %t18, %t22
  %t24 = zext i1 %t23 to i32
  %t25 = mul nsw i32 %t24, 4
  %t26 = add nsw i32 %t16, %t25
  store i32 %t26, ptr %v33, align 4
  %t27 = getelementptr inbounds i8, ptr @"?listed@@3UNode@@A", i64 8
  %t28 = load ptr, ptr %t27, align 8
  %t29 = load i32, ptr %t28, align 4
  %t30 = mul nsw i32 %t29, 10
  %t31 = load ptr, ptr @"?either@@3TEither@@A", align 8
  %t32 = icmp eq ptr %t31, @"?either@@3TEither@@A"
  %t33 = zext i1 %t32 to i32
  %t34 = mul nsw i32 %t33, 100
  %t35 = add nsw i32 %t30, %t34
  %t36 = load i32, ptr %v33, align 4
  %t37 = add nsw i32 %t36, %t35
  store i32 %t37, ptr %v33, align 4
  %t38 = sext i32 1 to i64
  %t39 = mul i64 %t38, 56
  %t40 = getelementptr inbounds i8, ptr @"?outer@@3PAUOuter@@A", i64 %t39
  %t41 = getelementptr inbounds i8, ptr %t40, i64 8
  %t42 = getelementptr inbounds i8, ptr %t41, i64 8
  %t43 = load ptr, ptr %t42, align 8
  %t44 = sext i32 1 to i64
  %t45 = mul i64 %t44, 56
  %t46 = getelementptr inbounds i8, ptr @"?outer@@3PAUOuter@@A", i64 %t45
  %t47 = getelementptr inbounds i8, ptr %t46, i64 8
  %t48 = icmp eq ptr %t43, %t47
  %t49 = zext i1 %t48 to i32
  %t50 = mul nsw i32 %t49, 200
  %t51 = sext i32 1 to i64
  %t52 = mul i64 %t51, 56
  %t53 = getelementptr inbounds i8, ptr @"?outer@@3PAUOuter@@A", i64 %t52
  %t54 = getelementptr inbounds i8, ptr %t53, i64 8
  %t55 = getelementptr inbounds i8, ptr %t54, i64 16
  %t56 = load ptr, ptr %t55, align 8
  %t57 = sext i32 1 to i64
  %t58 = mul i64 %t57, 56
  %t59 = getelementptr inbounds i8, ptr @"?outer@@3PAUOuter@@A", i64 %t58
  %t60 = getelementptr inbounds i8, ptr %t59, i64 8
  %t61 = icmp eq ptr %t56, %t60
  %t62 = zext i1 %t61 to i32
  %t63 = mul nsw i32 %t62, 400
  %t64 = add nsw i32 %t50, %t63
  %t65 = load i32, ptr %v33, align 4
  %t66 = add nsw i32 %t65, %t64
  store i32 %t66, ptr %v33, align 4
  %t67 = getelementptr inbounds i8, ptr @"static.31.1073741824", i64 8
  %t68 = load ptr, ptr %t67, align 8
  %t69 = load i32, ptr %t68, align 4
  %t70 = mul nsw i32 %t69, 1000
  %t71 = getelementptr inbounds i8, ptr @"static.31.1073741824", i64 16
  %t72 = load ptr, ptr %t71, align 8
  %t73 = icmp eq ptr %t72, @"static.31.1073741824"
  %t74 = zext i1 %t73 to i32
  %t75 = mul nsw i32 %t74, 10000
  %t76 = add nsw i32 %t70, %t75
  %t77 = getelementptr inbounds i8, ptr %v32, i64 8
  %t78 = load ptr, ptr %t77, align 8
  %t79 = icmp eq ptr %t78, %v32
  %t80 = zext i1 %t79 to i32
  %t81 = mul nsw i32 %t80, 20000
  %t82 = add nsw i32 %t76, %t81
  %t83 = load i32, ptr %v33, align 4
  %t84 = add nsw i32 %t83, %t82
  store i32 %t84, ptr %v33, align 4
  %t85 = load i32, ptr %v33, align 4
  ret i32 %t85
}

@"static.31.1073741824" = internal global <{ [8 x i8], ptr, ptr, [16 x i8], ptr }> <{ [8 x i8] c"\07\00\00\00\00\00\00\00", ptr @"static.31.1073741824", ptr @"static.31.1073741824", [16 x i8] c"\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", ptr getelementptr inbounds (i8, ptr @"static.31.1073741824", i64 28) }>, align 8

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

