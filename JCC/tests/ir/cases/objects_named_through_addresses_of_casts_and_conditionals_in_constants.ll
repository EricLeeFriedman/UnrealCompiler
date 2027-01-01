target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?all@@3QBHB" = internal constant [15 x i32] [i32 10, i32 10, i32 1014, i32 24, i32 10, i32 163, i32 163, i32 1216, i32 5307, i32 42, i32 1317, i32 407706, i32 277706, i32 277706, i32 167733], align 16

@"?kept@@3QEBHEB" = internal constant <{ ptr }> <{ ptr @"?all@@3QBHB" }>, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v112 = alloca i32, align 4
  %v113 = alloca i32, align 4
  store i32 0, ptr %v112, align 4
  store i32 0, ptr %v113, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v113, align 4
  %t1 = icmp slt i32 %t0, 15
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load i32, ptr %v112, align 4
  %t3 = mul nsw i32 %t2, 7
  %t4 = load ptr, ptr @"?kept@@3QEBHEB", align 8
  %t5 = load i32, ptr %v113, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %t4, i64 %t7
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t3, %t9
  %t11 = and i32 %t10, 65535
  store i32 %t11, ptr %v112, align 4
  br label %L3
L3:
  %t12 = load i32, ptr %v113, align 4
  %t13 = add nsw i32 %t12, 1
  store i32 %t13, ptr %v113, align 4
  br label %L1
L4:
  %t14 = load i32, ptr %v112, align 4
  ret i32 %t14
}

