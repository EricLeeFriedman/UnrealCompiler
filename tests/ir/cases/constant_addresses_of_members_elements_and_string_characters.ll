target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?s@@3US@@A" = dso_local global [32 x i8] c"\01\00\00\00\02\00\00\00!\00\00\00\00\00\00\00\04\00\00\00\05\00\00\00\06\00\00\00\00\00\00\00", align 8

@"?o@@3UOuter@@A" = dso_local global <{ [64 x i8], ptr }> <{ [64 x i8] c"\07\00\00\00\08\00\00\00\09\00\00\00\00\00\00\00\0A\00\00\00\0B\00\00\00\0C\00\00\00\00\00\00\00\0D\00\00\00\0E\00\00\00\0F\00\00\00\00\00\00\00\10\00\00\00\11\00\00\00\12\00\00\00\00\00\00\00", ptr @.str.0 }>, align 8

@"?to_member@@3PEA_JEA" = dso_local global <{ ptr }> <{ ptr getelementptr (i8, ptr @"?s@@3US@@A", i64 8) }>, align 8

@"?to_element@@3PEAHEA" = dso_local global <{ ptr }> <{ ptr getelementptr (i8, ptr @"?s@@3US@@A", i64 20) }>, align 8

@"?to_nested@@3PEAHEA" = dso_local global <{ ptr }> <{ ptr getelementptr (i8, ptr @"?o@@3UOuter@@A", i64 56) }>, align 8

@"?as_void@@3PEAXEA" = dso_local global <{ ptr }> <{ ptr getelementptr (i8, ptr @"?o@@3UOuter@@A", i64 32) }>, align 8

@"?into_literal@@3PEBDEB" = dso_local global <{ ptr }> <{ ptr getelementptr (i8, ptr @.str.1, i64 1) }>, align 8

@"?text@@3PADA" = dso_local global [8 x i8] c"abcdefg\00", align 1

@"?into_array@@3PEADEA" = dso_local global <{ ptr }> <{ ptr getelementptr (i8, ptr @"?text@@3PADA", i64 3) }>, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?to_member@@3PEA_JEA", align 8
  %t1 = load i64, ptr %t0, align 8
  %t2 = trunc i64 %t1 to i32
  %t3 = load ptr, ptr @"?to_element@@3PEAHEA", align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t2, %t5
  %t7 = load ptr, ptr @"?to_nested@@3PEAHEA", align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul nsw i32 %t8, 1000
  %t10 = add nsw i32 %t6, %t9
  %t11 = load ptr, ptr @"?as_void@@3PEAXEA", align 8
  %t12 = sext i32 1 to i64
  %t13 = mul i64 %t12, 32
  %t14 = getelementptr inbounds i8, ptr @"?o@@3UOuter@@A", i64 %t13
  %t15 = icmp eq ptr %t11, %t14
  %t16 = zext i1 %t15 to i32
  %t17 = mul nsw i32 %t16, 7
  %t18 = add nsw i32 %t10, %t17
  %t19 = load ptr, ptr @"?into_literal@@3PEBDEB", align 8
  %t20 = sext i32 0 to i64
  %t21 = getelementptr inbounds i8, ptr %t19, i64 %t20
  %t22 = load i8, ptr %t21, align 1
  %t23 = sext i8 %t22 to i32
  %t24 = add nsw i32 %t18, %t23
  %t25 = load ptr, ptr @"?into_array@@3PEADEA", align 8
  %t26 = load i8, ptr %t25, align 1
  %t27 = sext i8 %t26 to i32
  %t28 = add nsw i32 %t24, %t27
  ret i32 %t28
}

@.str.0 = private unnamed_addr constant [6 x i8] c"outer\00", align 1

@.str.1 = private unnamed_addr constant [4 x i8] c"tuv\00", align 1

@.str.2 = private unnamed_addr constant [8 x i8] c"abcdefg\00", align 1

