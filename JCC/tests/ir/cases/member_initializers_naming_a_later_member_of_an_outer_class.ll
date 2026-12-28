target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v27 = alloca [4 x i8], align 4
  %v28 = alloca [4 x i8], align 4
  store i32 7, ptr %v27, align 4
  %t0 = mul nsw i32 5, 2
  store i32 %t0, ptr %v28, align 4
  %t1 = call zeroext i1 @"?valid@Handle@?$Registry@H@@QEBA_NXZ"(ptr %v27)
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  %t2 = load i32, ptr %v27, align 4
  br label %L3
L3:
  %t3 = phi i32 [ 100, %L1 ], [ %t2, %L2 ]
  %t4 = load i32, ptr %v28, align 4
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define linkonce_odr dso_local zeroext i1 @"?valid@Handle@?$Registry@H@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp ne i32 %t1, 7
  ret i1 %t2
}

$"?valid@Handle@?$Registry@H@@QEBA_NXZ" = comdat any

