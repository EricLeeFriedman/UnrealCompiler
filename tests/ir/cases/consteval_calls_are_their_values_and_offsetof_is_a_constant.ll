target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Params@@3UFParams@@B" = internal constant <{ ptr, [16 x i8] }> <{ ptr @.str.0, [16 x i8] c"\08\00\00\00\00\00\00\00\04\00\00\00\00\00\00\00" }>, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?Params@@3UFParams@@B", i64 8
  %t1 = load i64, ptr %t0, align 8
  %t2 = trunc i64 %t1 to i32
  %t3 = add nsw i32 42, %t2
  %t4 = getelementptr inbounds i8, ptr @"?Params@@3UFParams@@B", i64 16
  %t5 = load i64, ptr %t4, align 8
  %t6 = trunc i64 %t5 to i32
  %t7 = add nsw i32 %t3, %t6
  ret i32 %t7
}

@.str.0 = private unnamed_addr constant [5 x i8] c"name\00", align 1

