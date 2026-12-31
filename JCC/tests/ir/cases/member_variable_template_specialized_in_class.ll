target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?read@@YAHAEBH@Z"(ptr @"??$x@$00@A@@2HB")
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"?read@@YAHAEBH@Z"(ptr @"??$x@$01@A@@2HB")
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?read@@YAHAEBH@Z"(ptr @"??$x@$02@A@@2HB")
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"?read@@YAHAEBH@Z"(ptr @"??$z@H@A@@2HB")
  %t9 = add nsw i32 %t7, %t8
  %t10 = trunc i64 4 to i32
  %t11 = mul nsw i32 %t10, 10000
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

define internal i32 @"?read@@YAHAEBH@Z"(ptr %a0) {
L0:
  %v23 = alloca ptr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %v23, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??$x@$00@A@@2HB" = comdat any

@"??$x@$00@A@@2HB" = linkonce_odr dso_local constant [4 x i8] c"\07\00\00\00", comdat, align 4

$"??$x@$01@A@@2HB" = comdat any

@"??$x@$01@A@@2HB" = linkonce_odr dso_local constant [4 x i8] c"\09\00\00\00", comdat, align 4

$"??$x@$02@A@@2HB" = comdat any

@"??$x@$02@A@@2HB" = linkonce_odr dso_local constant [4 x i8] c"\03\00\00\00", comdat, align 4

$"??$z@H@A@@2HB" = comdat any

@"??$z@H@A@@2HB" = linkonce_odr dso_local constant [4 x i8] c"\02\00\00\00", comdat, align 4

