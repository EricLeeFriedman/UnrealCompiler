target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Params@@3QBUArg@@B" = internal constant <{ ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @.str.0, [8 x i8] c"\01\00\00\00\00\00\00\00", ptr @.str.1, [8 x i8] c"\02\00\00\00\00\00\00\00" }>, align 16

@"?Nums@@3QBHB" = internal constant [3 x i32] [i32 4, i32 5, i32 6], align 4

define internal void @"global.init.0"() {
L0:
  %t0 = call i32 @"?read_early@@YAHXZ"()
  store i32 %t0, ptr @"?early@@3HA", align 4
  ret void
}

@"?early@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

@"?Funcs@@3QBUFunc@@B" = dso_local constant <{ ptr, ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @.str.2, ptr @"?Params@@3QBUArg@@B", [8 x i8] c"\02\00\00\00\00\00\00\00", ptr @"?Nums@@3QBHB", [8 x i8] c"\03\00\00\00\00\00\00\00" }>, align 16

define dso_local zeroext i1 @"?Failed@@YA_NPEBDH@Z"(ptr %a0, i32 %a1) {
L0:
  %v11 = alloca ptr, align 8
  %v12 = alloca i32, align 4
  store ptr %a0, ptr %v11, align 8
  store i32 %a1, ptr %v12, align 4
  ret i1 false
}

define dso_local i32 @"?read_early@@YAHXZ"() {
L0:
  %t0 = sext i32 0 to i64
  %t1 = mul i64 %t0, 40
  %t2 = getelementptr inbounds i8, ptr @"?Funcs@@3QBUFunc@@B", i64 %t1
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t5, 100
  %t7 = sext i32 0 to i64
  %t8 = mul i64 %t7, 40
  %t9 = getelementptr inbounds i8, ptr @"?Funcs@@3QBUFunc@@B", i64 %t8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 8
  %t11 = load ptr, ptr %t10, align 8
  %t12 = sext i32 1 to i64
  %t13 = mul i64 %t12, 16
  %t14 = getelementptr inbounds i8, ptr %t11, i64 %t13
  %t15 = getelementptr inbounds i8, ptr %t14, i64 8
  %t16 = load i32, ptr %t15, align 4
  %t17 = mul nsw i32 %t16, 10
  %t18 = add nsw i32 %t6, %t17
  %t19 = sext i32 0 to i64
  %t20 = mul i64 %t19, 40
  %t21 = getelementptr inbounds i8, ptr @"?Funcs@@3QBUFunc@@B", i64 %t20
  %t22 = getelementptr inbounds i8, ptr %t21, i64 24
  %t23 = load ptr, ptr %t22, align 8
  %t24 = sext i32 2 to i64
  %t25 = mul i64 %t24, 4
  %t26 = getelementptr inbounds i8, ptr %t23, i64 %t25
  %t27 = load i32, ptr %t26, align 4
  %t28 = add nsw i32 %t18, %t27
  ret i32 %t28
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

@.str.0 = private unnamed_addr constant [5 x i8] c"Item\00", align 1

@.str.1 = private unnamed_addr constant [6 x i8] c"Space\00", align 1

@.str.2 = private unnamed_addr constant [5 x i8] c"Exec\00", align 1

