target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?less@strong_ordering@std@@2U12@B" = comdat any

@"?less@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [4 x i8] c"\FF\FF\FF\FF", comdat, align 4

$"?equal@strong_ordering@std@@2U12@B" = comdat any

@"?equal@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [4 x i8] c"\00\00\00\00", comdat, align 4

$"?greater@strong_ordering@std@@2U12@B" = comdat any

@"?greater@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [4 x i8] c"\01\00\00\00", comdat, align 4

$"?equivalent@strong_ordering@std@@2U12@B" = comdat any

@"?equivalent@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [4 x i8] c"\00\00\00\00", comdat, align 4

$"?destroying_delete@std@@3Udestroying_delete_t@1@B" = comdat any

@"?destroying_delete@std@@3Udestroying_delete_t@1@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

@"?e@n1@@3PEAUE@1@EA" = dso_local global ptr null, align 8

@"?f@n1@@3PEAUF@1@EA" = dso_local global ptr null, align 8

@"?g@n1@@3PEAUG@1@EA" = dso_local global ptr null, align 8

define dso_local i32 @"?run@n0@@YAHXZ"() {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 false to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 false to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  ret i32 %t15
}

define dso_local i32 @"?run@n1@@YAHXZ"() {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v128 = alloca i32, align 4
  store i32 7, ptr %v128, align 4
  %t0 = load i32, ptr %v128, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?run@n0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v128, align 4
  %t4 = load i32, ptr %v128, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?run@n1@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v128, align 4
  %t8 = load i32, ptr %v128, align 4
  ret i32 %t8
}

