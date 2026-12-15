target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"limit" = dso_local constant i32 7, align 4

@"count" = internal global i32 0, align 4

define dso_local i32 @"maybe"(i32 %a0) {
L0:
  %v15 = alloca i32, align 4
  store i32 %a0, ptr %v15, align 4
  %t0 = load i32, ptr %v15, align 4
  %t1 = icmp ne i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %v15, align 4
  %t3 = add nsw i32 %t2, 1
  ret i32 %t3
L2:
  ret i32 undef
}

define dso_local i32 @"bare"(i32 %a0) {
L0:
  %v17 = alloca i32, align 4
  store i32 %a0, ptr %v17, align 4
  %t0 = load i32, ptr %v17, align 4
  %t1 = icmp ne i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  ret i32 5
L2:
  ret i32 undef
}

define dso_local i32 @"run"() {
L0:
  %v20 = alloca i32, align 4
  store i32 3, ptr %v20, align 4
  %t0 = load i32, ptr %v20, align 4
  %t1 = call i32 @"twice"(i32 %t0)
  store i32 %t1, ptr @"count", align 4
  %t2 = call i32 @"maybe"(i32 0)
  %t3 = call i32 @"bare"(i32 0)
  %t4 = load i32, ptr @"count", align 4
  %t5 = mul nsw i32 %t4, 100
  %t6 = mul nsw i32 7, 10
  %t7 = add nsw i32 %t5, %t6
  %t8 = call i32 @"maybe"(i32 1)
  %t9 = add nsw i32 %t7, %t8
  %t10 = call i32 @"bare"(i32 1)
  %t11 = add nsw i32 %t9, %t10
  %t12 = sub nsw i32 %t11, 5
  ret i32 %t12
}

define internal i32 @"twice"(i32 %a0) {
L0:
  %v11 = alloca i32, align 4
  store i32 %a0, ptr %v11, align 4
  %t0 = load i32, ptr %v11, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

