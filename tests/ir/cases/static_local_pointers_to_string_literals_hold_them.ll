target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?G@@3PEB_WEB" = dso_local global <{ ptr }> <{ ptr @.str.0 }>, align 8

define dso_local ptr @"?Conv@@YAPEB_WH@Z"(i32 %a0) {
L0:
  %v16 = alloca i32, align 4
  store i32 %a0, ptr %v16, align 4
  %t0 = load i32, ptr %v16, align 4
  %t1 = icmp eq i32 %t0, 1
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  %t2 = load i32, ptr %v16, align 4
  %t3 = icmp eq i32 %t2, 0
  br i1 %t3, label %L4, label %L5
L4:
  br label %L6
L5:
  %t4 = load i32, ptr %v16, align 4
  %t5 = icmp eq i32 %t4, 2
  br i1 %t5, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t6 = phi ptr [ @"static.21.0", %L7 ], [ @"static.20.0", %L8 ]
  br label %L6
L6:
  %t7 = phi ptr [ @"static.19.0", %L4 ], [ %t6, %L9 ]
  br label %L3
L3:
  %t8 = phi ptr [ @"static.18.0", %L1 ], [ %t7, %L6 ]
  %t9 = load ptr, ptr %t8, align 8
  ret ptr %t9
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call ptr @"?Conv@@YAPEB_WH@Z"(i32 1)
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 2
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i16, ptr %t3, align 2
  %t5 = zext i16 %t4 to i32
  %t6 = zext i16 49 to i32
  %t7 = icmp eq i32 %t5, %t6
  %t8 = call ptr @"?Conv@@YAPEB_WH@Z"(i32 0)
  %t9 = sext i32 0 to i64
  %t10 = mul i64 %t9, 2
  %t11 = getelementptr inbounds i8, ptr %t8, i64 %t10
  %t12 = load i16, ptr %t11, align 2
  %t13 = zext i16 %t12 to i32
  %t14 = zext i16 48 to i32
  %t15 = icmp eq i32 %t13, %t14
  %t16 = zext i1 %t15 to i32
  %t17 = mul nsw i32 %t16, 2
  %t18 = zext i1 %t7 to i32
  %t19 = add nsw i32 %t18, %t17
  %t20 = call ptr @"?Conv@@YAPEB_WH@Z"(i32 3)
  %t21 = icmp eq ptr %t20, null
  %t22 = zext i1 %t21 to i32
  %t23 = mul nsw i32 %t22, 4
  %t24 = add nsw i32 %t19, %t23
  %t25 = call ptr @"?Conv@@YAPEB_WH@Z"(i32 2)
  %t26 = sext i32 0 to i64
  %t27 = mul i64 %t26, 2
  %t28 = getelementptr inbounds i8, ptr %t25, i64 %t27
  %t29 = load i16, ptr %t28, align 2
  %t30 = zext i16 %t29 to i32
  %t31 = zext i16 52 to i32
  %t32 = icmp eq i32 %t30, %t31
  %t33 = zext i1 %t32 to i32
  %t34 = mul nsw i32 %t33, 8
  %t35 = add nsw i32 %t24, %t34
  %t36 = load ptr, ptr @"?G@@3PEB_WEB", align 8
  %t37 = sext i32 0 to i64
  %t38 = mul i64 %t37, 2
  %t39 = getelementptr inbounds i8, ptr %t36, i64 %t38
  %t40 = load i16, ptr %t39, align 2
  %t41 = zext i16 %t40 to i32
  %t42 = zext i16 49 to i32
  %t43 = icmp eq i32 %t41, %t42
  %t44 = zext i1 %t43 to i32
  %t45 = mul nsw i32 %t44, 16
  %t46 = add nsw i32 %t35, %t45
  %t47 = load ptr, ptr @"?S@C@@2PEB_WEB", align 8
  %t48 = sext i32 0 to i64
  %t49 = mul i64 %t48, 2
  %t50 = getelementptr inbounds i8, ptr %t47, i64 %t49
  %t51 = load i16, ptr %t50, align 2
  %t52 = zext i16 %t51 to i32
  %t53 = zext i16 50 to i32
  %t54 = icmp eq i32 %t52, %t53
  %t55 = zext i1 %t54 to i32
  %t56 = mul nsw i32 %t55, 32
  %t57 = add nsw i32 %t46, %t56
  %t58 = sext i32 0 to i64
  %t59 = mul i64 %t58, 2
  %t60 = getelementptr inbounds i8, ptr @.str.5, i64 %t59
  %t61 = load i16, ptr %t60, align 2
  %t62 = zext i16 %t61 to i32
  %t63 = zext i16 51 to i32
  %t64 = icmp eq i32 %t62, %t63
  %t65 = zext i1 %t64 to i32
  %t66 = mul nsw i32 %t65, 64
  %t67 = add nsw i32 %t57, %t66
  ret i32 %t67
}

@.str.0 = private unnamed_addr constant [2 x i16] [i16 49, i16 0], align 2

@.str.1 = private unnamed_addr constant [2 x i16] [i16 49, i16 0], align 2

@.str.2 = private unnamed_addr constant [2 x i16] [i16 48, i16 0], align 2

@.str.3 = private unnamed_addr constant [2 x i16] [i16 52, i16 0], align 2

@.str.4 = private unnamed_addr constant [2 x i16] [i16 50, i16 0], align 2

@.str.5 = private unnamed_addr constant [2 x i16] [i16 51, i16 0], align 2

@"static.18.0" = internal global <{ ptr }> <{ ptr @.str.1 }>, align 8

@"static.19.0" = internal global <{ ptr }> <{ ptr @.str.2 }>, align 8

@"static.20.0" = internal global ptr null, align 8

@"static.21.0" = internal constant <{ ptr }> <{ ptr @.str.3 }>, align 8

$"?S@C@@2PEB_WEB" = comdat any

@"?S@C@@2PEB_WEB" = linkonce_odr dso_local global <{ ptr }> <{ ptr @.str.4 }>, comdat, align 8

