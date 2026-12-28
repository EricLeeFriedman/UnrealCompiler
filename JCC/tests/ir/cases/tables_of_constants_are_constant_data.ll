target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Params@Statics@@2UFParams@@B" = dso_local constant <{ ptr, ptr, ptr, [16 x i8] }> <{ ptr @.str.0, ptr @"?Seven@@YAHXZ", ptr @"?Meta@Statics@@2QBUFPair@@B", [16 x i8] c"\02\00\00\00\00\00\00\00\10\00\00\00\00\00\00\00" }>, align 8

@"?Values@@3QBHB" = internal constant [3 x i32] [i32 1, i32 2, i32 3], align 4

define dso_local i32 @"?Seven@@YAHXZ"() {
L0:
  ret i32 7
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?Params@Statics@@2UFParams@@B", i64 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call i32 %t1()
  %t3 = getelementptr inbounds i8, ptr @"?Params@Statics@@2UFParams@@B", i64 16
  %t4 = load ptr, ptr %t3, align 8
  %t5 = sext i32 1 to i64
  %t6 = mul i64 %t5, 16
  %t7 = getelementptr inbounds i8, ptr %t4, i64 %t6
  %t8 = load ptr, ptr %t7, align 8
  %t9 = sext i32 1 to i64
  %t10 = getelementptr inbounds i8, ptr %t8, i64 %t9
  %t11 = load i8, ptr %t10, align 1
  %t12 = sext i8 %t11 to i32
  %t13 = add nsw i32 %t2, %t12
  %t14 = getelementptr inbounds i8, ptr @"?Params@Statics@@2UFParams@@B", i64 24
  %t15 = load i32, ptr %t14, align 4
  %t16 = add nsw i32 %t13, %t15
  %t17 = getelementptr inbounds i8, ptr @"?Params@Statics@@2UFParams@@B", i64 32
  %t18 = load i64, ptr %t17, align 8
  %t19 = trunc i64 %t18 to i32
  %t20 = add nsw i32 %t16, %t19
  %t21 = sext i32 2 to i64
  %t22 = mul i64 %t21, 4
  %t23 = getelementptr inbounds i8, ptr @"?Values@@3QBHB", i64 %t22
  %t24 = load i32, ptr %t23, align 4
  %t25 = mul nsw i32 %t24, 4
  %t26 = add nsw i32 %t20, %t25
  ret i32 %t26
}

@.str.0 = private unnamed_addr constant [5 x i8] c"Name\00", align 1

@.str.1 = private unnamed_addr constant [9 x i8] c"Category\00", align 1

@.str.2 = private unnamed_addr constant [6 x i8] c"Thing\00", align 1

@.str.3 = private unnamed_addr constant [8 x i8] c"ToolTip\00", align 1

@.str.4 = private unnamed_addr constant [8 x i8] c"A thing\00", align 1

$"?Meta@Statics@@2QBUFPair@@B" = comdat any

@"?Meta@Statics@@2QBUFPair@@B" = linkonce_odr dso_local constant <{ ptr, ptr, ptr, ptr }> <{ ptr @.str.1, ptr @.str.2, ptr @.str.3, ptr @.str.4 }>, comdat, align 16

