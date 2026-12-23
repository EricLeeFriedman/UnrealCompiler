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

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = sext i32 0 to i64
  %t1 = getelementptr inbounds i8, ptr @"?narrow@@3PADA", i64 %t0
  %t2 = load i8, ptr %t1, align 1
  %t3 = sext i32 3 to i64
  %t4 = getelementptr inbounds i8, ptr @"?narrow@@3PADA", i64 %t3
  %t5 = load i8, ptr %t4, align 1
  %t6 = sext i8 %t5 to i32
  %t7 = mul nsw i32 %t6, 100
  %t8 = sext i8 %t2 to i32
  %t9 = add nsw i32 %t8, %t7
  %t10 = load i8, ptr @"?hex@@3DA", align 1
  %t11 = sext i8 %t10 to i32
  %t12 = sext i8 65 to i32
  %t13 = icmp eq i32 %t11, %t12
  %t14 = zext i1 %t13 to i32
  %t15 = mul nsw i32 %t14, 7
  %t16 = add nsw i32 %t9, %t15
  %t17 = load i8, ptr @"?octal@@3DA", align 1
  %t18 = sext i8 %t17 to i32
  %t19 = sext i8 66 to i32
  %t20 = icmp eq i32 %t18, %t19
  %t21 = zext i1 %t20 to i32
  %t22 = mul nsw i32 %t21, 11
  %t23 = add nsw i32 %t16, %t22
  %t24 = load i16, ptr @"?wide@@3_WA", align 2
  %t25 = zext i16 %t24 to i32
  %t26 = icmp eq i32 %t25, 937
  %t27 = zext i1 %t26 to i32
  %t28 = mul nsw i32 %t27, 13
  %t29 = add nsw i32 %t23, %t28
  %t30 = load ptr, ptr @"?utf16@@3PEB_SEB", align 8
  %t31 = sext i32 2 to i64
  %t32 = mul i64 %t31, 2
  %t33 = getelementptr inbounds i8, ptr %t30, i64 %t32
  %t34 = load i16, ptr %t33, align 2
  %t35 = zext i16 %t34 to i32
  %t36 = srem i32 %t35, 100
  %t37 = add nsw i32 %t29, %t36
  ret i32 %t37
}

@.str.0 = private unnamed_addr constant [8 x i8] c"ABz\F0\9F\A4\A1\00", align 1

@.str.1 = private unnamed_addr constant [4 x i16] [i16 55358, i16 56609, i16 9786, i16 0], align 2

@.str.2 = private unnamed_addr constant [3 x i8] c"\C3\A9\00", align 1

@.str.3 = private unnamed_addr constant [4 x i16] [i16 55358, i16 56609, i16 65535, i16 0], align 2

@.str.4 = private unnamed_addr constant [2 x i32] [i32 129313, i32 0], align 4

