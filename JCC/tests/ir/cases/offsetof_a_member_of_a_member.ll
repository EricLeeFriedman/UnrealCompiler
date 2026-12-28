target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v32 = alloca i64, align 8
  %v33 = alloca i64, align 8
  %v34 = alloca i64, align 8
  %v35 = alloca i64, align 8
  store i64 4, ptr %v32, align 8
  store i64 28, ptr %v33, align 8
  %t0 = getelementptr inbounds i8, ptr null, i64 36
  %t1 = ptrtoint ptr %t0 to i64
  store i64 %t1, ptr %v34, align 8
  store i64 64, ptr %v35, align 8
  %t2 = load i64, ptr %v32, align 8
  %t3 = load i64, ptr %v33, align 8
  %t4 = sext i32 10 to i64
  %t5 = mul i64 %t3, %t4
  %t6 = add i64 %t2, %t5
  %t7 = load i64, ptr %v34, align 8
  %t8 = sext i32 100 to i64
  %t9 = mul i64 %t7, %t8
  %t10 = add i64 %t6, %t9
  %t11 = load i64, ptr %v35, align 8
  %t12 = sext i32 1000 to i64
  %t13 = mul i64 %t11, %t12
  %t14 = add i64 %t10, %t13
  %t15 = trunc i64 %t14 to i32
  ret i32 %t15
}

