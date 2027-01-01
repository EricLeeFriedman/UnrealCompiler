target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?named@@3UT@@B" = internal constant [4 x i8] c"\03\00\00\00", align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v44 = alloca i32, align 4
  %v45 = alloca i32, align 4
  %v46 = alloca i32, align 4
  %v47 = alloca i32, align 4
  %v48 = alloca i32, align 4
  store i32 2, ptr %v44, align 4
  store i32 204, ptr %v45, align 4
  store i32 13, ptr %v46, align 4
  store i32 2, ptr %v47, align 4
  store i32 12121, ptr %v48, align 4
  %t0 = load i32, ptr %v44, align 4
  %t1 = load i32, ptr %v45, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = load i32, ptr %v46, align 4
  %t5 = mul nsw i32 %t4, 10000
  %t6 = add nsw i32 %t3, %t5
  %t7 = load i32, ptr %v47, align 4
  %t8 = mul nsw i32 %t7, 7
  %t9 = add nsw i32 %t6, %t8
  %t10 = load i32, ptr %v48, align 4
  %t11 = mul nsw i32 %t10, 3
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

