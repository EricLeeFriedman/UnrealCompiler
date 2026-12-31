target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v21 = alloca i32, align 4
  store i32 0, ptr %v21, align 4
  %t0 = sext i64 9223372036854775807 to i128
  %t1 = sext i32 1 to i128
  %t2 = add nsw i128 %t0, %t1
  %t3 = sext i32 0 to i128
  %t4 = icmp sgt i128 %t2, %t3
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = load i32, ptr %v21, align 4
  %t6 = or i32 %t5, 1
  store i32 %t6, ptr %v21, align 4
  br label %L2
L2:
  %t7 = sext i64 9223372036854775807 to i128
  %t8 = sext i32 2 to i128
  %t9 = mul nsw i128 %t7, %t8
  %t10 = sext i32 0 to i128
  %t11 = icmp sgt i128 %t9, %t10
  br i1 %t11, label %L3, label %L4
L3:
  %t12 = load i32, ptr %v21, align 4
  %t13 = or i32 %t12, 2
  store i32 %t13, ptr %v21, align 4
  br label %L4
L4:
  %t14 = sub nsw i64 0, 9223372036854775807
  %t15 = sext i32 1 to i64
  %t16 = sub nsw i64 %t14, %t15
  %t17 = sext i64 %t16 to i128
  %t18 = sub nsw i128 0, %t17
  %t19 = sext i32 0 to i128
  %t20 = icmp sgt i128 %t18, %t19
  br i1 %t20, label %L5, label %L6
L5:
  %t21 = load i32, ptr %v21, align 4
  %t22 = or i32 %t21, 4
  store i32 %t22, ptr %v21, align 4
  br label %L6
L6:
  %t23 = sext i32 0 to i128
  %t24 = sext i32 1 to i128
  %t25 = sub i128 %t23, %t24
  %t26 = sext i32 64 to i128
  %t27 = lshr i128 %t25, %t26
  %t28 = sext i32 0 to i128
  %t29 = icmp ne i128 %t27, %t28
  br i1 %t29, label %L7, label %L8
L7:
  %t30 = load i32, ptr %v21, align 4
  %t31 = or i32 %t30, 8
  store i32 %t31, ptr %v21, align 4
  br label %L8
L8:
  %t32 = sext i32 1 to i128
  %t33 = sext i32 100 to i128
  %t34 = shl i128 %t32, %t33
  %t35 = sext i32 90 to i128
  %t36 = ashr i128 %t34, %t35
  %t37 = sext i32 1024 to i128
  %t38 = icmp eq i128 %t36, %t37
  br i1 %t38, label %L9, label %L10
L9:
  %t39 = load i32, ptr %v21, align 4
  %t40 = or i32 %t39, 16
  store i32 %t40, ptr %v21, align 4
  br label %L10
L10:
  %t41 = zext i64 18446744073709551615 to i128
  %t42 = sext i32 0 to i128
  %t43 = icmp sgt i128 %t41, %t42
  br i1 %t43, label %L11, label %L12
L11:
  %t44 = load i32, ptr %v21, align 4
  %t45 = or i32 %t44, 32
  store i32 %t45, ptr %v21, align 4
  br label %L12
L12:
  %t46 = sext i64 9223372036854775807 to i128
  %t47 = sext i32 1 to i128
  %t48 = add nsw i128 %t46, %t47
  %t49 = sext i32 0 to i128
  %t50 = icmp sgt i128 %t48, %t49
  br i1 %t50, label %L13, label %L14
L13:
  %t51 = load i32, ptr %v21, align 4
  %t52 = or i32 %t51, 64
  store i32 %t52, ptr %v21, align 4
  br label %L14
L14:
  %t53 = zext i64 18446744073709551615 to i128
  %t54 = sext i32 0 to i128
  %t55 = icmp slt i128 %t53, %t54
  br i1 %t55, label %L15, label %L16
L15:
  %t56 = load i32, ptr %v21, align 4
  %t57 = or i32 %t56, 128
  store i32 %t57, ptr %v21, align 4
  br label %L16
L16:
  br i1 true, label %L17, label %L18
L17:
  %t58 = load i32, ptr %v21, align 4
  %t59 = or i32 %t58, 256
  store i32 %t59, ptr %v21, align 4
  br label %L18
L18:
  %t60 = load atomic i32, ptr @"static.22.0.guard" unordered, align 4
  %t61 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t62 = load i32, ptr %t61, align 4
  %t63 = icmp sgt i32 %t60, %t62
  br i1 %t63, label %L19, label %L21, !prof !{!"branch_weights", i32 1, i32 2000}
L19:
  call void @_Init_thread_header(ptr @"static.22.0.guard")
  %t64 = load atomic i32, ptr @"static.22.0.guard" unordered, align 4
  %t65 = icmp eq i32 %t64, -1
  br i1 %t65, label %L20, label %L21
L20:
  %v22 = getelementptr inbounds i8, ptr @"static.22.0", i64 0
  %t66 = sext i64 9223372036854775807 to i128
  %t67 = sext i32 1 to i128
  %t68 = add nsw i128 %t66, %t67
  %t69 = sext i32 2 to i128
  %t70 = mul nsw i128 %t68, %t69
  store i128 %t70, ptr %v22, align 16
  call void @_Init_thread_footer(ptr @"static.22.0.guard")
  br label %L21
L21:
  %t71 = load i128, ptr @"static.22.0", align 16
  %t72 = sext i64 9223372036854775807 to i128
  %t73 = sext i32 1 to i128
  %t74 = add nsw i128 %t72, %t73
  %t75 = icmp sgt i128 %t71, %t74
  br i1 %t75, label %L22, label %L23
L22:
  %t76 = shl i32 1, 13
  %t77 = load i32, ptr %v21, align 4
  %t78 = or i32 %t77, %t76
  store i32 %t78, ptr %v21, align 4
  br label %L23
L23:
  %t79 = load i32, ptr %v21, align 4
  ret i32 %t79
}

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@"static.22.0" = internal global i128 0, align 16

@"static.22.0.guard" = internal global i32 0, align 4

