target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f@@YAH_N@Z"(i1 zeroext %a0) {
L0:
  %v11 = alloca i8, align 1
  %v13 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v11, align 1
  %t1 = load i8, ptr %v11, align 1
  %t2 = trunc i8 %t1 to i1
  %t3 = zext i1 %t2 to i8
  store i8 %t3, ptr %v13, align 1
  %t4 = load atomic i8, ptr %v13 seq_cst, align 1
  %t5 = trunc i8 %t4 to i1
  br i1 %t5, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t6 = phi i32 [ 3, %L1 ], [ 4, %L2 ]
  ret i32 %t6
}

define dso_local i32 @"?g@@YAH_NH@Z"(i1 zeroext %a0, i32 %a1) {
L0:
  %v14 = alloca i8, align 1
  %v15 = alloca i32, align 4
  %v17 = alloca i32, align 4
  %v18 = alloca i32, align 4
  %v19 = alloca i32, align 4
  %v20 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v14, align 1
  store i32 %a1, ptr %v15, align 4
  %t1 = load i32, ptr %v15, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %v17, align 4
  %t3 = load i32, ptr %v17, align 4
  %t4 = load i32, ptr %v15, align 4
  %t5 = add nsw i32 %t3, %t4
  store i32 %t5, ptr %v18, align 4
  %t6 = load i32, ptr %v18, align 4
  %t7 = load i32, ptr %v17, align 4
  %t8 = add nsw i32 %t6, %t7
  store i32 %t8, ptr %v19, align 4
  %t9 = load i32, ptr %v19, align 4
  %t10 = load i32, ptr %v15, align 4
  %t11 = icmp sgt i32 %t9, %t10
  br i1 %t11, label %L1, label %L2
L1:
  %t12 = load i8, ptr %v14, align 1
  %t13 = trunc i8 %t12 to i1
  br label %L2
L2:
  %t14 = phi i1 [ false, %L0 ], [ %t13, %L1 ]
  %t15 = zext i1 %t14 to i8
  store i8 %t15, ptr %v20, align 1
  %t16 = load atomic i8, ptr %v20 seq_cst, align 1
  %t17 = trunc i8 %t16 to i1
  br i1 %t17, label %L3, label %L4
L3:
  br label %L5
L4:
  br label %L5
L5:
  %t18 = phi ptr [ %v19, %L3 ], [ %v18, %L4 ]
  %t19 = load i32, ptr %t18, align 4
  ret i32 %t19
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?f@@YAH_N@Z"(i1 zeroext true)
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"?f@@YAH_N@Z"(i1 zeroext false)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?g@@YAH_NH@Z"(i1 zeroext true, i32 1)
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

