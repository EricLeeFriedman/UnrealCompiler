target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?none@@3UNull@@A" = dso_local global [1 x i8] zeroinitializer, align 1

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v18 = alloca ptr, align 8
  %t0 = call ptr @"??$?BH@Null@@QEBAPEAHXZ"(ptr @"?none@@3UNull@@A")
  store ptr %t0, ptr %v18, align 8
  %t1 = load ptr, ptr %v18, align 8
  %t2 = call ptr @"??$?BH@Null@@QEBAPEAHXZ"(ptr @"?none@@3UNull@@A")
  %t3 = icmp eq ptr %t1, %t2
  %t4 = zext i1 %t3 to i32
  %t5 = mul nsw i32 %t4, 2
  %t6 = load ptr, ptr %v18, align 8
  %t7 = call ptr @"??$?BH@Null@@QEBAPEAHXZ"(ptr @"?none@@3UNull@@A")
  %t8 = icmp ne ptr %t6, %t7
  %t9 = zext i1 %t8 to i32
  %t10 = add nsw i32 %t5, %t9
  ret i32 %t10
}

define linkonce_odr dso_local ptr @"??$?BH@Null@@QEBAPEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr null
}

$"??$?BH@Null@@QEBAPEAHXZ" = comdat any

