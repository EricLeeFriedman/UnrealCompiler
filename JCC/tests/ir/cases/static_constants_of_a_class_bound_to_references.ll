target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?take@@YAHAEBH@Z"(ptr %a0) {
L0:
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %v25, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local ptr @"?addr@@YAPEBHAEBH@Z"(ptr %a0) {
L0:
  %v27 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %v27, align 8
  ret ptr %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v35 = alloca i32, align 4
  %v36 = alloca i8, align 1
  %v37 = alloca [8 x i8], align 8
  %v38 = alloca ptr, align 8
  store i32 0, ptr %v35, align 4
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v36, align 1
  %t1 = load i32, ptr %v35, align 4
  %t2 = mul nsw i32 %t1, 31
  %t3 = call ptr @"?addr@@YAPEBHAEBH@Z"(ptr @"?N@C@@2HB")
  %t4 = icmp eq ptr %t3, @"?N@C@@2HB"
  %t5 = zext i1 %t4 to i32
  %t6 = add nsw i32 %t2, %t5
  store i32 %t6, ptr %v35, align 4
  %t7 = load i32, ptr %v35, align 4
  %t8 = mul nsw i32 %t7, 31
  %t9 = call ptr @"?addr@@YAPEBHAEBH@Z"(ptr @"?M@C@@2HB")
  %t10 = icmp eq ptr %t9, @"?M@C@@2HB"
  %t11 = zext i1 %t10 to i32
  %t12 = add nsw i32 %t8, %t11
  store i32 %t12, ptr %v35, align 4
  %t13 = load i32, ptr %v35, align 4
  %t14 = mul nsw i32 %t13, 31
  %t15 = call i32 @"?take@@YAHAEBH@Z"(ptr @"?N@C@@2HB")
  %t16 = add nsw i32 %t14, %t15
  %t17 = call i32 @"?take@@YAHAEBH@Z"(ptr @"?I@C@@2HB")
  %t18 = add nsw i32 %t16, %t17
  store i32 %t18, ptr %v35, align 4
  %t19 = load i32, ptr %v35, align 4
  %t20 = mul nsw i32 %t19, 31
  %t21 = load i8, ptr %v36, align 1
  %t22 = trunc i8 %t21 to i1
  br i1 %t22, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t23 = phi ptr [ @"?N@C@@2HB", %L1 ], [ @"?M@C@@2HB", %L2 ]
  %t24 = call ptr @"?addr@@YAPEBHAEBH@Z"(ptr %t23)
  %t25 = icmp eq ptr %t24, @"?N@C@@2HB"
  %t26 = zext i1 %t25 to i32
  %t27 = add nsw i32 %t20, %t26
  store i32 %t27, ptr %v35, align 4
  %t28 = load i32, ptr %v35, align 4
  %t29 = mul nsw i32 %t28, 31
  %t30 = call ptr @"?addr@@YAPEBHAEBH@Z"(ptr @"?D@C@@2HB")
  %t31 = icmp eq ptr %t30, @"?D@C@@2HB"
  %t32 = zext i1 %t31 to i32
  %t33 = add nsw i32 %t29, %t32
  store i32 %t33, ptr %v35, align 4
  %t34 = load i32, ptr %v35, align 4
  %t35 = mul nsw i32 %t34, 31
  %t36 = load i8, ptr %v36, align 1
  %t37 = trunc i8 %t36 to i1
  br i1 %t37, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t38 = phi ptr [ @"?n@@3HB", %L4 ], [ @"?m@@3HB", %L5 ]
  %t39 = call ptr @"?addr@@YAPEBHAEBH@Z"(ptr %t38)
  %t40 = icmp eq ptr %t39, @"?n@@3HB"
  %t41 = zext i1 %t40 to i32
  %t42 = add nsw i32 %t35, %t41
  store i32 %t42, ptr %v35, align 4
  %t43 = load i32, ptr %v35, align 4
  %t44 = mul nsw i32 %t43, 31
  %t45 = call ptr @"?addr@@YAPEBHAEBH@Z"(ptr @"?I@C@@2HB")
  %t46 = icmp eq ptr %t45, @"?I@C@@2HB"
  %t47 = zext i1 %t46 to i32
  %t48 = add nsw i32 %t44, %t47
  store i32 %t48, ptr %v35, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v37, i8 0, i64 8, i1 false)
  store ptr @"?M@C@@2HB", ptr %v37, align 8
  %t49 = load i32, ptr %v35, align 4
  %t50 = mul nsw i32 %t49, 31
  %t51 = load ptr, ptr %v37, align 8
  %t52 = icmp eq ptr %t51, @"?M@C@@2HB"
  %t53 = zext i1 %t52 to i32
  %t54 = add nsw i32 %t50, %t53
  store i32 %t54, ptr %v35, align 4
  %t55 = load i8, ptr %v36, align 1
  %t56 = trunc i8 %t55 to i1
  br i1 %t56, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t57 = phi ptr [ @"?N@C@@2HB", %L7 ], [ @"?M@C@@2HB", %L8 ]
  store ptr %t57, ptr %v38, align 8
  %t58 = load i32, ptr %v35, align 4
  %t59 = mul nsw i32 %t58, 31
  %t60 = load ptr, ptr %v38, align 8
  %t61 = icmp eq ptr %t60, @"?N@C@@2HB"
  %t62 = zext i1 %t61 to i32
  %t63 = add nsw i32 %t59, %t62
  store i32 %t63, ptr %v35, align 4
  %t64 = load i32, ptr %v35, align 4
  %t65 = mul nsw i32 %t64, 31
  %t66 = call ptr @"?addr@@YAPEBHAEBH@Z"(ptr @"?K@?$W@H@@2HB")
  %t67 = icmp eq ptr %t66, @"?K@?$W@H@@2HB"
  %t68 = zext i1 %t67 to i32
  %t69 = add nsw i32 %t65, %t68
  store i32 %t69, ptr %v35, align 4
  %t70 = load i32, ptr %v35, align 4
  %t71 = mul nsw i32 %t70, 31
  %t72 = call ptr @"?addr@@YAPEBHAEBH@Z"(ptr @"?L@?$W@H@@2HB")
  %t73 = icmp eq ptr %t72, @"?L@?$W@H@@2HB"
  %t74 = zext i1 %t73 to i32
  %t75 = add nsw i32 %t71, %t74
  store i32 %t75, ptr %v35, align 4
  %t76 = load i32, ptr %v35, align 4
  %t77 = mul nsw i32 %t76, 31
  %t78 = call i32 @"?take@@YAHAEBH@Z"(ptr @"?K@?$W@D@@2HB")
  %t79 = add nsw i32 %t77, %t78
  %t80 = call i32 @"?take@@YAHAEBH@Z"(ptr @"?L@?$W@D@@2HB")
  %t81 = add nsw i32 %t79, %t80
  store i32 %t81, ptr %v35, align 4
  %t82 = load i32, ptr %v35, align 4
  ret i32 %t82
}

$"?N@C@@2HB" = comdat any

@"?N@C@@2HB" = linkonce_odr dso_local constant i32 3, comdat, align 4

$"?M@C@@2HB" = comdat any

@"?M@C@@2HB" = linkonce_odr dso_local constant i32 4, comdat, align 4

$"?I@C@@2HB" = comdat any

@"?I@C@@2HB" = linkonce_odr dso_local constant i32 5, comdat, align 4

$"?D@C@@2HB" = comdat any

@"?D@C@@2HB" = linkonce_odr dso_local constant i32 6, comdat, align 4

@"?n@@3HB" = internal constant [4 x i8] c"\03\00\00\00", align 4

@"?m@@3HB" = internal constant [4 x i8] c"\04\00\00\00", align 4

$"?L@?$W@H@@2HB" = comdat any

@"?L@?$W@H@@2HB" = linkonce_odr dso_local constant [4 x i8] c"\02\00\00\00", comdat, align 4

$"?L@?$W@D@@2HB" = comdat any

@"?L@?$W@D@@2HB" = linkonce_odr dso_local constant [4 x i8] c"\02\00\00\00", comdat, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

$"?K@?$W@H@@2HB" = comdat any

@"?K@?$W@H@@2HB" = linkonce_odr dso_local constant i32 4, comdat, align 4

$"?K@?$W@D@@2HB" = comdat any

@"?K@?$W@D@@2HB" = linkonce_odr dso_local constant i32 1, comdat, align 4

