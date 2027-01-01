target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?one@@3UMade@@B" = internal constant [8 x i8] c"\04\00\00\00\05\00\00\00", align 4

@"?few@@3QBUMade@@B" = internal constant [16 x i8] c"\01\00\00\00\02\00\00\00\02\00\00\00\03\00\00\00", align 16

@"?around@@3UAround@@B" = internal constant [8 x i8] c"\07\00\00\00\08\00\00\00", align 4

@"?kept@@3QBQEBUMade@@B" = internal constant <{ ptr, ptr, ptr, ptr }> <{ ptr @"?one@@3UMade@@B", ptr @"?few@@3QBUMade@@B", ptr getelementptr (i8, ptr @"?few@@3QBUMade@@B", i64 8), ptr @"?around@@3UAround@@B" }>, align 16

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v27 = alloca i32, align 4
  %v28 = alloca ptr, align 8
  store i32 0, ptr %v27, align 4
  store ptr @"?kept@@3QBQEBUMade@@B", ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr @"?kept@@3QBQEBUMade@@B", i64 32
  store ptr %t0, ptr %m1, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %m0, align 8
  %t2 = load ptr, ptr %m1, align 8
  %t3 = icmp ne ptr %t1, %t2
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = load ptr, ptr %m0, align 8
  %t5 = load ptr, ptr %t4, align 8
  store ptr %t5, ptr %v28, align 8
  %t6 = load i32, ptr %v27, align 4
  %t7 = mul nsw i32 %t6, 7
  %t8 = load ptr, ptr %v28, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = mul nsw i32 %t9, 3
  %t11 = add nsw i32 %t7, %t10
  %t12 = load ptr, ptr %v28, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 4
  %t14 = load i16, ptr %t13, align 2
  %t15 = sext i16 %t14 to i32
  %t16 = add nsw i32 %t11, %t15
  store i32 %t16, ptr %v27, align 4
  br label %L3
L3:
  %t17 = load ptr, ptr %m0, align 8
  %t18 = getelementptr inbounds i8, ptr %t17, i64 8
  store ptr %t18, ptr %m0, align 8
  br label %L1
L4:
  %t19 = load i32, ptr %v27, align 4
  ret i32 %t19
}

