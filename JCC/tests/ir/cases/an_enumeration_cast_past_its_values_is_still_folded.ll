target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?f@@3W4E@@A" = dso_local global i32 100, align 4

@"?h@@3W4E@@B" = dso_local constant i32 200, align 4

@"?w@@3HA" = dso_local global i32 101, align 4

@"?s@@3US@@A" = dso_local global [8 x i8] c"M\00\00\00\02\00\00\00", align 4

@"?arr@@3PAUS@@A" = dso_local global [16 x i8] c"\09\00\00\00\01\00\00\00\01\00\00\00\02\00\00\00", align 16

@"?st@@3W4E@@A" = internal global i32 99, align 4

@"?p@@3PEAW4E@@EA" = dso_local global <{ ptr }> <{ ptr @"?st@@3W4E@@A" }>, align 8

@"?v@@3W4E@@A" = dso_local global i32 4294967294, align 4

@"?pcv@@3PEBW4E@@EB" = dso_local global <{ ptr }> <{ ptr @"?cv@@3W4E@@B" }>, align 8

@"?fl@@3W4Flags@@A" = dso_local global i32 128, align 4

define dso_local i32 @"?fn@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"static.31.0", align 4
  %t1 = load i32, ptr @"static.32.1", align 4
  %t2 = add nsw i32 %t0, %t1
  %t3 = load ptr, ptr @"?p@@3PEAW4E@@EA", align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?w@@3HA", align 4
  %t1 = load i32, ptr @"?s@@3US@@A", align 4
  %t2 = mul nsw i32 %t1, 3
  %t3 = add nsw i32 %t0, %t2
  %t4 = sext i32 0 to i64
  %t5 = mul i64 %t4, 8
  %t6 = getelementptr inbounds i8, ptr @"?arr@@3PAUS@@A", i64 %t5
  %t7 = load i32, ptr %t6, align 4
  %t8 = mul nsw i32 %t7, 5
  %t9 = add nsw i32 %t3, %t8
  %t10 = call i32 @"?fn@@YAHXZ"()
  %t11 = mul nsw i32 %t10, 7
  %t12 = add nsw i32 %t9, %t11
  %t13 = load i32, ptr @"?v@@3W4E@@A", align 4
  %t14 = add nsw i32 %t12, %t13
  %t15 = load i32, ptr @"?fl@@3W4Flags@@A", align 4
  %t16 = add nsw i32 %t14, %t15
  %t17 = load ptr, ptr @"?pcv@@3PEBW4E@@EB", align 8
  %t18 = load i32, ptr %t17, align 4
  %t19 = add nsw i32 %t16, %t18
  %t20 = load i32, ptr @"?f@@3W4E@@A", align 4
  %t21 = add nsw i32 %t19, %t20
  %t22 = add nsw i32 %t21, 4294967295
  %t23 = load i32, ptr @"?h@@3W4E@@B", align 4
  %t24 = add nsw i32 %t22, %t23
  ret i32 %t24
}

@"?cv@@3W4E@@B" = internal constant [4 x i8] c"\FB\FF\FF\FF", align 4

@"static.31.0" = internal global i32 50, align 4

@"static.32.1" = internal constant i32 51, align 4

