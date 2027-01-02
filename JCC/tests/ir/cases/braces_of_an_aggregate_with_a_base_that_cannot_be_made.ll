target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?r@@3QB_NB" = internal constant [48 x i8] [i8 0, i8 0, i8 0, i8 0, i8 0, i8 0, i8 0, i8 0, i8 0, i8 0, i8 0, i8 0, i8 0, i8 0, i8 0, i8 0, i8 0, i8 0, i8 1, i8 1, i8 1, i8 1, i8 0, i8 0, i8 0, i8 0, i8 0, i8 0, i8 0, i8 0, i8 0, i8 0, i8 0, i8 0, i8 0, i8 0, i8 0, i8 1, i8 0, i8 0, i8 1, i8 0, i8 0, i8 0, i8 1, i8 0, i8 0, i8 0], align 16

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v93 = alloca i64, align 8
  %v94 = alloca i32, align 4
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr %v93, align 8
  store i32 0, ptr %v94, align 4
  br label %L1
L1:
  %t1 = load i32, ptr %v94, align 4
  %t2 = icmp slt i32 %t1, 48
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load i64, ptr %v93, align 8
  %t4 = sext i32 31 to i64
  %t5 = mul i64 %t3, %t4
  %t6 = load i32, ptr %v94, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = getelementptr inbounds i8, ptr @"?r@@3QB_NB", i64 %t7
  %t9 = load i8, ptr %t8, align 1
  %t10 = trunc i8 %t9 to i1
  %t11 = zext i1 %t10 to i64
  %t12 = add i64 %t5, %t11
  store i64 %t12, ptr %v93, align 8
  br label %L3
L3:
  %t13 = load i32, ptr %v94, align 4
  %t14 = add nsw i32 %t13, 1
  store i32 %t14, ptr %v94, align 4
  br label %L1
L4:
  %t15 = load i64, ptr %v93, align 8
  %t16 = sext i32 1000000 to i64
  %t17 = urem i64 %t15, %t16
  %t18 = trunc i64 %t17 to i32
  ret i32 %t18
}

