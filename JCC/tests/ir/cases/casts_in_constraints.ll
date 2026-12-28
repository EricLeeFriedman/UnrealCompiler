target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"below" = dso_local constant [7 x i32] [i32 1, i32 0, i32 0, i32 1, i32 0, i32 0, i32 0], align 16

@"made" = dso_local constant [6 x i32] [i32 0, i32 1, i32 1, i32 1, i32 1, i32 1], align 16

@"called" = dso_local constant [10 x i32] [i32 0, i32 1, i32 1, i32 1, i32 0, i32 0, i32 1, i32 1, i32 1, i32 1], align 16

@"written" = dso_local constant [4 x i32] [i32 0, i32 1, i32 1, i32 0], align 16

@"stat" = dso_local constant [5 x i32] [i32 1, i32 0, i32 0, i32 1, i32 0], align 16

@"again" = dso_local constant [4 x i32] [i32 0, i32 0, i32 1, i32 0], align 16

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = sext i32 0 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"below", i64 %t1
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 3 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr @"made", i64 %t5
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t3, %t7
  %t9 = sext i32 1 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr @"called", i64 %t10
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t8, %t12
  %t14 = sub nsw i32 %t13, 3
  ret i32 %t14
}

