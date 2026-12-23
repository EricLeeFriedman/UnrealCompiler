target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v12 = alloca i32, align 4
  %v13 = alloca ptr, align 8
  %v14 = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  store i32 7, ptr %v12, align 4
  store ptr %v12, ptr %v13, align 8
  store ptr %v13, ptr %v14, align 8
  store ptr %v12, ptr %v15, align 8
  store ptr %v15, ptr %v16, align 8
  store ptr %v12, ptr %v17, align 8
  store ptr %v17, ptr %v18, align 8
  %t0 = load i32, ptr %v12, align 4
  %t1 = icmp ne i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr %v14, align 8
  br label %L3
L2:
  %t3 = load ptr, ptr %v16, align 8
  br label %L3
L3:
  %t4 = phi ptr [ %t2, %L1 ], [ %t3, %L2 ]
  store ptr %t4, ptr %v19, align 8
  %t5 = load i32, ptr %v12, align 4
  %t6 = icmp ne i32 %t5, 0
  br i1 %t6, label %L4, label %L5
L4:
  %t7 = load ptr, ptr %v14, align 8
  br label %L6
L5:
  %t8 = load ptr, ptr %v18, align 8
  br label %L6
L6:
  %t9 = phi ptr [ %t7, %L4 ], [ %t8, %L5 ]
  store ptr %t9, ptr %v20, align 8
  %t10 = load ptr, ptr %v19, align 8
  %t11 = load ptr, ptr %t10, align 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = load ptr, ptr %v20, align 8
  %t14 = load ptr, ptr %t13, align 8
  %t15 = load atomic volatile i32, ptr %t14 acquire, align 4
  %t16 = mul nsw i32 %t15, 10
  %t17 = add nsw i32 %t12, %t16
  ret i32 %t17
}

