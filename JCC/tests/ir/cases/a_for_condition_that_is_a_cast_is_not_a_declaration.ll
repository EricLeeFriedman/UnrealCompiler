target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?left@@3HA" = dso_local global i32 3, align 4

define dso_local i32 @"?more@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?left@@3HA", align 4
  %t1 = add nsw i32 %t0, -1
  store i32 %t1, ptr @"?left@@3HA", align 4
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v14 = alloca i32, align 4
  %v15 = alloca i32, align 4
  store i32 0, ptr %v14, align 4
  br label %L1
L1:
  %t0 = call i32 @"?more@@YAHXZ"()
  %t1 = icmp ne i32 %t0, 0
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load i32, ptr %v14, align 4
  %t3 = add nsw i32 %t2, 10
  store i32 %t3, ptr %v14, align 4
  br label %L3
L3:
  br label %L1
L4:
  store i32 2, ptr @"?left@@3HA", align 4
  store i32 0, ptr %v15, align 4
  br label %L5
L5:
  %t4 = call i32 @"?more@@YAHXZ"()
  %t5 = icmp ne i32 %t4, 0
  br i1 %t5, label %L6, label %L8
L6:
  %t6 = load i32, ptr %v15, align 4
  %t7 = add nsw i32 %t6, 1
  %t8 = load i32, ptr %v14, align 4
  %t9 = add nsw i32 %t8, %t7
  store i32 %t9, ptr %v14, align 4
  br label %L7
L7:
  %t10 = load i32, ptr %v15, align 4
  %t11 = add nsw i32 %t10, 1
  store i32 %t11, ptr %v15, align 4
  br label %L5
L8:
  %t12 = load i32, ptr %v14, align 4
  ret i32 %t12
}

