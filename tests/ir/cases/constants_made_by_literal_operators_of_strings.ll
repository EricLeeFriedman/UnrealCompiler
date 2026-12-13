target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?Start@Consts@@2UView@@B", align 8
  %t1 = sext i32 1 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i8, ptr %t2, align 1
  %t4 = sext i8 %t3 to i64
  %t5 = add i64 12, %t4
  %t6 = trunc i64 %t5 to i32
  ret i32 %t6
}

@.str.0 = private unnamed_addr constant [10 x i8] c"#line 1 \22\00", align 1

$"?Start@Consts@@2UView@@B" = comdat any

@"?Start@Consts@@2UView@@B" = linkonce_odr dso_local constant <{ ptr, [8 x i8] }> <{ ptr @.str.0, [8 x i8] c"\09\00\00\00\00\00\00\00" }>, comdat, align 8

