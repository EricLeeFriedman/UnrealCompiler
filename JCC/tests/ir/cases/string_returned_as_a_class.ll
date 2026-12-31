target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?a@@3Utext@@B" = internal constant [8 x i8] c"\03\00\00\00\00\00\00\00", align 8

@"?b@@3Utext@@B" = internal constant [8 x i8] c"\05\00\00\00\00\00\00\00", align 8

@"?c@@3Utext@@B" = internal constant [8 x i8] c"\01\00\00\00\00\00\00\00", align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$length@$1?a@@3Utext@@B@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"??$length@$1?b@@3Utext@@B@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"??$length@$1?c@@3Utext@@B@@YAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define internal i32 @"??$length@$1?a@@3Utext@@B@@YAHXZ"() {
L0:
  %t0 = trunc i64 4 to i32
  ret i32 %t0
}

define internal i32 @"??$length@$1?b@@3Utext@@B@@YAHXZ"() {
L0:
  %t0 = trunc i64 6 to i32
  ret i32 %t0
}

define internal i32 @"??$length@$1?c@@3Utext@@B@@YAHXZ"() {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

@"static.33.0" = internal global [4 x i8] zeroinitializer, align 1

@"static.33.1" = internal global [6 x i8] zeroinitializer, align 1

@"static.33.2" = internal global [2 x i8] zeroinitializer, align 1

