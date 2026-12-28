target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?all@@3QBHB" = dso_local constant [21 x i32] [i32 3, i32 3, i32 4, i32 2, i32 6, i32 7, i32 9, i32 10, i32 11, i32 13, i32 12, i32 1303, i32 8, i32 84, i32 34, i32 304, i32 604, i32 1004, i32 4, i32 4, i32 3], align 16

@"?expected@@3QBHB" = internal constant [21 x i32] [i32 3, i32 3, i32 4, i32 2, i32 6, i32 7, i32 9, i32 10, i32 11, i32 13, i32 12, i32 1303, i32 8, i32 84, i32 34, i32 304, i32 604, i32 1004, i32 4, i32 4, i32 3], align 16

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v73 = alloca i32, align 4
  %v74 = alloca i32, align 4
  %t0 = icmp ne i32 3, 3
  br i1 %t0, label %L2, label %L1
L1:
  %t1 = icmp ne i32 6, 6
  br label %L2
L2:
  %t2 = phi i1 [ true, %L0 ], [ %t1, %L1 ]
  %t3 = zext i1 %t2 to i32
  store i32 %t3, ptr %v73, align 4
  store i32 0, ptr %v74, align 4
  br label %L3
L3:
  %t4 = load i32, ptr %v74, align 4
  %t5 = udiv i64 84, 4
  %t6 = trunc i64 %t5 to i32
  %t7 = icmp slt i32 %t4, %t6
  br i1 %t7, label %L4, label %L6
L4:
  %t8 = load i32, ptr %v74, align 4
  %t9 = sext i32 %t8 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr @"?all@@3QBHB", i64 %t10
  %t12 = load i32, ptr %t11, align 4
  %t13 = load i32, ptr %v74, align 4
  %t14 = sext i32 %t13 to i64
  %t15 = mul i64 %t14, 4
  %t16 = getelementptr inbounds i8, ptr @"?expected@@3QBHB", i64 %t15
  %t17 = load i32, ptr %t16, align 4
  %t18 = icmp ne i32 %t12, %t17
  %t19 = load i32, ptr %v73, align 4
  %t20 = zext i1 %t18 to i32
  %t21 = add nsw i32 %t19, %t20
  store i32 %t21, ptr %v73, align 4
  br label %L5
L5:
  %t22 = load i32, ptr %v74, align 4
  %t23 = add nsw i32 %t22, 1
  store i32 %t23, ptr %v74, align 4
  br label %L3
L6:
  %t24 = load i32, ptr %v73, align 4
  ret i32 %t24
}

