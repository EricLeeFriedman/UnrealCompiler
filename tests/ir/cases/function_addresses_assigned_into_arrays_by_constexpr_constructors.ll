target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?T@@3UTable@@B" = comdat any

@"?T@@3UTable@@B" = linkonce_odr dso_local constant <{ [24 x i8], ptr, [24 x i8], ptr, [24 x i8] }> <{ [24 x i8] c"\01\01\00\00\01\01\00\00\01\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", ptr @"??$Twice@DF@@YAHH@Z", [24 x i8] c"\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", ptr @"??$Twice@FH@@YAHH@Z", [24 x i8] c"\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }>, comdat, align 8

@"?L@@3UListed@@B" = internal constant <{ ptr, [16 x i8] }> <{ ptr @"?Plain@@YAHH@Z", [16 x i8] c"\00\00\00\00\00\00\00\00\02\00\00\00\00\00\00\00" }>, align 8

define dso_local i32 @"?Plain@@YAHH@Z"(i32 %a0) {
L0:
  %v18 = alloca i32, align 4
  store i32 %a0, ptr %v18, align 4
  %t0 = load i32, ptr %v18, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v51 = alloca i32, align 4
  store i32 0, ptr %v51, align 4
  %t0 = sext i32 0 to i64
  %t1 = mul i64 %t0, 3
  %t2 = getelementptr inbounds i8, ptr @"?T@@3UTable@@B", i64 %t1
  %t3 = sext i32 1 to i64
  %t4 = getelementptr inbounds i8, ptr %t2, i64 %t3
  %t5 = load i8, ptr %t4, align 1
  %t6 = trunc i8 %t5 to i1
  br i1 %t6, label %L1, label %L2
L1:
  %t7 = sext i32 1 to i64
  %t8 = mul i64 %t7, 3
  %t9 = getelementptr inbounds i8, ptr @"?T@@3UTable@@B", i64 %t8
  %t10 = sext i32 2 to i64
  %t11 = getelementptr inbounds i8, ptr %t9, i64 %t10
  %t12 = load i8, ptr %t11, align 1
  %t13 = trunc i8 %t12 to i1
  br label %L2
L2:
  %t14 = phi i1 [ false, %L0 ], [ %t13, %L1 ]
  br i1 %t14, label %L3, label %L4
L3:
  %t15 = sext i32 2 to i64
  %t16 = mul i64 %t15, 3
  %t17 = getelementptr inbounds i8, ptr @"?T@@3UTable@@B", i64 %t16
  %t18 = sext i32 2 to i64
  %t19 = getelementptr inbounds i8, ptr %t17, i64 %t18
  %t20 = load i8, ptr %t19, align 1
  %t21 = trunc i8 %t20 to i1
  br label %L4
L4:
  %t22 = phi i1 [ false, %L2 ], [ %t21, %L3 ]
  br i1 %t22, label %L5, label %L6
L5:
  %t23 = sext i32 1 to i64
  %t24 = mul i64 %t23, 3
  %t25 = getelementptr inbounds i8, ptr @"?T@@3UTable@@B", i64 %t24
  %t26 = sext i32 0 to i64
  %t27 = getelementptr inbounds i8, ptr %t25, i64 %t26
  %t28 = load i8, ptr %t27, align 1
  %t29 = trunc i8 %t28 to i1
  %t30 = xor i1 %t29, true
  br label %L6
L6:
  %t31 = phi i1 [ false, %L4 ], [ %t30, %L5 ]
  br i1 %t31, label %L7, label %L8
L7:
  %t32 = getelementptr inbounds i8, ptr @"?T@@3UTable@@B", i64 16
  %t33 = sext i32 0 to i64
  %t34 = mul i64 %t33, 24
  %t35 = getelementptr inbounds i8, ptr %t32, i64 %t34
  %t36 = sext i32 0 to i64
  %t37 = mul i64 %t36, 8
  %t38 = getelementptr inbounds i8, ptr %t35, i64 %t37
  %t39 = load ptr, ptr %t38, align 8
  %t40 = icmp eq ptr %t39, null
  br label %L8
L8:
  %t41 = phi i1 [ false, %L6 ], [ %t40, %L7 ]
  br i1 %t41, label %L9, label %L10
L9:
  %t42 = load i32, ptr %v51, align 4
  %t43 = or i32 %t42, 1
  store i32 %t43, ptr %v51, align 4
  br label %L10
L10:
  %t44 = getelementptr inbounds i8, ptr @"?T@@3UTable@@B", i64 16
  %t45 = sext i32 0 to i64
  %t46 = mul i64 %t45, 24
  %t47 = getelementptr inbounds i8, ptr %t44, i64 %t46
  %t48 = sext i32 1 to i64
  %t49 = mul i64 %t48, 8
  %t50 = getelementptr inbounds i8, ptr %t47, i64 %t49
  %t51 = load ptr, ptr %t50, align 8
  %t52 = call i32 %t51(i32 5)
  %t53 = icmp eq i32 %t52, 13
  br i1 %t53, label %L11, label %L12
L11:
  %t54 = getelementptr inbounds i8, ptr @"?T@@3UTable@@B", i64 16
  %t55 = sext i32 1 to i64
  %t56 = mul i64 %t55, 24
  %t57 = getelementptr inbounds i8, ptr %t54, i64 %t56
  %t58 = sext i32 2 to i64
  %t59 = mul i64 %t58, 8
  %t60 = getelementptr inbounds i8, ptr %t57, i64 %t59
  %t61 = load ptr, ptr %t60, align 8
  %t62 = call i32 %t61(i32 1)
  %t63 = icmp eq i32 %t62, 8
  br label %L12
L12:
  %t64 = phi i1 [ false, %L10 ], [ %t63, %L11 ]
  br i1 %t64, label %L13, label %L14
L13:
  %t65 = load i32, ptr %v51, align 4
  %t66 = or i32 %t65, 2
  store i32 %t66, ptr %v51, align 4
  br label %L14
L14:
  %t67 = sext i32 0 to i64
  %t68 = mul i64 %t67, 8
  %t69 = getelementptr inbounds i8, ptr @"?L@@3UListed@@B", i64 %t68
  %t70 = load ptr, ptr %t69, align 8
  %t71 = call i32 %t70(i32 4)
  %t72 = icmp eq i32 %t71, 5
  br i1 %t72, label %L15, label %L16
L15:
  %t73 = sext i32 1 to i64
  %t74 = mul i64 %t73, 8
  %t75 = getelementptr inbounds i8, ptr @"?L@@3UListed@@B", i64 %t74
  %t76 = load ptr, ptr %t75, align 8
  %t77 = icmp eq ptr %t76, null
  br label %L16
L16:
  %t78 = phi i1 [ false, %L14 ], [ %t77, %L15 ]
  br i1 %t78, label %L17, label %L18
L17:
  %t79 = getelementptr inbounds i8, ptr @"?L@@3UListed@@B", i64 16
  %t80 = load i32, ptr %t79, align 4
  %t81 = icmp eq i32 %t80, 2
  br label %L18
L18:
  %t82 = phi i1 [ false, %L16 ], [ %t81, %L17 ]
  br i1 %t82, label %L19, label %L20
L19:
  %t83 = load i32, ptr %v51, align 4
  %t84 = or i32 %t83, 4
  store i32 %t84, ptr %v51, align 4
  br label %L20
L20:
  %t85 = load i32, ptr %v51, align 4
  ret i32 %t85
}

define linkonce_odr dso_local i32 @"??$Twice@DF@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v15 = alloca i32, align 4
  store i32 %a0, ptr %v15, align 4
  %t0 = load i32, ptr %v15, align 4
  %t1 = mul nsw i32 %t0, 2
  %t2 = add i64 1, 2
  %t3 = trunc i64 %t2 to i32
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"??$Twice@DF@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Twice@FH@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v15 = alloca i32, align 4
  store i32 %a0, ptr %v15, align 4
  %t0 = load i32, ptr %v15, align 4
  %t1 = mul nsw i32 %t0, 2
  %t2 = add i64 2, 4
  %t3 = trunc i64 %t2 to i32
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"??$Twice@FH@@YAHH@Z" = comdat any

