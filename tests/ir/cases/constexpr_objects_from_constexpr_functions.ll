target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @.str.0, i64 8
  %t1 = sext i32 3 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr @.str.1, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = mul nsw i32 %t6, 100
  %t8 = add nsw i32 %t4, %t7
  %t9 = mul nsw i32 8, 1000
  %t10 = add nsw i32 %t8, %t9
  %t11 = getelementptr inbounds i8, ptr @.str.2, i64 4
  %t12 = load i32, ptr %t11, align 4
  %t13 = mul nsw i32 %t12, 100000
  %t14 = add nsw i32 %t10, %t13
  %t15 = load i32, ptr @.str.3, align 4
  %t16 = mul nsw i32 %t15, 1000000
  %t17 = add nsw i32 %t14, %t16
  ret i32 %t17
}

@.str.0 = private unnamed_addr constant [24 x i8] c"\07\00\00\00\05\00\00\00\05\00\00\00\06\00\00\00\07\00\00\00\08\00\00\00", align 4

@.str.1 = private unnamed_addr constant [24 x i8] c"\07\00\00\00\05\00\00\00\05\00\00\00\06\00\00\00\07\00\00\00\08\00\00\00", align 4

@.str.2 = private unnamed_addr constant [24 x i8] c"\07\00\00\00\02\00\00\00\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00", align 4

@.str.3 = private unnamed_addr constant [24 x i8] c"\07\00\00\00\05\00\00\00\05\00\00\00\06\00\00\00\07\00\00\00\08\00\00\00", align 4

