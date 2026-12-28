target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"??$Name@H@@3PEBDEB", align 8
  %t1 = sext i32 1 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i8, ptr %t2, align 1
  %t4 = sext i32 2 to i64
  %t5 = getelementptr inbounds i8, ptr @.str.1, i64 %t4
  %t6 = load i8, ptr %t5, align 1
  %t7 = sext i8 %t3 to i32
  %t8 = sext i8 %t6 to i32
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

@.str.0 = private unnamed_addr constant [4 x i8] c"abc\00", align 1

@.str.1 = private unnamed_addr constant [4 x i8] c"xyz\00", align 1

$"??$Name@H@@3PEBDEB" = comdat any

@"??$Name@H@@3PEBDEB" = linkonce_odr dso_local global <{ ptr }> <{ ptr @.str.0 }>, comdat, align 8

