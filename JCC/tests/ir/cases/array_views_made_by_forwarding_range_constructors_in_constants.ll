target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = call i32 @"?read_early@@YAHXZ"()
  store i32 %t0, ptr @"?early@@3HA", align 4
  ret void
}

@"?early@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

define dso_local i32 @"?read_early@@YAHXZ"() {
L0:
  %t0 = sext i32 0 to i64
  %t1 = mul i64 %t0, 40
  %t2 = getelementptr inbounds i8, ptr @"?Funcs@Statics@@2QBUFunc@@B", i64 %t1
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t5, 1000
  %t7 = sext i32 0 to i64
  %t8 = mul i64 %t7, 40
  %t9 = getelementptr inbounds i8, ptr @"?Funcs@Statics@@2QBUFunc@@B", i64 %t8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 8
  %t11 = load ptr, ptr %t10, align 8
  %t12 = sext i32 1 to i64
  %t13 = mul i64 %t12, 4
  %t14 = getelementptr inbounds i8, ptr %t11, i64 %t13
  %t15 = load i32, ptr %t14, align 4
  %t16 = mul nsw i32 %t15, 100
  %t17 = add nsw i32 %t6, %t16
  %t18 = sext i32 0 to i64
  %t19 = mul i64 %t18, 40
  %t20 = getelementptr inbounds i8, ptr @"?Funcs@Statics@@2QBUFunc@@B", i64 %t19
  %t21 = getelementptr inbounds i8, ptr %t20, i64 24
  %t22 = getelementptr inbounds i8, ptr %t21, i64 8
  %t23 = load i32, ptr %t22, align 4
  %t24 = mul nsw i32 %t23, 10
  %t25 = add nsw i32 %t17, %t24
  %t26 = sext i32 0 to i64
  %t27 = mul i64 %t26, 40
  %t28 = getelementptr inbounds i8, ptr @"?Funcs@Statics@@2QBUFunc@@B", i64 %t27
  %t29 = getelementptr inbounds i8, ptr %t28, i64 24
  %t30 = load ptr, ptr %t29, align 8
  %t31 = sext i32 2 to i64
  %t32 = mul i64 %t31, 16
  %t33 = getelementptr inbounds i8, ptr %t30, i64 %t32
  %t34 = getelementptr inbounds i8, ptr %t33, i64 8
  %t35 = load i32, ptr %t34, align 4
  %t36 = add nsw i32 %t25, %t35
  ret i32 %t36
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?early@@3HA", align 4
  ret i32 %t0
}

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@.str.0 = private unnamed_addr constant [2 x i8] c"f\00", align 1

@.str.1 = private unnamed_addr constant [5 x i8] c"Item\00", align 1

@.str.2 = private unnamed_addr constant [6 x i8] c"Space\00", align 1

@.str.3 = private unnamed_addr constant [5 x i8] c"Bone\00", align 1

$"?Nums@Statics@@2QBHB" = comdat any

@"?Nums@Statics@@2QBHB" = linkonce_odr dso_local constant [8 x i8] c"\04\00\00\00\05\00\00\00", comdat, align 4

$"?Args@Statics@@2QBUArg@@B" = comdat any

@"?Args@Statics@@2QBUArg@@B" = linkonce_odr dso_local constant <{ ptr, [8 x i8], ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @.str.1, [8 x i8] c"\01\00\00\00\00\00\00\00", ptr @.str.2, [8 x i8] c"\02\00\00\00\00\00\00\00", ptr @.str.3, [8 x i8] c"\03\00\00\00\00\00\00\00" }>, comdat, align 16

$"?Funcs@Statics@@2QBUFunc@@B" = comdat any

@"?Funcs@Statics@@2QBUFunc@@B" = linkonce_odr dso_local constant <{ ptr, ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @.str.0, ptr @"?Nums@Statics@@2QBHB", [8 x i8] c"\02\00\00\00\00\00\00\00", ptr @"?Args@Statics@@2QBUArg@@B", [8 x i8] c"\03\00\00\00\00\00\00\00" }>, comdat, align 16

