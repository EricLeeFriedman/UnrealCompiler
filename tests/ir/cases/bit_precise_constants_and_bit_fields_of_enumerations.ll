target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?arr@@3PAHA" = dso_local global [11 x i32] zeroinitializer, align 4

define dso_local i32 @"?which@@YAHH@Z"(i32 %a0) {
L0:
  %v25 = alloca i32, align 4
  store i32 %a0, ptr %v25, align 4
  ret i32 1
}

define dso_local i32 @"?which@@YAH_J@Z"(i64 %a0) {
L0:
  %v27 = alloca i64, align 8
  store i64 %a0, ptr %v27, align 8
  ret i32 2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [2 x i8], align 2
  %v30 = alloca [8 x i8], align 8
  %v31 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v30, i8 0, i64 8, i1 false)
  %t0 = trunc i64 1 to i8
  %t1 = load i8, ptr %v30, align 1
  %t2 = and i8 %t1, -8
  %t3 = and i8 %t0, 7
  %t4 = shl i8 %t3, 0
  %t5 = or i8 %t2, %t4
  store i8 %t5, ptr %v30, align 1
  %t6 = sext i32 2 to i64
  %t7 = trunc i64 %t6 to i8
  %t8 = load i8, ptr %v30, align 1
  %t9 = and i8 %t8, -57
  %t10 = and i8 %t7, 7
  %t11 = shl i8 %t10, 3
  %t12 = or i8 %t9, %t11
  store i8 %t12, ptr %v30, align 1
  %t13 = zext i5 8 to i32
  %t14 = mul nsw i32 %t13, 100
  %t15 = sext i12 10 to i32
  %t16 = add nsw i32 %t15, %t14
  %t17 = trunc i32 100 to i6
  %t18 = sext i6 %t17 to i32
  %t19 = add nsw i32 %t16, %t18
  %t20 = call i32 @"?local@@YAHXZ"()
  %t21 = add nsw i32 %t19, %t20
  call void @llvm.memset.p0.i64(ptr align 2 %m0, i8 0, i64 2, i1 false)
  %t22 = trunc i32 10 to i12
  store i12 %t22, ptr %m0, align 2
  %t23 = load i12, ptr %m0, align 2
  %t24 = sext i12 %t23 to i32
  %t25 = add nsw i32 %t21, %t24
  %t26 = sext i32 %t25 to i64
  %t27 = add i64 %t26, 44
  %t28 = trunc i64 %t27 to i32
  store i32 %t28, ptr %v31, align 4
  %t29 = load i32, ptr %v31, align 4
  %t30 = mul nsw i32 %t29, 10
  %t31 = load i8, ptr %v30, align 1
  %t32 = trunc i8 %t31 to i3
  %t33 = sext i3 %t32 to i64
  %t34 = call i32 @"?which@@YAH_J@Z"(i64 %t33)
  %t35 = add nsw i32 %t30, %t34
  store i32 %t35, ptr %v31, align 4
  %t36 = load i32, ptr %v31, align 4
  %t37 = mul nsw i32 %t36, 10
  %t38 = load i8, ptr %v30, align 1
  %t39 = trunc i8 %t38 to i3
  %t40 = sext i3 %t39 to i64
  %t41 = sext i32 1 to i64
  %t42 = add nsw i64 %t40, %t41
  %t43 = call i32 @"?which@@YAH_J@Z"(i64 %t42)
  %t44 = add nsw i32 %t37, %t43
  store i32 %t44, ptr %v31, align 4
  %t45 = load i32, ptr %v31, align 4
  %t46 = mul nsw i32 %t45, 10
  br i1 true, label %L1, label %L2
L1:
  %t47 = load i8, ptr %v30, align 1
  %t48 = trunc i8 %t47 to i3
  %t49 = sext i3 %t48 to i64
  br label %L3
L2:
  %t50 = sext i32 0 to i64
  br label %L3
L3:
  %t51 = phi i64 [ %t49, %L1 ], [ %t50, %L2 ]
  %t52 = call i32 @"?which@@YAH_J@Z"(i64 %t51)
  %t53 = add nsw i32 %t46, %t52
  store i32 %t53, ptr %v31, align 4
  %t54 = load i32, ptr %v31, align 4
  %t55 = mul nsw i32 %t54, 10
  %t56 = load i8, ptr %v30, align 1
  %t57 = lshr i8 %t56, 3
  %t58 = trunc i8 %t57 to i3
  %t59 = sext i3 %t58 to i32
  %t60 = call i32 @"?which@@YAHH@Z"(i32 %t59)
  %t61 = add nsw i32 %t55, %t60
  store i32 %t61, ptr %v31, align 4
  %t62 = load i32, ptr %v31, align 4
  ret i32 %t62
}

define linkonce_odr dso_local i32 @"?local@@YAHXZ"() comdat {
L0:
  %v14 = alloca i12, align 2
  %t0 = trunc i32 10 to i12
  store i12 %t0, ptr %v14, align 2
  %t1 = load i12, ptr %v14, align 2
  %t2 = sext i12 %t1 to i32
  ret i32 %t2
}

$"?local@@YAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

