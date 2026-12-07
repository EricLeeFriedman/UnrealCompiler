target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v33 = alloca [40 x i8], align 4
  %t0 = getelementptr inbounds i8, ptr %v33, i64 20
  %t1 = getelementptr inbounds i8, ptr %v33, i64 36
  store i32 1, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v33, i64 36
  %t3 = load i32, ptr %t2, align 4
  %t4 = trunc i64 40 to i32
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?get@?$D25@$0CA@@@QEBAHXZ"(ptr %v33)
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  %t10 = mul nsw i32 128, 100000
  %t11 = add nsw i32 %t9, %t10
  ret i32 %t11
}

define linkonce_odr dso_local i32 @"?get@?$D25@$0CA@@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 32
}

$"?get@?$D25@$0CA@@@QEBAHXZ" = comdat any

