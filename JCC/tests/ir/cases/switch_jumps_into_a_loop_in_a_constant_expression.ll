target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?s@@3US@@B" = internal constant [20 x i8] c"Hello, world!\00\00\00\0E\00\00\00", align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?s@@3US@@B", i64 16
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 1000
  %t3 = icmp eq i32 30, 30
  %t4 = zext i1 %t3 to i32
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t2, %t5
  %t7 = icmp eq i32 30, 30
  %t8 = zext i1 %t7 to i32
  %t9 = mul nsw i32 %t8, 10
  %t10 = add nsw i32 %t6, %t9
  %t11 = sub nsw i32 0, 1
  %t12 = icmp eq i32 4294967295, %t11
  %t13 = zext i1 %t12 to i32
  %t14 = add nsw i32 %t10, %t13
  ret i32 %t14
}

