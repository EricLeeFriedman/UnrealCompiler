target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v17 = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  %t0 = call ptr @"??$addr@$$CBH@@YAPEBHAEBH@Z"(ptr @"?g_int@@3HB")
  store ptr %t0, ptr %v17, align 8
  store ptr @"?g_int@@3HB", ptr %v18, align 8
  %t1 = call ptr @"??$addr@$$CBH@@YAPEBHAEBH@Z"(ptr @"?g_int@@3HB")
  %t2 = icmp eq ptr %t1, @"?g_int@@3HB"
  %t3 = load ptr, ptr %v17, align 8
  %t4 = load ptr, ptr %v18, align 8
  %t5 = icmp eq ptr %t3, %t4
  %t6 = zext i1 %t5 to i32
  %t7 = mul nsw i32 2, %t6
  %t8 = zext i1 %t2 to i32
  %t9 = add nsw i32 %t8, %t7
  %t10 = icmp eq ptr @"?g_int@@3HB", @"?g_int@@3HB"
  %t11 = zext i1 %t10 to i32
  %t12 = mul nsw i32 4, %t11
  %t13 = add nsw i32 %t9, %t12
  ret i32 %t13
}

define linkonce_odr dso_local ptr @"??$addr@$$CBH@@YAPEBHAEBH@Z"(ptr %a0) comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  ret ptr %t0
}

$"??$addr@$$CBH@@YAPEBHAEBH@Z" = comdat any

@"?g_int@@3HB" = internal constant [4 x i8] c"\07\00\00\00", align 4

