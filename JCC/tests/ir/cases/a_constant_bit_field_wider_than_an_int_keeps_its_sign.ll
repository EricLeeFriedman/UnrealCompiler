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
  %t2 = load i64, ptr %v26, align 1
  %t3 = and i64 %t2, -1099511627776
  %t4 = and i64 %t1, 1099511627775
  %t5 = shl i64 %t4, 0
  %t6 = or i64 %t3, %t5
  store i64 %t6, ptr %v26, align 1
  %t7 = getelementptr inbounds i8, ptr %v26, i64 8
  %t8 = sub nsw i32 0, 1
  %t9 = sext i32 %t8 to i64
  %t10 = load i64, ptr %t7, align 1
  %t11 = and i64 %t10, -281474976710656
  %t12 = and i64 %t9, 281474976710655
  %t13 = shl i64 %t12, 0
  %t14 = or i64 %t11, %t13
  store i64 %t14, ptr %t7, align 1
  %t15 = load i40, ptr @"?a@@3UB@@A", align 1
  %t16 = sext i40 %t15 to i64
  %t17 = getelementptr inbounds i8, ptr @"?a@@3UB@@A", i64 8
  %t18 = load i40, ptr %t17, align 1
  %t19 = trunc i40 %t18 to i33
  %t20 = sext i33 %t19 to i64
  %t21 = sext i32 3 to i64
  %t22 = mul nsw i64 %t20, %t21
  %t23 = add nsw i64 %t16, %t22
  %t24 = getelementptr inbounds i8, ptr @"?a@@3UB@@A", i64 16
  %t25 = load i64, ptr %t24, align 1
  %t26 = sext i32 5 to i64
  %t27 = mul nsw i64 %t25, %t26
  %t28 = add nsw i64 %t23, %t27
  %t29 = getelementptr inbounds i8, ptr @"?a@@3UB@@A", i64 24
  %t30 = load i8, ptr %t29, align 1
  %t31 = trunc i8 %t30 to i7
  %t32 = sext i7 %t31 to i32
  %t33 = mul nsw i32 %t32, 7
  %t34 = sext i32 %t33 to i64
  %t35 = add nsw i64 %t28, %t34
  %t36 = load i40, ptr @"?b@@3UB@@B", align 1
  %t37 = sext i40 %t36 to i64
  %t38 = sext i32 11 to i64
  %t39 = mul nsw i64 %t37, %t38
  %t40 = add nsw i64 %t35, %t39
  %t41 = getelementptr inbounds i8, ptr @"?b@@3UB@@B", i64 8
  %t42 = load i40, ptr %t41, align 1
  %t43 = trunc i40 %t42 to i33
  %t44 = sext i33 %t43 to i64
  %t45 = sext i32 13 to i64
  %t46 = mul nsw i64 %t44, %t45
  %t47 = add nsw i64 %t40, %t46
  %t48 = load i40, ptr @"static.25.0", align 1
  %t49 = sext i40 %t48 to i64
  %t50 = sext i32 17 to i64
  %t51 = mul nsw i64 %t49, %t50
  %t52 = add nsw i64 %t47, %t51
  %t53 = getelementptr inbounds i8, ptr @"static.25.0", i64 8
  %t54 = load i40, ptr %t53, align 1
  %t55 = trunc i40 %t54 to i33
  %t56 = sext i33 %t55 to i64
  %t57 = sext i32 19 to i64
  %t58 = mul nsw i64 %t56, %t57
  %t59 = add nsw i64 %t52, %t58
  %t60 = load i40, ptr @"?d@@3UD@@A", align 1
  %t61 = sext i40 %t60 to i64
  %t62 = sext i32 23 to i64
  %t63 = mul nsw i64 %t61, %t62
  %t64 = add nsw i64 %t59, %t63
  %t65 = load i40, ptr %v26, align 1
  %t66 = sext i40 %t65 to i64
  %t67 = sext i32 29 to i64
  %t68 = mul nsw i64 %t66, %t67
  %t69 = add nsw i64 %t64, %t68
  %t70 = getelementptr inbounds i8, ptr @"?d@@3UD@@A", i64 8
  %t71 = load i48, ptr %t70, align 1
  %t72 = zext i48 %t71 to i64
  %t73 = sext i32 40 to i64
  %t74 = lshr i64 %t72, %t73
  %t75 = add i64 %t69, %t74
  %t76 = trunc i64 %t75 to i32
  ret i32 %t76
}

@"static.25.0" = internal global [32 x i8] c"\F7\FF\FF\FF\FF\00\00\00\F6\FF\FF\FF\01\00\00\00\F5\FF\FF\FF\FF\FF\FF\FFt\00\00\00\00\00\00\00", align 8

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

