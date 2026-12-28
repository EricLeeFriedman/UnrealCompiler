target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Global@@3PEBDEB" = dso_local global <{ ptr }> <{ ptr getelementptr inbounds (i8, ptr @.str.0, i64 2) }>, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v33 = alloca i32, align 4
  store i32 0, ptr %v33, align 4
  %t0 = call ptr @"??$Escapes@D@@YAPEBDXZ"()
  %t1 = sext i32 0 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i8, ptr %t2, align 1
  %t4 = sext i8 %t3 to i32
  %t5 = sext i8 123 to i32
  %t6 = icmp eq i32 %t4, %t5
  br i1 %t6, label %L1, label %L2
L1:
  %t7 = call ptr @"??$Escapes@D@@YAPEBDXZ"()
  %t8 = sext i32 1 to i64
  %t9 = getelementptr inbounds i8, ptr %t7, i64 %t8
  %t10 = load i8, ptr %t9, align 1
  %t11 = sext i8 %t10 to i32
  %t12 = sext i8 96 to i32
  %t13 = icmp eq i32 %t11, %t12
  br label %L2
L2:
  %t14 = phi i1 [ false, %L0 ], [ %t13, %L1 ]
  br i1 %t14, label %L3, label %L4
L3:
  %t15 = call ptr @"??$Escapes@D@@YAPEBDXZ"()
  %t16 = call ptr @"??$Escapes@D@@YAPEBDXZ"()
  %t17 = icmp eq ptr %t15, %t16
  br label %L4
L4:
  %t18 = phi i1 [ false, %L2 ], [ %t17, %L3 ]
  br i1 %t18, label %L5, label %L6
L5:
  %t19 = load i32, ptr %v33, align 4
  %t20 = or i32 %t19, 1
  store i32 %t20, ptr %v33, align 4
  br label %L6
L6:
  %t21 = call ptr @"??$Escapes@_W@@YAPEB_WXZ"()
  %t22 = sext i32 1 to i64
  %t23 = mul i64 %t22, 2
  %t24 = getelementptr inbounds i8, ptr %t21, i64 %t23
  %t25 = load i16, ptr %t24, align 2
  %t26 = zext i16 %t25 to i32
  %t27 = zext i16 96 to i32
  %t28 = icmp eq i32 %t26, %t27
  br i1 %t28, label %L7, label %L8
L7:
  %t29 = load i32, ptr %v33, align 4
  %t30 = or i32 %t29, 2
  store i32 %t30, ptr %v33, align 4
  br label %L8
L8:
  %t31 = load ptr, ptr @"?Global@@3PEBDEB", align 8
  %t32 = sext i32 0 to i64
  %t33 = getelementptr inbounds i8, ptr %t31, i64 %t32
  %t34 = load i8, ptr %t33, align 1
  %t35 = sext i8 %t34 to i32
  %t36 = sext i8 108 to i32
  %t37 = icmp eq i32 %t35, %t36
  br i1 %t37, label %L9, label %L10
L9:
  %t38 = load ptr, ptr @"?Global@@3PEBDEB", align 8
  %t39 = sext i32 2 to i64
  %t40 = getelementptr inbounds i8, ptr %t38, i64 %t39
  %t41 = load i8, ptr %t40, align 1
  %t42 = sext i8 %t41 to i32
  %t43 = sext i8 111 to i32
  %t44 = icmp eq i32 %t42, %t43
  br label %L10
L10:
  %t45 = phi i1 [ false, %L8 ], [ %t44, %L9 ]
  br i1 %t45, label %L11, label %L12
L11:
  %t46 = load i32, ptr %v33, align 4
  %t47 = or i32 %t46, 4
  store i32 %t47, ptr %v33, align 4
  br label %L12
L12:
  %t48 = load i32, ptr %v33, align 4
  ret i32 %t48
}

define linkonce_odr dso_local ptr @"??$Escapes@D@@YAPEBDXZ"() comdat {
L0:
  %t0 = load ptr, ptr @"?V@?1???$Escapes@D@@YAPEBDXZ@4PEBDEB", align 8
  ret ptr %t0
}

$"??$Escapes@D@@YAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"??$Escapes@_W@@YAPEB_WXZ"() comdat {
L0:
  %t0 = load ptr, ptr @"?V@?1???$Escapes@_W@@YAPEB_WXZ@4PEB_WEB", align 8
  ret ptr %t0
}

$"??$Escapes@_W@@YAPEB_WXZ" = comdat any

@.str.0 = private unnamed_addr constant [6 x i8] c"hello\00", align 1

@.str.1 = private unnamed_addr constant [3 x i8] c"{`\00", align 1

@.str.2 = private unnamed_addr constant [3 x i16] [i16 123, i16 96, i16 0], align 2

$"?V@?1???$Escapes@D@@YAPEBDXZ@4PEBDEB" = comdat any

@"?V@?1???$Escapes@D@@YAPEBDXZ@4PEBDEB" = linkonce_odr dso_local global <{ ptr }> <{ ptr @.str.1 }>, comdat, align 8

$"?V@?1???$Escapes@_W@@YAPEB_WXZ@4PEB_WEB" = comdat any

@"?V@?1???$Escapes@_W@@YAPEB_WXZ@4PEB_WEB" = linkonce_odr dso_local global <{ ptr }> <{ ptr @.str.2 }>, comdat, align 8

