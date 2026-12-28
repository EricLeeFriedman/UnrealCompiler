target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?ga@@3UA@@A" = dso_local global [4 x i8] c"\01\00\00\00", align 4

@"?gb@@3UB@@A" = dso_local global [8 x i8] c"\01\00\00\00\02\00\00\00", align 4

@"?gc@@3UC@@A" = dso_local global [12 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00", align 4

@"?gi@@3HA" = dso_local global i32 0, align 4

define dso_local ptr @"?h@@YAPEAXPEAX@Z"(ptr %a0) {
L0:
  %v41 = alloca ptr, align 8
  store ptr %a0, ptr %v41, align 8
  %t0 = load ptr, ptr %v41, align 8
  ret ptr %t0
}

define dso_local ptr @"?k@@YAPEBXPEBX@Z"(ptr %a0) {
L0:
  %v43 = alloca ptr, align 8
  store ptr %a0, ptr %v43, align 8
  %t0 = load ptr, ptr %v43, align 8
  ret ptr %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v46 = alloca [1 x i8], align 1
  %v47 = alloca [1 x i8], align 1
  %v48 = alloca [1 x i8], align 1
  %v49 = alloca i32, align 4
  %v50 = alloca ptr, align 8
  %v51 = alloca ptr, align 8
  %v52 = alloca ptr, align 8
  store i32 0, ptr %v49, align 4
  %t0 = call ptr @"??BE1@@QEAAPEAUA@@XZ"(ptr %v46)
  store ptr %t0, ptr %v50, align 8
  %t1 = load i32, ptr %v49, align 4
  %t2 = mul nsw i32 %t1, 3
  %t3 = load ptr, ptr %v50, align 8
  %t4 = icmp eq ptr %t3, @"?ga@@3UA@@A"
  %t5 = zext i1 %t4 to i32
  %t6 = add nsw i32 %t2, %t5
  %t7 = load ptr, ptr %v50, align 8
  %t8 = icmp eq ptr %t7, @"?gb@@3UB@@A"
  %t9 = zext i1 %t8 to i32
  %t10 = mul nsw i32 2, %t9
  %t11 = add nsw i32 %t6, %t10
  store i32 %t11, ptr %v49, align 4
  %t12 = call ptr @"??BE2@@QEAAPEAUB@@XZ"(ptr %v47)
  store ptr %t12, ptr %v50, align 8
  %t13 = load i32, ptr %v49, align 4
  %t14 = mul nsw i32 %t13, 3
  %t15 = load ptr, ptr %v50, align 8
  %t16 = icmp eq ptr %t15, @"?gb@@3UB@@A"
  %t17 = zext i1 %t16 to i32
  %t18 = add nsw i32 %t14, %t17
  %t19 = load ptr, ptr %v50, align 8
  %t20 = icmp eq ptr %t19, @"?gc@@3UC@@A"
  %t21 = zext i1 %t20 to i32
  %t22 = mul nsw i32 2, %t21
  %t23 = add nsw i32 %t18, %t22
  store i32 %t23, ptr %v49, align 4
  %t24 = call ptr @"??BE3@@QEAAPEAUA@@XZ"(ptr %v48)
  store ptr %t24, ptr %v50, align 8
  %t25 = load i32, ptr %v49, align 4
  %t26 = mul nsw i32 %t25, 3
  %t27 = load ptr, ptr %v50, align 8
  %t28 = icmp eq ptr %t27, @"?ga@@3UA@@A"
  %t29 = zext i1 %t28 to i32
  %t30 = add nsw i32 %t26, %t29
  %t31 = load ptr, ptr %v50, align 8
  %t32 = icmp eq ptr %t31, @"?gb@@3UB@@A"
  %t33 = zext i1 %t32 to i32
  %t34 = mul nsw i32 2, %t33
  %t35 = add nsw i32 %t30, %t34
  store i32 %t35, ptr %v49, align 4
  %t36 = call ptr @"??BE3@@QEAAPEAUA@@XZ"(ptr %v48)
  %t37 = call ptr @"?h@@YAPEAXPEAX@Z"(ptr %t36)
  store ptr %t37, ptr %v50, align 8
  %t38 = load i32, ptr %v49, align 4
  %t39 = mul nsw i32 %t38, 3
  %t40 = load ptr, ptr %v50, align 8
  %t41 = icmp eq ptr %t40, @"?ga@@3UA@@A"
  %t42 = zext i1 %t41 to i32
  %t43 = add nsw i32 %t39, %t42
  %t44 = load ptr, ptr %v50, align 8
  %t45 = icmp eq ptr %t44, @"?gb@@3UB@@A"
  %t46 = zext i1 %t45 to i32
  %t47 = mul nsw i32 2, %t46
  %t48 = add nsw i32 %t43, %t47
  store i32 %t48, ptr %v49, align 4
  %t49 = call ptr @"??BE2@@QEAAPEAUB@@XZ"(ptr %v47)
  %t50 = call ptr @"?k@@YAPEBXPEBX@Z"(ptr %t49)
  store ptr %t50, ptr %v51, align 8
  %t51 = load i32, ptr %v49, align 4
  %t52 = mul nsw i32 %t51, 3
  %t53 = load ptr, ptr %v51, align 8
  %t54 = icmp eq ptr %t53, @"?gb@@3UB@@A"
  %t55 = zext i1 %t54 to i32
  %t56 = add nsw i32 %t52, %t55
  %t57 = load ptr, ptr %v51, align 8
  %t58 = icmp eq ptr %t57, @"?gc@@3UC@@A"
  %t59 = zext i1 %t58 to i32
  %t60 = mul nsw i32 2, %t59
  %t61 = add nsw i32 %t56, %t60
  store i32 %t61, ptr %v49, align 4
  %t62 = call ptr @"??BE1@@QEAAPEAUA@@XZ"(ptr %v46)
  store ptr %t62, ptr %v51, align 8
  %t63 = load i32, ptr %v49, align 4
  %t64 = mul nsw i32 %t63, 3
  %t65 = load ptr, ptr %v51, align 8
  %t66 = icmp eq ptr %t65, @"?ga@@3UA@@A"
  %t67 = zext i1 %t66 to i32
  %t68 = add nsw i32 %t64, %t67
  store i32 %t68, ptr %v49, align 4
  %t69 = call ptr @"??BE2@@QEAAPEAUB@@XZ"(ptr %v47)
  store ptr %t69, ptr %v52, align 8
  %t70 = load i32, ptr %v49, align 4
  %t71 = mul nsw i32 %t70, 3
  %t72 = load ptr, ptr %v52, align 8
  %t73 = icmp eq ptr %t72, @"?gb@@3UB@@A"
  %t74 = zext i1 %t73 to i32
  %t75 = add nsw i32 %t71, %t74
  %t76 = load ptr, ptr %v52, align 8
  %t77 = icmp eq ptr %t76, @"?gc@@3UC@@A"
  %t78 = zext i1 %t77 to i32
  %t79 = mul nsw i32 2, %t78
  %t80 = add nsw i32 %t75, %t79
  store i32 %t80, ptr %v49, align 4
  %t81 = call ptr @"??BE3@@QEAAPEAUA@@XZ"(ptr %v48)
  store ptr %t81, ptr %v52, align 8
  %t82 = load i32, ptr %v49, align 4
  %t83 = mul nsw i32 %t82, 3
  %t84 = load ptr, ptr %v52, align 8
  %t85 = icmp eq ptr %t84, @"?ga@@3UA@@A"
  %t86 = zext i1 %t85 to i32
  %t87 = add nsw i32 %t83, %t86
  store i32 %t87, ptr %v49, align 4
  %t88 = load i32, ptr %v49, align 4
  ret i32 %t88
}

define linkonce_odr dso_local ptr @"??BE1@@QEAAPEAUA@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?ga@@3UA@@A"
}

$"??BE1@@QEAAPEAUA@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??BE2@@QEAAPEAUB@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?gb@@3UB@@A"
}

$"??BE2@@QEAAPEAUB@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??BE3@@QEAAPEAUA@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?ga@@3UA@@A"
}

$"??BE3@@QEAAPEAUA@@XZ" = comdat any

