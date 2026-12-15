target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"run"() {
L0:
  %v13 = alloca i32, align 4
  %v14 = alloca i32, align 4
  %t0 = call i32 @"twice"(i32 4)
  store i32 %t0, ptr %v13, align 4
  %t1 = call i32 @"sum3"(i32 1, i32 2, i32 3)
  store i32 %t1, ptr %v14, align 4
  %t2 = load i32, ptr %v13, align 4
  %t3 = icmp ne i32 %t2, 8
  br i1 %t3, label %L2, label %L1
L1:
  %t4 = load i32, ptr %v14, align 4
  %t5 = icmp ne i32 %t4, 6
  br label %L2
L2:
  %t6 = phi i1 [ true, %L0 ], [ %t5, %L1 ]
  br i1 %t6, label %L3, label %L4
L3:
  %t7 = sub nsw i32 0, 1
  ret i32 %t7
L4:
  %t8 = load i32, ptr %v13, align 4
  %t9 = mul nsw i32 %t8, 100
  %t10 = load i32, ptr %v14, align 4
  %t11 = add nsw i32 %t9, %t10
  %t12 = call i32 @"later"(i32 5)
  %t13 = add nsw i32 %t11, %t12
  ret i32 %t13
}

define dso_local i32 @"twice"(i32 %a0) {
L0:
  %v17 = alloca i32, align 4
  store i32 %a0, ptr %v17, align 4
  %t0 = load i32, ptr %v17, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

define dso_local i32 @"sum3"(i32 %a0, i32 %a1, i32 %a2) {
L0:
  %v19 = alloca i32, align 4
  %v20 = alloca i32, align 4
  %v21 = alloca i32, align 4
  store i32 %a0, ptr %v19, align 4
  store i32 %a1, ptr %v20, align 4
  store i32 %a2, ptr %v21, align 4
  %t0 = load i32, ptr %v19, align 4
  %t1 = load i32, ptr %v20, align 4
  %t2 = add nsw i32 %t0, %t1
  %t3 = load i32, ptr %v21, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define dso_local i32 @"later"(i32 %a0) {
L0:
  %v23 = alloca i32, align 4
  store i32 %a0, ptr %v23, align 4
  %t0 = load i32, ptr %v23, align 4
  %t1 = add nsw i32 %t0, 1000
  ret i32 %t1
}

