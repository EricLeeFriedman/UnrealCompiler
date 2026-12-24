target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?a@@3UB@@A" = dso_local global [32 x i8] c"\FF\FF\FF\FF\FF\00\00\00\FE\FF\FF\FF\01\00\00\00\FD\FF\FF\FF\FF\FF\FF\FF|\00\00\00\00\00\00\00", align 8

@"?b@@3UB@@B" = internal constant [32 x i8] c"\FB\FF\FF\FF\FF\00\00\00\FA\FF\FF\FF\01\00\00\00\F9\FF\FF\FF\FF\FF\FF\FFx\00\00\00\00\00\00\00", align 8

@"?d@@3UD@@A" = dso_local global [16 x i8] c"\FE\FF\FF\FF\FF\00\00\00\FF\FF\FF\FF\FF\FF\00\00", align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v26 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v26, i8 0, i64 16, i1 false)
  %t0 = sub nsw i32 0, 2
  %t1 = sext i32 %t0 to i64
  %t2 = trunc i64 %t1 to i40
  %t3 = load i40, ptr %v26, align 1
  %t4 = and i40 %t3, -1099511627776
  %t5 = and i40 %t2, 1099511627775
  %t6 = shl i40 %t5, 0
  %t7 = or i40 %t4, %t6
  store i40 %t7, ptr %v26, align 1
  %t8 = getelementptr inbounds i8, ptr %v26, i64 8
  %t9 = sub nsw i32 0, 1
  %t10 = sext i32 %t9 to i64
  %t11 = trunc i64 %t10 to i48
  %t12 = load i48, ptr %t8, align 1
  %t13 = and i48 %t12, -281474976710656
  %t14 = and i48 %t11, 281474976710655
  %t15 = shl i48 %t14, 0
  %t16 = or i48 %t13, %t15
  store i48 %t16, ptr %t8, align 1
  %t17 = load i40, ptr @"?a@@3UB@@A", align 1
  %t18 = sext i40 %t17 to i64
  %t19 = getelementptr inbounds i8, ptr @"?a@@3UB@@A", i64 8
  %t20 = load i40, ptr %t19, align 1
  %t21 = trunc i40 %t20 to i33
  %t22 = sext i33 %t21 to i64
  %t23 = sext i32 3 to i64
  %t24 = mul nsw i64 %t22, %t23
  %t25 = add nsw i64 %t18, %t24
  %t26 = getelementptr inbounds i8, ptr @"?a@@3UB@@A", i64 16
  %t27 = load i64, ptr %t26, align 1
  %t28 = sext i32 5 to i64
  %t29 = mul nsw i64 %t27, %t28
  %t30 = add nsw i64 %t25, %t29
  %t31 = getelementptr inbounds i8, ptr @"?a@@3UB@@A", i64 24
  %t32 = load i8, ptr %t31, align 1
  %t33 = trunc i8 %t32 to i7
  %t34 = sext i7 %t33 to i32
  %t35 = mul nsw i32 %t34, 7
  %t36 = sext i32 %t35 to i64
  %t37 = add nsw i64 %t30, %t36
  %t38 = load i40, ptr @"?b@@3UB@@B", align 1
  %t39 = sext i40 %t38 to i64
  %t40 = sext i32 11 to i64
  %t41 = mul nsw i64 %t39, %t40
  %t42 = add nsw i64 %t37, %t41
  %t43 = getelementptr inbounds i8, ptr @"?b@@3UB@@B", i64 8
  %t44 = load i40, ptr %t43, align 1
  %t45 = trunc i40 %t44 to i33
  %t46 = sext i33 %t45 to i64
  %t47 = sext i32 13 to i64
  %t48 = mul nsw i64 %t46, %t47
  %t49 = add nsw i64 %t42, %t48
  %t50 = load i40, ptr @"static.25.0", align 1
  %t51 = sext i40 %t50 to i64
  %t52 = sext i32 17 to i64
  %t53 = mul nsw i64 %t51, %t52
  %t54 = add nsw i64 %t49, %t53
  %t55 = getelementptr inbounds i8, ptr @"static.25.0", i64 8
  %t56 = load i40, ptr %t55, align 1
  %t57 = trunc i40 %t56 to i33
  %t58 = sext i33 %t57 to i64
  %t59 = sext i32 19 to i64
  %t60 = mul nsw i64 %t58, %t59
  %t61 = add nsw i64 %t54, %t60
  %t62 = load i40, ptr @"?d@@3UD@@A", align 1
  %t63 = sext i40 %t62 to i64
  %t64 = sext i32 23 to i64
  %t65 = mul nsw i64 %t63, %t64
  %t66 = add nsw i64 %t61, %t65
  %t67 = load i40, ptr %v26, align 1
  %t68 = sext i40 %t67 to i64
  %t69 = sext i32 29 to i64
  %t70 = mul nsw i64 %t68, %t69
  %t71 = add nsw i64 %t66, %t70
  %t72 = getelementptr inbounds i8, ptr @"?d@@3UD@@A", i64 8
  %t73 = load i48, ptr %t72, align 1
  %t74 = zext i48 %t73 to i64
  %t75 = sext i32 40 to i64
  %t76 = lshr i64 %t74, %t75
  %t77 = add i64 %t71, %t76
  %t78 = trunc i64 %t77 to i32
  ret i32 %t78
}

@"static.25.0" = internal global [32 x i8] c"\F7\FF\FF\FF\FF\00\00\00\F6\FF\FF\FF\01\00\00\00\F5\FF\FF\FF\FF\FF\FF\FFt\00\00\00\00\00\00\00", align 8

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

