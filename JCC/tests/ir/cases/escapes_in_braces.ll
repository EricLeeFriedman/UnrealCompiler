target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?hex@@3DA" = dso_local global i8 65, align 1

@"?octal@@3DA" = dso_local global i8 66, align 1

@"?wide@@3_WA" = dso_local global i16 937, align 2

@"?narrow@@3PADA" = dso_local global [8 x i8] c"ABz\F0\9F\A4\A1\00", align 1

@"?wides@@3PEB_WEB" = dso_local global <{ ptr }> <{ ptr @.str.1 }>, align 8

@"?utf8@@3PEB_QEB" = dso_local global <{ ptr }> <{ ptr @.str.2 }>, align 8

@"?utf16@@3PEB_SEB" = dso_local global <{ ptr }> <{ ptr @.str.3 }>, align 8

@"?utf32@@3PEB_UEB" = dso_local global <{ ptr }> <{ ptr @.str.4 }>, align 8

@"?format@@3PEB_WEB" = dso_local global <{ ptr }> <{ ptr @.str.5 }>, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?format@@3PEB_WEB", align 8
  %t1 = sext i32 13 to i64
  %t2 = mul i64 %t1, 2
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i16, ptr %t3, align 2
  %t5 = load ptr, ptr @"?format@@3PEB_WEB", align 8
  %t6 = sext i32 14 to i64
  %t7 = mul i64 %t6, 2
  %t8 = getelementptr inbounds i8, ptr %t5, i64 %t7
  %t9 = load i16, ptr %t8, align 2
  %t10 = zext i16 %t4 to i32
  %t11 = zext i16 %t9 to i32
  %t12 = add nsw i32 %t10, %t11
  %t13 = sext i32 0 to i64
  %t14 = getelementptr inbounds i8, ptr @"?narrow@@3PADA", i64 %t13
  %t15 = load i8, ptr %t14, align 1
  %t16 = sext i8 %t15 to i32
  %t17 = add nsw i32 %t12, %t16
  %t18 = sext i32 3 to i64
  %t19 = getelementptr inbounds i8, ptr @"?narrow@@3PADA", i64 %t18
  %t20 = load i8, ptr %t19, align 1
  %t21 = sext i8 %t20 to i32
  %t22 = mul nsw i32 %t21, 100
  %t23 = add nsw i32 %t17, %t22
  %t24 = load i8, ptr @"?hex@@3DA", align 1
  %t25 = sext i8 %t24 to i32
  %t26 = sext i8 65 to i32
  %t27 = icmp eq i32 %t25, %t26
  %t28 = zext i1 %t27 to i32
  %t29 = mul nsw i32 %t28, 7
  %t30 = add nsw i32 %t23, %t29
  %t31 = load i8, ptr @"?octal@@3DA", align 1
  %t32 = sext i8 %t31 to i32
  %t33 = sext i8 66 to i32
  %t34 = icmp eq i32 %t32, %t33
  %t35 = zext i1 %t34 to i32
  %t36 = mul nsw i32 %t35, 11
  %t37 = add nsw i32 %t30, %t36
  %t38 = load i16, ptr @"?wide@@3_WA", align 2
  %t39 = zext i16 %t38 to i32
  %t40 = icmp eq i32 %t39, 937
  %t41 = zext i1 %t40 to i32
  %t42 = mul nsw i32 %t41, 13
  %t43 = add nsw i32 %t37, %t42
  %t44 = load ptr, ptr @"?utf16@@3PEB_SEB", align 8
  %t45 = sext i32 2 to i64
  %t46 = mul i64 %t45, 2
  %t47 = getelementptr inbounds i8, ptr %t44, i64 %t46
  %t48 = load i16, ptr %t47, align 2
  %t49 = zext i16 %t48 to i32
  %t50 = srem i32 %t49, 100
  %t51 = add nsw i32 %t43, %t50
  ret i32 %t51
}

@.str.0 = private unnamed_addr constant [8 x i8] c"ABz\F0\9F\A4\A1\00", align 1

@.str.1 = private unnamed_addr constant [4 x i16] [i16 55358, i16 56609, i16 9786, i16 0], align 2

@.str.2 = private unnamed_addr constant [3 x i8] c"\C3\A9\00", align 1

@.str.3 = private unnamed_addr constant [4 x i16] [i16 55358, i16 56609, i16 65535, i16 0], align 2

@.str.4 = private unnamed_addr constant [2 x i32] [i32 129313, i32 0], align 4

@.str.5 = private unnamed_addr constant [20 x i16] [i16 123, i16 48, i16 125, i16 32, i16 66, i16 111, i16 100, i16 105, i16 101, i16 115, i16 123, i16 49, i16 125, i16 10, i16 123, i16 50, i16 125, i16 0, i16 123, i16 0], align 2

