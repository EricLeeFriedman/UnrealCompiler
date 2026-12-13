target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?A@@3USet@@B" = internal constant [8 x i8] c"\01\00\00\00\0E\00\00\00", align 8

@"?B@@3USet@@B" = internal constant [8 x i8] c"\01\00\00(\0E\80\00\00", align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i64, ptr @"?B@@3USet@@B", align 8
  %t1 = sext i32 1000 to i64
  %t2 = urem i64 %t0, %t1
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

