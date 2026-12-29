target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?pointer@@3PEBHEB" = dso_local global <{ ptr }> <{ ptr @"?c@S@@2HB" }>, align 8

@"?refers@@3AEB_NEB" = dso_local constant ptr @"?t@S@@2_NB", align 8

@"?list@@3PAPEBW4K@@A" = dso_local global [2 x ptr] [ptr @"?k@S@@2W4K@@B", ptr @"?k@S@@2W4K@@B"], align 16

@"?inner@@3AEBDEB" = dso_local constant ptr @"?x@In@S@@2DB", align 8

@"?defined@@3PEBHEB" = dso_local global <{ ptr }> <{ ptr @"?o@D@@2HB" }>, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?pointer@@3PEBHEB", align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr @"?refers@@3AEB_NEB", align 8
  %t3 = load i8, ptr %t2, align 1
  %t4 = trunc i8 %t3 to i1
  %t5 = zext i1 %t4 to i32
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t1, %t6
  %t8 = sext i32 1 to i64
  %t9 = mul i64 %t8, 8
  %t10 = getelementptr inbounds i8, ptr @"?list@@3PAPEBW4K@@A", i64 %t9
  %t11 = load ptr, ptr %t10, align 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = mul nsw i32 %t12, 100
  %t14 = add nsw i32 %t7, %t13
  %t15 = load ptr, ptr @"?inner@@3AEBDEB", align 8
  %t16 = load i8, ptr %t15, align 1
  %t17 = sext i8 %t16 to i32
  %t18 = sext i8 120 to i32
  %t19 = icmp eq i32 %t17, %t18
  %t20 = zext i1 %t19 to i32
  %t21 = mul nsw i32 %t20, 1000
  %t22 = add nsw i32 %t14, %t21
  %t23 = load ptr, ptr @"?defined@@3PEBHEB", align 8
  %t24 = load i32, ptr %t23, align 4
  %t25 = mul nsw i32 %t24, 10000
  %t26 = add nsw i32 %t22, %t25
  ret i32 %t26
}

$"?c@S@@2HB" = comdat any

@"?c@S@@2HB" = linkonce_odr dso_local constant i32 5, comdat, align 4

$"?t@S@@2_NB" = comdat any

@"?t@S@@2_NB" = linkonce_odr dso_local constant i8 1, comdat, align 1

$"?k@S@@2W4K@@B" = comdat any

@"?k@S@@2W4K@@B" = linkonce_odr dso_local constant i32 4, comdat, align 4

$"?x@In@S@@2DB" = comdat any

@"?x@In@S@@2DB" = linkonce_odr dso_local constant i8 120, comdat, align 1

$"?o@D@@2HB" = comdat any

@"?o@D@@2HB" = linkonce_odr dso_local constant i32 9, comdat, align 4

