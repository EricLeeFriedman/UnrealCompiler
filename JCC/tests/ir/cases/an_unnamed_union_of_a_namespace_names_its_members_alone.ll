target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"?where@@YAPEAHXZ"() {
L0:
  ret ptr @"anonymous.union.11"
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v20 = alloca ptr, align 8
  store i32 7, ptr @"anonymous.union.11", align 4
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr @"anonymous.union.15", align 8
  %t1 = sext i32 1 to i64
  %t2 = getelementptr inbounds i8, ptr @"anonymous.union.15", i64 %t1
  %t3 = trunc i32 2 to i8
  store i8 %t3, ptr %t2, align 1
  %t4 = call ptr @"?where@@YAPEAHXZ"()
  store ptr %t4, ptr %v20, align 8
  %t5 = load ptr, ptr %v20, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t6, 1
  store i32 %t7, ptr %t5, align 4
  %t8 = load i32, ptr @"anonymous.union.11", align 4
  %t9 = load i64, ptr @"anonymous.union.15", align 8
  %t10 = trunc i64 %t9 to i32
  %t11 = add nsw i32 %t8, %t10
  ret i32 %t11
}

@"anonymous.union.11" = internal global [4 x i8] zeroinitializer, align 4

@"anonymous.union.15" = internal global [8 x i8] zeroinitializer, align 8

