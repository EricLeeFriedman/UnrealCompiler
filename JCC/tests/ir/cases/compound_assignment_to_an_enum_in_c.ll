target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"known" = internal global i32 0, align 4

define dso_local i32 @"run"() {
L0:
  %v17 = alloca i32, align 4
  store i32 0, ptr %v17, align 4
  %t0 = load i32, ptr %v17, align 4
  %t1 = or i32 %t0, 1
  store i32 %t1, ptr %v17, align 4
  %t2 = load i32, ptr %v17, align 4
  %t3 = or i32 %t2, 8
  store i32 %t3, ptr %v17, align 4
  %t4 = load i32, ptr %v17, align 4
  %t5 = add nsw i32 %t4, 3
  store i32 %t5, ptr %v17, align 4
  %t6 = load i32, ptr %v17, align 4
  %t7 = shl i32 %t6, 2
  store i32 %t7, ptr %v17, align 4
  %t8 = load i32, ptr %v17, align 4
  %t9 = xor i32 %t8, 32
  store i32 %t9, ptr %v17, align 4
  %t10 = load i32, ptr %v17, align 4
  store i32 %t10, ptr @"known", align 4
  %t11 = load i32, ptr @"known", align 4
  %t12 = sub nsw i32 %t11, 2
  store i32 %t12, ptr @"known", align 4
  %t13 = xor i32 1, -1
  %t14 = load i32, ptr @"known", align 4
  %t15 = and i32 %t14, %t13
  store i32 %t15, ptr @"known", align 4
  %t16 = load i32, ptr @"known", align 4
  %t17 = mul nsw i32 %t16, 100
  %t18 = load i32, ptr %v17, align 4
  %t19 = add nsw i32 %t17, %t18
  ret i32 %t19
}

