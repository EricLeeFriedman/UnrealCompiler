target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v16 = alloca i32, align 4
  store i32 0, ptr %v16, align 4
  %t0 = call ptr @"??$escapes@D@@YAPEBDXZ"()
  %t1 = sext i32 1 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i8, ptr %t2, align 1
  %t4 = sext i8 %t3 to i32
  %t5 = sext i8 96 to i32
  %t6 = icmp eq i32 %t4, %t5
  br i1 %t6, label %L1, label %L2
L1:
  %t7 = load i32, ptr %v16, align 4
  %t8 = or i32 %t7, 1
  store i32 %t8, ptr %v16, align 4
  br label %L2
L2:
  %t9 = call ptr @"??$escapes@_W@@YAPEB_WXZ"()
  %t10 = sext i32 0 to i64
  %t11 = mul i64 %t10, 2
  %t12 = getelementptr inbounds i8, ptr %t9, i64 %t11
  %t13 = load i16, ptr %t12, align 2
  %t14 = zext i16 %t13 to i32
  %t15 = zext i16 123 to i32
  %t16 = icmp eq i32 %t14, %t15
  br i1 %t16, label %L3, label %L4
L3:
  %t17 = load i32, ptr %v16, align 4
  %t18 = or i32 %t17, 2
  store i32 %t18, ptr %v16, align 4
  br label %L4
L4:
  %t19 = load i32, ptr %v16, align 4
  ret i32 %t19
}

define linkonce_odr dso_local ptr @"??$escapes@D@@YAPEBDXZ"() comdat {
L0:
  %t0 = load ptr, ptr @"?Chars@?1???$escapes@D@@YAPEBDXZ@4PEBDEB", align 8
  ret ptr %t0
}

$"??$escapes@D@@YAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"??$escapes@_W@@YAPEB_WXZ"() comdat {
L0:
  %t0 = load ptr, ptr @"?Chars@?1???$escapes@_W@@YAPEB_WXZ@4PEB_WEB", align 8
  ret ptr %t0
}

$"??$escapes@_W@@YAPEB_WXZ" = comdat any

@.str.0 = private unnamed_addr constant [3 x i8] c"{`\00", align 1

@.str.1 = private unnamed_addr constant [3 x i16] [i16 123, i16 96, i16 0], align 2

$"?Chars@?1???$escapes@D@@YAPEBDXZ@4PEBDEB" = comdat any

@"?Chars@?1???$escapes@D@@YAPEBDXZ@4PEBDEB" = linkonce_odr dso_local global <{ ptr }> <{ ptr @.str.0 }>, comdat, align 8

$"?Chars@?1???$escapes@_W@@YAPEB_WXZ@4PEB_WEB" = comdat any

@"?Chars@?1???$escapes@_W@@YAPEB_WXZ@4PEB_WEB" = linkonce_odr dso_local global <{ ptr }> <{ ptr @.str.1 }>, comdat, align 8

