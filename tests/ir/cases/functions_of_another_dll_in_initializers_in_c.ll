target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"ops" = dso_local global <{ ptr, ptr, ptr }> <{ ptr @"own", ptr @"opened", ptr @"doubled" }>, align 8

@"one" = dso_local global <{ ptr }> <{ ptr @"doubled" }>, align 8

@"two" = internal constant <{ ptr }> <{ ptr @"doubled" }>, align 8

define dso_local i32 @"run"() {
L0:
  %t0 = load ptr, ptr @"ops", align 8
  %t1 = call i32 %t0(i32 3)
  %t2 = getelementptr inbounds i8, ptr @"ops", i64 16
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call i32 %t3(i32 4)
  %t5 = mul nsw i32 100, %t4
  %t6 = add nsw i32 %t1, %t5
  %t7 = load ptr, ptr @"one", align 8
  %t8 = call i32 %t7(i32 5)
  %t9 = mul nsw i32 10000, %t8
  %t10 = add nsw i32 %t6, %t9
  %t11 = call i32 @"doubled"(i32 6)
  %t12 = mul nsw i32 1000000, %t11
  %t13 = add nsw i32 %t10, %t12
  %t14 = getelementptr inbounds i8, ptr @"ops", i64 8
  %t15 = load ptr, ptr %t14, align 8
  %t16 = call ptr %t15(ptr @"ops")
  %t17 = icmp eq ptr %t16, @"ops"
  %t18 = zext i1 %t17 to i32
  %t19 = add nsw i32 %t13, %t18
  ret i32 %t19
}

define internal i32 @"own"(i32 %a0) {
L0:
  %v31 = alloca i32, align 4
  store i32 %a0, ptr %v31, align 4
  %t0 = load i32, ptr %v31, align 4
  %t1 = icmp ne i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %v31, align 4
  %t3 = call i32 @"doubled"(i32 %t2)
  %t4 = add nsw i32 %t3, 1
  br label %L3
L2:
  br label %L3
L3:
  %t5 = phi i32 [ %t4, %L1 ], [ 0, %L2 ]
  ret i32 %t5
}

define internal ptr @"opened"(ptr %a0) {
L0:
  %v33 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  ret ptr %t0
}

declare dllimport i32 @"doubled"(i32)

