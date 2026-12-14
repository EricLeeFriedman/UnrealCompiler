target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"tentative" = dso_local global i32 4, align 4

define dso_local i32 @"run"() {
L0:
  %v35 = alloca i32, align 4
  %v36 = alloca i32, align 4
  %v37 = alloca i32, align 4
  %v38 = alloca i32, align 4
  %v39 = alloca i32, align 4
  %v40 = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  %v42 = alloca i32, align 4
  %v43 = alloca [4 x i8], align 4
  %v44 = alloca i8, align 1
  %v45 = alloca i8, align 1
  %v46 = alloca i32, align 4
  %v47 = alloca ptr, align 8
  %v48 = alloca i32, align 4
  %v49 = alloca i32, align 4
  store i32 2, ptr %v35, align 4
  store i32 3, ptr %v36, align 4
  store i32 4, ptr %v37, align 4
  store i32 5, ptr %v38, align 4
  %t0 = load i32, ptr %v35, align 4
  %t1 = load i32, ptr %v36, align 4
  %t2 = mul nsw i32 %t1, 2
  %t3 = add nsw i32 %t0, %t2
  %t4 = load i32, ptr %v37, align 4
  %t5 = mul nsw i32 %t4, 3
  %t6 = add nsw i32 %t3, %t5
  %t7 = load i32, ptr %v38, align 4
  %t8 = mul nsw i32 %t7, 4
  %t9 = add nsw i32 %t6, %t8
  store i32 %t9, ptr %v39, align 4
  store ptr %v39, ptr %v40, align 8
  %t10 = load ptr, ptr %v40, align 8
  store ptr %t10, ptr %v41, align 8
  %t11 = load ptr, ptr %v41, align 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t12, 1
  store i32 %t13, ptr %t11, align 4
  store i32 6, ptr %v42, align 4
  %t14 = load i32, ptr %v39, align 4
  %t15 = mul nsw i32 %t14, 31
  %t16 = load i32, ptr %v42, align 4
  %t17 = add nsw i32 %t15, %t16
  %t18 = add nsw i32 %t17, 6
  %t19 = trunc i64 4 to i32
  %t20 = add nsw i32 %t18, %t19
  store i32 %t20, ptr %v39, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v43, i8 0, i64 4, i1 false)
  store i32 7, ptr %v43, align 4
  %t21 = load i32, ptr %v39, align 4
  %t22 = mul nsw i32 %t21, 31
  %t23 = load i32, ptr %v43, align 4
  %t24 = add nsw i32 %t22, %t23
  %t25 = add nsw i32 %t24, 4
  store i32 %t25, ptr %v39, align 4
  %t26 = load i32, ptr %v39, align 4
  %t27 = mul nsw i32 %t26, 31
  %t28 = trunc i64 4 to i32
  %t29 = add nsw i32 %t27, %t28
  %t30 = add nsw i32 %t29, 97
  store i32 %t30, ptr %v39, align 4
  %t31 = trunc i32 4294967295 to i8
  store i8 %t31, ptr %v44, align 1
  %t32 = load i32, ptr %v39, align 4
  %t33 = mul nsw i32 %t32, 31
  %t34 = load i8, ptr %v44, align 1
  %t35 = sext i8 %t34 to i32
  %t36 = icmp eq i32 %t35, 4294967295
  %t37 = zext i1 %t36 to i32
  %t38 = add nsw i32 %t33, %t37
  %t39 = load i8, ptr %v44, align 1
  %t40 = sext i8 %t39 to i32
  %t41 = add nsw i32 %t38, %t40
  store i32 %t41, ptr %v39, align 4
  %t42 = icmp ne i32 5, 0
  %t43 = zext i1 %t42 to i8
  store i8 %t43, ptr %v45, align 1
  %t44 = load i32, ptr %v39, align 4
  %t45 = mul nsw i32 %t44, 31
  %t46 = load i8, ptr %v45, align 1
  %t47 = trunc i8 %t46 to i1
  %t48 = zext i1 %t47 to i32
  %t49 = add nsw i32 %t45, %t48
  %t50 = trunc i64 1 to i32
  %t51 = add nsw i32 %t49, %t50
  store i32 %t51, ptr %v39, align 4
  store i32 9, ptr %v46, align 4
  store ptr %v46, ptr %v47, align 8
  %t52 = load i32, ptr %v39, align 4
  %t53 = mul nsw i32 %t52, 31
  %t54 = load ptr, ptr %v47, align 8
  %t55 = load i32, ptr %t54, align 4
  %t56 = add nsw i32 %t53, %t55
  store i32 %t56, ptr %v39, align 4
  %t57 = load i32, ptr %v39, align 4
  %t58 = mul nsw i32 %t57, 31
  %t59 = call i32 @"counter"()
  %t60 = add nsw i32 %t58, %t59
  %t61 = call i32 @"counter"()
  %t62 = add nsw i32 %t60, %t61
  %t63 = call i32 @"counter"()
  %t64 = add nsw i32 %t62, %t63
  %t65 = load i32, ptr @"tentative", align 4
  %t66 = add nsw i32 %t64, %t65
  store i32 %t66, ptr %v39, align 4
  store i32 0, ptr %v48, align 4
  store i32 12, ptr %v49, align 4
  %t67 = load i32, ptr %v39, align 4
  %t68 = mul nsw i32 %t67, 31
  %t69 = call i32 @"copy"(ptr %v48, ptr %v49)
  %t70 = add nsw i32 %t68, %t69
  store i32 %t70, ptr %v39, align 4
  %t71 = load i32, ptr %v39, align 4
  ret i32 %t71
}

define internal i32 @"counter"() {
L0:
  %t0 = load i32, ptr @"static.30.0", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"static.30.0", align 4
  ret i32 %t0
}

define internal i32 @"copy"(ptr %a0, ptr %a1) {
L0:
  %v31 = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  store ptr %a1, ptr %v32, align 8
  %t0 = load ptr, ptr %v32, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v31, align 8
  store i32 %t1, ptr %t2, align 4
  %t3 = load ptr, ptr %v31, align 8
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

@"static.30.0" = internal global i32 10, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

