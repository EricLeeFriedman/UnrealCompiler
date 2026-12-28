target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?by_function@@3UFill@@B" = internal constant <{ ptr, ptr }> <{ ptr @"?fill_one@@YAXPEAH@Z", ptr @"?check_one@@YA_NPEAH@Z" }>, align 8

define internal void @"lambda.0"(ptr %closure, ptr %a0) {
L0:
  %v39 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  %t0 = load ptr, ptr %v39, align 8
  store i32 20, ptr %t0, align 4
  ret void
}

define internal zeroext i1 @"lambda.1"(ptr %closure, ptr %a0) {
L0:
  %v40 = alloca ptr, align 8
  store ptr %a0, ptr %v40, align 8
  %t0 = load ptr, ptr %v40, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp eq i32 %t1, 20
  ret i1 %t2
}

@"?by_lambda@@3UFill@@B" = internal constant <{ ptr, ptr }> <{ ptr @"lambda.0.invoke", ptr @"lambda.1.invoke" }>, align 8

@"?values@@3QBHB" = internal constant [2 x i32] [i32 5, i32 6], align 4

@"?variants@@3QBUVariant@@B" = internal constant <{ [24 x i8], ptr, ptr, ptr, [32 x i8], ptr, ptr, [24 x i8], ptr, ptr, ptr }> <{ [24 x i8] c"baseline\00\00\00\00\00\00\00\00\02\00\00\00\00\00\00\00", ptr @"?values@@3QBHB", ptr @"lambda.0.invoke", ptr @"lambda.1.invoke", [32 x i8] c"extra\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", ptr @"?fill_one@@YAXPEAH@Z", ptr @"?check_one@@YA_NPEAH@Z", [24 x i8] c"listed\00\00\00\00\00\00\00\00\00\00\01\00\00\00\00\00\00\00", ptr getelementptr (i8, ptr @"?values@@3QBHB", i64 4), ptr @"?fill_one@@YAXPEAH@Z", ptr @"?check_one@@YA_NPEAH@Z" }>, align 16

@"?capabilities@@3QBUCapabilities@@B" = internal constant <{ [8 x i8], ptr, [8 x i8], ptr }> <{ [8 x i8] c"\03\00\00\00\00\00\00\00", ptr @"?variants@@3QBUVariant@@B", [8 x i8] c"\01\00\00\00\00\00\00\00", ptr getelementptr (i8, ptr @"?variants@@3QBUVariant@@B", i64 96) }>, align 16

@"?profiles@@3QBUProfile@@B" = internal constant <{ [24 x i8], ptr, [8 x i8], ptr, [24 x i8], ptr, [8 x i8], ptr }> <{ [24 x i8] c"SM5\00\00\00\00\00\00\00\00\00\00\00\00\00\05\00\00\00\00\00\00\00", ptr @"?variants@@3QBUVariant@@B", [8 x i8] c"\02\00\00\00\00\00\00\00", ptr @"?capabilities@@3QBUCapabilities@@B", [24 x i8] c"SM6\00\00\00\00\00\00\00\00\00\00\00\00\00\06\00\00\00\00\00\00\00", ptr getelementptr (i8, ptr @"?variants@@3QBUVariant@@B", i64 48), [8 x i8] c"\01\00\00\00\00\00\00\00", ptr getelementptr (i8, ptr @"?capabilities@@3QBUCapabilities@@B", i64 16) }>, align 16

define internal void @"global.init.0"() {
L0:
  %t0 = call i32 @"?read_early@@YAHXZ"()
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 48
  %t3 = getelementptr inbounds i8, ptr @"?profiles@@3QBUProfile@@B", i64 %t2
  %t4 = getelementptr inbounds i8, ptr %t3, i64 40
  %t5 = load ptr, ptr %t4, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = load ptr, ptr %t6, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 24
  %t9 = load ptr, ptr %t8, align 8
  %t10 = sext i32 0 to i64
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr %t9, i64 %t11
  %t13 = load i32, ptr %t12, align 4
  %t14 = mul nsw i32 %t13, 100000
  %t15 = add nsw i32 %t0, %t14
  %t16 = sext i32 0 to i64
  %t17 = mul i64 %t16, 48
  %t18 = getelementptr inbounds i8, ptr @"?profiles@@3QBUProfile@@B", i64 %t17
  %t19 = getelementptr inbounds i8, ptr %t18, i64 32
  %t20 = load i32, ptr %t19, align 4
  %t21 = sext i32 1 to i64
  %t22 = mul i64 %t21, 48
  %t23 = getelementptr inbounds i8, ptr @"?profiles@@3QBUProfile@@B", i64 %t22
  %t24 = getelementptr inbounds i8, ptr %t23, i64 16
  %t25 = load i32, ptr %t24, align 4
  %t26 = add i32 %t20, %t25
  %t27 = mul nsw i32 %t26, 1000000
  %t28 = add nsw i32 %t15, %t27
  store i32 %t28, ptr @"?early@@3HA", align 4
  ret void
}

@"?early@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

define dso_local i32 @"?read_early@@YAHXZ"() {
L0:
  %v57 = alloca i32, align 4
  %v58 = alloca i32, align 4
  store i32 0, ptr %v57, align 4
  %t0 = sext i32 0 to i64
  %t1 = mul i64 %t0, 16
  %t2 = getelementptr inbounds i8, ptr @"?capabilities@@3QBUCapabilities@@B", i64 %t1
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = sext i32 0 to i64
  %t6 = mul i64 %t5, 48
  %t7 = getelementptr inbounds i8, ptr %t4, i64 %t6
  %t8 = getelementptr inbounds i8, ptr %t7, i64 32
  %t9 = load ptr, ptr %t8, align 8
  call void %t9(ptr %v57)
  store i32 0, ptr %v58, align 4
  %t10 = sext i32 0 to i64
  %t11 = mul i64 %t10, 16
  %t12 = getelementptr inbounds i8, ptr @"?capabilities@@3QBUCapabilities@@B", i64 %t11
  %t13 = getelementptr inbounds i8, ptr %t12, i64 8
  %t14 = load ptr, ptr %t13, align 8
  %t15 = sext i32 1 to i64
  %t16 = mul i64 %t15, 48
  %t17 = getelementptr inbounds i8, ptr %t14, i64 %t16
  %t18 = getelementptr inbounds i8, ptr %t17, i64 32
  %t19 = load ptr, ptr %t18, align 8
  call void %t19(ptr %v58)
  %t20 = load i32, ptr %v57, align 4
  %t21 = mul nsw i32 %t20, 1000
  %t22 = load i32, ptr %v58, align 4
  %t23 = mul nsw i32 %t22, 100
  %t24 = add nsw i32 %t21, %t23
  %t25 = sext i32 1 to i64
  %t26 = mul i64 %t25, 16
  %t27 = getelementptr inbounds i8, ptr @"?capabilities@@3QBUCapabilities@@B", i64 %t26
  %t28 = getelementptr inbounds i8, ptr %t27, i64 8
  %t29 = load ptr, ptr %t28, align 8
  %t30 = getelementptr inbounds i8, ptr %t29, i64 24
  %t31 = load ptr, ptr %t30, align 8
  %t32 = sext i32 0 to i64
  %t33 = mul i64 %t32, 4
  %t34 = getelementptr inbounds i8, ptr %t31, i64 %t33
  %t35 = load i32, ptr %t34, align 4
  %t36 = mul nsw i32 %t35, 10
  %t37 = add nsw i32 %t24, %t36
  %t38 = sext i32 0 to i64
  %t39 = mul i64 %t38, 16
  %t40 = getelementptr inbounds i8, ptr @"?capabilities@@3QBUCapabilities@@B", i64 %t39
  %t41 = getelementptr inbounds i8, ptr %t40, i64 8
  %t42 = load ptr, ptr %t41, align 8
  %t43 = sext i32 0 to i64
  %t44 = mul i64 %t43, 48
  %t45 = getelementptr inbounds i8, ptr %t42, i64 %t44
  %t46 = getelementptr inbounds i8, ptr %t45, i64 32
  %t47 = getelementptr inbounds i8, ptr %t46, i64 8
  %t48 = load ptr, ptr %t47, align 8
  %t49 = call zeroext i1 %t48(ptr %v57)
  br i1 %t49, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t50 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t51 = add nsw i32 %t37, %t50
  %t52 = sext i32 0 to i64
  %t53 = mul i64 %t52, 16
  %t54 = getelementptr inbounds i8, ptr @"?capabilities@@3QBUCapabilities@@B", i64 %t53
  %t55 = getelementptr inbounds i8, ptr %t54, i64 8
  %t56 = load ptr, ptr %t55, align 8
  %t57 = sext i32 1 to i64
  %t58 = mul i64 %t57, 48
  %t59 = getelementptr inbounds i8, ptr %t56, i64 %t58
  %t60 = sext i32 1 to i64
  %t61 = getelementptr inbounds i8, ptr %t59, i64 %t60
  %t62 = load i8, ptr %t61, align 1
  %t63 = sext i8 %t62 to i32
  %t64 = add nsw i32 %t51, %t63
  %t65 = sext i32 0 to i64
  %t66 = mul i64 %t65, 16
  %t67 = getelementptr inbounds i8, ptr @"?capabilities@@3QBUCapabilities@@B", i64 %t66
  %t68 = getelementptr inbounds i8, ptr %t67, i64 8
  %t69 = load ptr, ptr %t68, align 8
  %t70 = sext i32 0 to i64
  %t71 = mul i64 %t70, 48
  %t72 = getelementptr inbounds i8, ptr %t69, i64 %t71
  %t73 = getelementptr inbounds i8, ptr %t72, i64 16
  %t74 = load i32, ptr %t73, align 4
  %t75 = mul nsw i32 %t74, 10000
  %t76 = add nsw i32 %t64, %t75
  ret i32 %t76
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?early@@3HA", align 4
  ret i32 %t0
}

define internal void @"?fill_one@@YAXPEAH@Z"(ptr %a0) {
L0:
  %v33 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  store i32 1, ptr %t0, align 4
  ret void
}

define internal zeroext i1 @"?check_one@@YA_NPEAH@Z"(ptr %a0) {
L0:
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %v35, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp eq i32 %t1, 1
  ret i1 %t2
}

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@.str.0 = private unnamed_addr constant [9 x i8] c"baseline\00", align 1

@.str.1 = private unnamed_addr constant [6 x i8] c"extra\00", align 1

@.str.2 = private unnamed_addr constant [7 x i8] c"listed\00", align 1

@.str.3 = private unnamed_addr constant [4 x i8] c"SM5\00", align 1

@.str.4 = private unnamed_addr constant [4 x i8] c"SM6\00", align 1

define internal void @"lambda.0.invoke"(ptr %a0) {
L0:
  call void @"lambda.0"(ptr null, ptr %a0)
  ret void
}

define internal zeroext i1 @"lambda.1.invoke"(ptr %a0) {
L0:
  %r = call zeroext i1 @"lambda.1"(ptr null, ptr %a0)
  ret i1 %r
}

