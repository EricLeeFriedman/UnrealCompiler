target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i64 @"?widened@@YA_JW4Mask@?$Holds@H@@@Z"(i32 %a0) {
L0:
  %v59 = alloca i32, align 4
  store i32 %a0, ptr %v59, align 4
  %t0 = load i32, ptr %v59, align 4
  %t1 = zext i32 %t0 to i64
  ret i64 %t1
}

define dso_local i32 @"?compared@@YAHW4Usual@?$Holds@H@@H@Z"(i32 %a0, i32 %a1) {
L0:
  %v61 = alloca i32, align 4
  %v62 = alloca i32, align 4
  store i32 %a0, ptr %v61, align 4
  store i32 %a1, ptr %v62, align 4
  %t0 = load i32, ptr %v62, align 4
  %t1 = load i32, ptr %v61, align 4
  %t2 = icmp slt i32 %t0, %t1
  %t3 = load i32, ptr %v62, align 4
  %t4 = icmp slt i32 %t3, 7
  %t5 = zext i1 %t4 to i32
  %t6 = mul nsw i32 %t5, 2
  %t7 = zext i1 %t2 to i32
  %t8 = add nsw i32 %t7, %t6
  ret i32 %t8
}

define dso_local i32 @"?which@@YAHW4Wide@?$Holds@H@@@Z"(i64 %a0) {
L0:
  %v64 = alloca i64, align 8
  store i64 %a0, ptr %v64, align 8
  %t0 = load i64, ptr %v64, align 8
  switch i64 %t0, label %L1 [
    i64 1099511627776, label %L2
    i64 1099511627777, label %L3
  ]
L2:
  ret i32 1
L3:
  ret i32 2
L1:
  ret i32 3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v79 = alloca [32 x i8], align 8
  %v80 = alloca i32, align 4
  %v81 = alloca [5 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 8 %v79, i8 0, i64 32, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v79, i64 1
  store i8 200, ptr %t0, align 1
  %t1 = getelementptr inbounds i8, ptr %v79, i64 2
  store i8 255, ptr %t1, align 1
  %t2 = getelementptr inbounds i8, ptr %v79, i64 4
  store i16 300, ptr %t2, align 2
  %t3 = getelementptr inbounds i8, ptr %v79, i64 8
  store i32 2147483648, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %v79, i64 16
  store i64 1099511627777, ptr %t4, align 8
  %t5 = getelementptr inbounds i8, ptr %v79, i64 24
  store i32 7, ptr %t5, align 4
  %t6 = sext i32 3 to i64
  %t7 = mul i64 1, %t6
  %t8 = add i64 32, %t7
  %t9 = sext i32 5 to i64
  %t10 = mul i64 1, %t9
  %t11 = add i64 %t8, %t10
  %t12 = sext i32 7 to i64
  %t13 = mul i64 2, %t12
  %t14 = add i64 %t11, %t13
  %t15 = sext i32 11 to i64
  %t16 = mul i64 4, %t15
  %t17 = add i64 %t14, %t16
  %t18 = sext i32 13 to i64
  %t19 = mul i64 8, %t18
  %t20 = add i64 %t17, %t19
  %t21 = sext i32 17 to i64
  %t22 = mul i64 4, %t21
  %t23 = add i64 %t20, %t22
  %t24 = trunc i64 %t23 to i32
  store i32 %t24, ptr %v80, align 4
  %t25 = load i32, ptr %v80, align 4
  %t26 = mul nsw i32 %t25, 3
  %t27 = getelementptr inbounds i8, ptr %v79, i64 1
  %t28 = load i8, ptr %t27, align 1
  %t29 = zext i8 %t28 to i32
  %t30 = add nsw i32 %t26, %t29
  %t31 = getelementptr inbounds i8, ptr %v79, i64 2
  %t32 = load i8, ptr %t31, align 1
  %t33 = sext i8 %t32 to i32
  %t34 = add nsw i32 %t30, %t33
  %t35 = getelementptr inbounds i8, ptr %v79, i64 4
  %t36 = load i16, ptr %t35, align 2
  %t37 = zext i16 %t36 to i32
  %t38 = add nsw i32 %t34, %t37
  %t39 = zext i16 401 to i32
  %t40 = add nsw i32 %t38, %t39
  %t41 = sext i32 %t40 to i64
  %t42 = add i64 %t41, 1
  %t43 = add i64 %t42, 2
  %t44 = trunc i64 %t43 to i32
  store i32 %t44, ptr %v80, align 4
  %t45 = load i32, ptr %v80, align 4
  %t46 = mul nsw i32 %t45, 3
  %t47 = getelementptr inbounds i8, ptr %v79, i64 8
  %t48 = load i32, ptr %t47, align 4
  %t49 = call i64 @"?widened@@YA_JW4Mask@?$Holds@H@@@Z"(i32 %t48)
  %t50 = sext i32 0 to i64
  %t51 = icmp sgt i64 %t49, %t50
  %t52 = zext i1 %t51 to i32
  %t53 = add nsw i32 %t46, %t52
  %t54 = call i64 @"?widened@@YA_JW4Mask@?$Holds@H@@@Z"(i32 4294967295)
  %t55 = icmp eq i64 %t54, 4294967295
  %t56 = zext i1 %t55 to i32
  %t57 = mul nsw i32 %t56, 2
  %t58 = add nsw i32 %t53, %t57
  %t59 = icmp ugt i32 4294967295, 0
  %t60 = zext i1 %t59 to i32
  %t61 = mul nsw i32 %t60, 4
  %t62 = add nsw i32 %t58, %t61
  store i32 %t62, ptr %v80, align 4
  %t63 = load i32, ptr %v80, align 4
  %t64 = mul nsw i32 %t63, 3
  %t65 = sub nsw i32 0, 5
  %t66 = getelementptr inbounds i8, ptr %v79, i64 24
  %t67 = load i32, ptr %t66, align 4
  %t68 = call i32 @"?compared@@YAHW4Usual@?$Holds@H@@H@Z"(i32 %t67, i32 %t65)
  %t69 = add nsw i32 %t64, %t68
  %t70 = getelementptr inbounds i8, ptr %v79, i64 16
  %t71 = load i64, ptr %t70, align 8
  %t72 = call i32 @"?which@@YAHW4Wide@?$Holds@H@@@Z"(i64 %t71)
  %t73 = add nsw i32 %t69, %t72
  %t74 = sext i32 %t73 to i64
  %t75 = add i64 %t74, 4
  %t76 = add i64 %t75, 4
  %t77 = trunc i64 %t76 to i32
  store i32 %t77, ptr %v80, align 4
  %t78 = load i32, ptr %v80, align 4
  %t79 = mul nsw i32 %t78, 3
  %t80 = call i64 @"??$local@H@@YA_JH@Z"(i32 5)
  %t81 = trunc i64 %t80 to i32
  %t82 = add nsw i32 %t79, %t81
  %t83 = call i64 @"??$local@I@@YA_JI@Z"(i32 5)
  %t84 = sext i32 0 to i64
  %t85 = icmp sgt i64 %t83, %t84
  %t86 = zext i1 %t85 to i32
  %t87 = add nsw i32 %t82, %t86
  store i32 %t87, ptr %v80, align 4
  call void @llvm.memset.p0.i64(ptr align 1 %v81, i8 0, i64 5, i1 false)
  store i8 97, ptr %v81, align 1
  %t88 = getelementptr inbounds i8, ptr %v81, i64 1
  store i32 9, ptr %t88, align 4
  %t89 = load i32, ptr %v80, align 4
  %t90 = mul nsw i32 %t89, 3
  %t91 = sext i32 %t90 to i64
  %t92 = add i64 %t91, 5
  %t93 = getelementptr inbounds i8, ptr %v81, i64 1
  %t94 = load i32, ptr %t93, align 4
  %t95 = sext i32 %t94 to i64
  %t96 = add i64 %t92, %t95
  %t97 = add i64 %t96, 10
  %t98 = getelementptr inbounds i8, ptr null, i64 1
  %t99 = ptrtoint ptr %t98 to i64
  %t100 = add i64 %t97, %t99
  %t101 = trunc i64 %t100 to i32
  store i32 %t101, ptr %v80, align 4
  %t102 = load i32, ptr %v80, align 4
  ret i32 %t102
}

define linkonce_odr dso_local i64 @"??$local@H@@YA_JH@Z"(i32 %a0) comdat {
L0:
  %v50 = alloca i32, align 4
  %v56 = alloca i16, align 2
  store i32 %a0, ptr %v50, align 4
  store i16 1000, ptr %v56, align 2
  %t0 = sext i32 10 to i64
  %t1 = mul i64 2, %t0
  %t2 = load i16, ptr %v56, align 2
  %t3 = zext i16 %t2 to i64
  %t4 = add i64 %t1, %t3
  %t5 = load i32, ptr %v50, align 4
  %t6 = icmp ult i32 %t5, 4294967295
  %t7 = zext i1 %t6 to i64
  %t8 = add i64 %t4, %t7
  %t9 = udiv i32 4294967295, 2
  %t10 = zext i32 %t9 to i64
  %t11 = add i64 %t8, %t10
  ret i64 %t11
}

$"??$local@H@@YA_JH@Z" = comdat any

define linkonce_odr dso_local i64 @"??$local@I@@YA_JI@Z"(i32 %a0) comdat {
L0:
  %v50 = alloca i32, align 4
  %v56 = alloca i16, align 2
  store i32 %a0, ptr %v50, align 4
  store i16 1000, ptr %v56, align 2
  %t0 = sext i32 10 to i64
  %t1 = mul i64 2, %t0
  %t2 = load i16, ptr %v56, align 2
  %t3 = zext i16 %t2 to i64
  %t4 = add i64 %t1, %t3
  %t5 = load i32, ptr %v50, align 4
  %t6 = icmp ult i32 %t5, 4294967295
  %t7 = zext i1 %t6 to i64
  %t8 = add i64 %t4, %t7
  %t9 = udiv i32 4294967295, 2
  %t10 = zext i32 %t9 to i64
  %t11 = add i64 %t8, %t10
  ret i64 %t11
}

$"??$local@I@@YA_JI@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

