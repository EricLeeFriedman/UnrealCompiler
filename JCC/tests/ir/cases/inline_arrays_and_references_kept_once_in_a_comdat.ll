target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?Table@@3QBHB" = comdat any

@"?Table@@3QBHB" = linkonce_odr dso_local constant [4 x i32] [i32 10, i32 20, i32 30, i32 40], comdat, align 16

$"?Shared@@3UHolder@@A" = comdat any

@"?Shared@@3UHolder@@A" = linkonce_odr dso_local global [4 x i8] c"\00\00\00\00", comdat, align 4

$"?Ref@@3AEAUHolder@@EA" = comdat any

@"?Ref@@3AEAUHolder@@EA" = linkonce_odr dso_local constant ptr @"?Shared@@3UHolder@@A", comdat, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v18 = alloca i32, align 4
  store i32 2, ptr %v18, align 4
  %t0 = load ptr, ptr @"?Ref@@3AEAUHolder@@EA", align 8
  store i32 5, ptr %t0, align 4
  %t1 = load atomic volatile i32, ptr %v18 acquire, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr @"?Table@@3QBHB", i64 %t3
  %t5 = load i32, ptr %t4, align 4
  %t6 = load i32, ptr @"?Shared@@3UHolder@@A", align 4
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

