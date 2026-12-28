target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?kind@@YAHI@Z"(i32 %a0) {
L0:
  %v11 = alloca i32, align 4
  store i32 %a0, ptr %v11, align 4
  %t0 = load i32, ptr %v11, align 4
  switch i32 %t0, label %L1 [
    i32 1162232649, label %L2
    i32 1313297225, label %L3
    i32 893866831, label %L4
    i32 1313297231, label %L5
  ]
L2:
  ret i32 1
L3:
  ret i32 2
L4:
  ret i32 3
L5:
  ret i32 4
L1:
  ret i32 0
}

define dso_local i32 @"?high@@YAHXZ"() {
L0:
  ret i32 2170708836
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?kind@@YAHI@Z"(i32 1313297231)
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"?kind@@YAHI@Z"(i32 1313297225)
  %t3 = add nsw i32 %t1, %t2
  %t4 = icmp eq i32 24930, 24930
  %t5 = zext i1 %t4 to i32
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?high@@YAHXZ"()
  %t8 = icmp slt i32 %t7, 0
  %t9 = zext i1 %t8 to i32
  %t10 = add nsw i32 %t6, %t9
  %t11 = icmp eq i32 16706, 16706
  %t12 = zext i1 %t11 to i32
  %t13 = add nsw i32 %t10, %t12
  ret i32 %t13
}

