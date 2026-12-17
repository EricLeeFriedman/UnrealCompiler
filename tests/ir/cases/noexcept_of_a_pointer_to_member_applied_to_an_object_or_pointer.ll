target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v21 = alloca i32, align 4
  %v22 = alloca [4 x i8], align 4
  %v23 = alloca i32, align 4
  store i32 0, ptr %v21, align 4
  %t0 = load i32, ptr %v21, align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr %v21, align 4
  %t2 = load i32, ptr %v21, align 4
  %t3 = add nsw i32 %t2, 2
  store i32 %t3, ptr %v21, align 4
  %t4 = load i32, ptr %v21, align 4
  %t5 = add nsw i32 %t4, 4
  store i32 %t5, ptr %v21, align 4
  %t6 = load i32, ptr %v21, align 4
  %t7 = add nsw i32 %t6, 8
  store i32 %t7, ptr %v21, align 4
  %t8 = load i32, ptr %v21, align 4
  %t9 = add nsw i32 %t8, 16
  store i32 %t9, ptr %v21, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v22, i8 0, i64 4, i1 false)
  store i32 5, ptr %v22, align 4
  store i32 0, ptr %v23, align 4
  %t10 = load i32, ptr %v21, align 4
  %t11 = load i32, ptr %v23, align 4
  %t12 = sext i32 %t11 to i64
  %t13 = getelementptr inbounds i8, ptr %v22, i64 %t12
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t10, %t14
  %t16 = load i32, ptr %v23, align 4
  %t17 = sext i32 %t16 to i64
  %t18 = getelementptr inbounds i8, ptr %v22, i64 %t17
  %t19 = load i32, ptr %t18, align 4
  %t20 = add nsw i32 %t15, %t19
  ret i32 %t20
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

