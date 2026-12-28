target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?G@@3HA" = dso_local global i32 7, align 4

@"?Arr@@3PAHA" = dso_local global [4 x i32] [i32 1, i32 2, i32 3, i32 4], align 16

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?P@A@@2QEB_WEB", align 8
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 2
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i16, ptr %t3, align 2
  %t5 = load ptr, ptr @"?P@C@@2QEBDEB", align 8
  %t6 = sext i32 0 to i64
  %t7 = getelementptr inbounds i8, ptr %t5, i64 %t6
  %t8 = load i8, ptr %t7, align 1
  %t9 = sext i8 %t8 to i32
  %t10 = mul nsw i32 %t9, 2
  %t11 = zext i16 %t4 to i32
  %t12 = add nsw i32 %t11, %t10
  %t13 = load ptr, ptr @"?P@D@@2QEBHEB", align 8
  %t14 = load i32, ptr %t13, align 4
  %t15 = mul nsw i32 %t14, 3
  %t16 = add nsw i32 %t12, %t15
  %t17 = load ptr, ptr @"?P@E@N@@2QEB_WEB", align 8
  %t18 = sext i32 0 to i64
  %t19 = mul i64 %t18, 2
  %t20 = getelementptr inbounds i8, ptr %t17, i64 %t19
  %t21 = load i16, ptr %t20, align 2
  %t22 = zext i16 %t21 to i32
  %t23 = mul nsw i32 %t22, 4
  %t24 = add nsw i32 %t16, %t23
  %t25 = load ptr, ptr @"?P@F@@2QEBHEB", align 8
  %t26 = load i32, ptr %t25, align 4
  %t27 = mul nsw i32 %t26, 5
  %t28 = add nsw i32 %t24, %t27
  %t29 = load ptr, ptr @"?P@H@@2QEBDEB", align 8
  %t30 = sext i32 0 to i64
  %t31 = getelementptr inbounds i8, ptr %t29, i64 %t30
  %t32 = load i8, ptr %t31, align 1
  %t33 = sext i8 %t32 to i32
  %t34 = mul nsw i32 %t33, 6
  %t35 = add nsw i32 %t28, %t34
  %t36 = load ptr, ptr @"?P@I@@2QEBHEB", align 8
  %t37 = sext i32 3 to i64
  %t38 = mul i64 %t37, 4
  %t39 = getelementptr inbounds i8, ptr %t36, i64 %t38
  %t40 = load i32, ptr %t39, align 4
  %t41 = mul nsw i32 %t40, 7
  %t42 = add nsw i32 %t35, %t41
  %t43 = icmp eq ptr null, null
  %t44 = zext i1 %t43 to i32
  %t45 = mul nsw i32 %t44, 8
  %t46 = add nsw i32 %t42, %t45
  %t47 = sext i32 0 to i64
  %t48 = mul i64 %t47, 2
  %t49 = getelementptr inbounds i8, ptr @.str.4, i64 %t48
  %t50 = load i16, ptr %t49, align 2
  %t51 = zext i16 %t50 to i32
  %t52 = mul nsw i32 %t51, 9
  %t53 = add nsw i32 %t46, %t52
  %t54 = load ptr, ptr @"?P@?$TT@H@@2QEBDEB", align 8
  %t55 = sext i32 0 to i64
  %t56 = getelementptr inbounds i8, ptr %t54, i64 %t55
  %t57 = load i8, ptr %t56, align 1
  %t58 = sext i8 %t57 to i32
  %t59 = mul nsw i32 %t58, 10
  %t60 = add nsw i32 %t53, %t59
  ret i32 %t60
}

@.str.0 = private unnamed_addr constant [3 x i16] [i16 97, i16 98, i16 0], align 2

@.str.1 = private unnamed_addr constant [3 x i8] c"cd\00", align 1

@.str.2 = private unnamed_addr constant [2 x i16] [i16 101, i16 0], align 2

@.str.3 = private unnamed_addr constant [2 x i8] c"h\00", align 1

@.str.4 = private unnamed_addr constant [2 x i16] [i16 98, i16 0], align 2

@.str.5 = private unnamed_addr constant [2 x i8] c"t\00", align 1

$"?P@A@@2QEB_WEB" = comdat any

@"?P@A@@2QEB_WEB" = linkonce_odr dso_local constant <{ ptr }> <{ ptr @.str.0 }>, comdat, align 8

$"?P@C@@2QEBDEB" = comdat any

@"?P@C@@2QEBDEB" = linkonce_odr dso_local constant <{ ptr }> <{ ptr @.str.1 }>, comdat, align 8

$"?P@D@@2QEBHEB" = comdat any

@"?P@D@@2QEBHEB" = linkonce_odr dso_local constant <{ ptr }> <{ ptr @"?G@@3HA" }>, comdat, align 8

$"?P@E@N@@2QEB_WEB" = comdat any

@"?P@E@N@@2QEB_WEB" = linkonce_odr dso_local constant <{ ptr }> <{ ptr @.str.2 }>, comdat, align 8

$"?P@F@@2QEBHEB" = comdat any

@"?P@F@@2QEBHEB" = linkonce_odr dso_local constant <{ ptr }> <{ ptr getelementptr (i8, ptr @"?Arr@@3PAHA", i64 8) }>, comdat, align 8

$"?P@H@@2QEBDEB" = comdat any

@"?P@H@@2QEBDEB" = linkonce_odr dso_local constant <{ ptr }> <{ ptr @.str.3 }>, comdat, align 8

$"?P@I@@2QEBHEB" = comdat any

@"?P@I@@2QEBHEB" = linkonce_odr dso_local constant <{ ptr }> <{ ptr @"?Arr@@3PAHA" }>, comdat, align 8

$"?P@?$TT@H@@2QEBDEB" = comdat any

@"?P@?$TT@H@@2QEBDEB" = linkonce_odr dso_local constant <{ ptr }> <{ ptr @.str.5 }>, comdat, align 8

