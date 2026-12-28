target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v48 = alloca [4 x i8], align 4
  store i32 3, ptr %v48, align 4
  %t0 = sext i32 4 to i64
  %t1 = icmp eq i64 4, %t0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = call ptr @"?get@?$Base@UV@E@@@E@@QEBAAEBHXZ"(ptr %v48)
  %t3 = load i32, ptr %t2, align 4
  br label %L3
L2:
  br label %L3
L3:
  %t4 = phi i32 [ %t3, %L1 ], [ 100, %L2 ]
  %t5 = trunc i64 2 to i32
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define linkonce_odr dso_local ptr @"?get@?$Base@UV@E@@@E@@QEBAAEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?get@?$Base@UV@E@@@E@@QEBAAEBHXZ" = comdat any

