target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local <4 x i32> @"scale"(<4 x i32> %a0, i32 %a1) {
L0:
  %v13 = alloca <4 x i32>, align 16
  %v14 = alloca i32, align 4
  store <4 x i32> %a0, ptr %v13, align 1
  store i32 %a1, ptr %v14, align 4
  %t0 = load <4 x i32>, ptr %v13, align 1
  %t1 = load i32, ptr %v14, align 4
  %t2 = insertelement <4 x i32> poison, i32 %t1, i64 0
  %t3 = shufflevector <4 x i32> %t2, <4 x i32> poison, <4 x i32> zeroinitializer
  %t4 = mul <4 x i32> %t0, %t3
  %t5 = insertelement <4 x i32> poison, i32 1, i64 0
  %t6 = shufflevector <4 x i32> %t5, <4 x i32> poison, <4 x i32> zeroinitializer
  %t7 = add <4 x i32> %t4, %t6
  ret <4 x i32> %t7
}

define dso_local <4 x i32> @"shift_left"(<4 x i32> %a0) {
L0:
  %v16 = alloca <4 x i32>, align 16
  store <4 x i32> %a0, ptr %v16, align 1
  %t0 = load <4 x i32>, ptr %v16, align 1
  %t1 = insertelement <4 x i32> poison, i32 1, i64 0
  %t2 = shufflevector <4 x i32> %t1, <4 x i32> poison, <4 x i32> zeroinitializer
  %t3 = shl <4 x i32> %t2, %t0
  ret <4 x i32> %t3
}

define dso_local i64 @"as_number"(<2 x i32> %a0) {
L0:
  %v18 = alloca <2 x i32>, align 8
  store <2 x i32> %a0, ptr %v18, align 1
  %t0 = load <2 x i32>, ptr %v18, align 1
  %t1 = bitcast <2 x i32> %t0 to i64
  ret i64 %t1
}

define dso_local i32 @"run"() {
L0:
  %v21 = alloca i32, align 4
  %v22 = alloca <4 x i32>, align 16
  %v23 = alloca <4 x i32>, align 16
  %v24 = alloca <4 x i32>, align 16
  %v25 = alloca <2 x float>, align 8
  %v26 = alloca <2 x i32>, align 8
  %v27 = alloca i64, align 8
  %v28 = alloca i32, align 4
  store i32 1, ptr %v21, align 4
  store <4 x i32> zeroinitializer, ptr %v22, align 1
  %t0 = load atomic volatile i32, ptr %v21 acquire, align 4
  store i32 %t0, ptr %v22, align 4
  %t1 = getelementptr inbounds i8, ptr %v22, i64 4
  store i32 2, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v22, i64 8
  store i32 3, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v22, i64 12
  store i32 4, ptr %t3, align 4
  %t4 = load <4 x i32>, ptr %v22, align 1
  %t5 = call <4 x i32> @"scale"(<4 x i32> %t4, i32 3)
  store <4 x i32> %t5, ptr %v23, align 1
  %t6 = load <4 x i32>, ptr %v22, align 1
  %t7 = call <4 x i32> @"shift_left"(<4 x i32> %t6)
  store <4 x i32> %t7, ptr %v24, align 1
  %t8 = insertelement <2 x float> zeroinitializer, float 0x3FF8000000000000, i32 0
  %t9 = insertelement <2 x float> %t8, float 0x4004000000000000, i32 1
  store <2 x float> %t9, ptr %v25, align 1
  %t10 = load <2 x float>, ptr %v25, align 1
  %t11 = insertelement <2 x float> poison, float 0x4000000000000000, i64 0
  %t12 = shufflevector <2 x float> %t11, <2 x float> poison, <2 x i32> zeroinitializer
  %t13 = fmul <2 x float> %t12, %t10
  store <2 x float> %t13, ptr %v25, align 1
  store <2 x i32> zeroinitializer, ptr %v26, align 1
  store i32 1, ptr %v26, align 4
  %t14 = getelementptr inbounds i8, ptr %v26, i64 4
  store i32 2, ptr %t14, align 4
  %t15 = load <2 x i32>, ptr %v26, align 1
  %t16 = call i64 @"as_number"(<2 x i32> %t15)
  store i64 %t16, ptr %v27, align 8
  store i32 0, ptr %v28, align 4
  %t17 = sext i32 0 to i64
  %t18 = mul i64 %t17, 4
  %t19 = getelementptr inbounds i8, ptr %v23, i64 %t18
  %t20 = load i32, ptr %t19, align 4
  %t21 = icmp eq i32 %t20, 4
  br i1 %t21, label %L1, label %L2
L1:
  %t22 = sext i32 3 to i64
  %t23 = mul i64 %t22, 4
  %t24 = getelementptr inbounds i8, ptr %v23, i64 %t23
  %t25 = load i32, ptr %t24, align 4
  %t26 = icmp eq i32 %t25, 13
  br label %L2
L2:
  %t27 = phi i1 [ false, %L0 ], [ %t26, %L1 ]
  %t28 = load i32, ptr %v28, align 4
  %t29 = zext i1 %t27 to i32
  %t30 = add nsw i32 %t28, %t29
  store i32 %t30, ptr %v28, align 4
  %t31 = sext i32 0 to i64
  %t32 = mul i64 %t31, 4
  %t33 = getelementptr inbounds i8, ptr %v24, i64 %t32
  %t34 = load i32, ptr %t33, align 4
  %t35 = icmp eq i32 %t34, 2
  br i1 %t35, label %L3, label %L4
L3:
  %t36 = sext i32 3 to i64
  %t37 = mul i64 %t36, 4
  %t38 = getelementptr inbounds i8, ptr %v24, i64 %t37
  %t39 = load i32, ptr %t38, align 4
  %t40 = icmp eq i32 %t39, 16
  br label %L4
L4:
  %t41 = phi i1 [ false, %L2 ], [ %t40, %L3 ]
  %t42 = zext i1 %t41 to i32
  %t43 = mul nsw i32 %t42, 2
  %t44 = load i32, ptr %v28, align 4
  %t45 = add nsw i32 %t44, %t43
  store i32 %t45, ptr %v28, align 4
  %t46 = sext i32 0 to i64
  %t47 = mul i64 %t46, 4
  %t48 = getelementptr inbounds i8, ptr %v25, i64 %t47
  %t49 = load float, ptr %t48, align 4
  %t50 = fcmp oeq float %t49, 0x4008000000000000
  br i1 %t50, label %L5, label %L6
L5:
  %t51 = sext i32 1 to i64
  %t52 = mul i64 %t51, 4
  %t53 = getelementptr inbounds i8, ptr %v25, i64 %t52
  %t54 = load float, ptr %t53, align 4
  %t55 = fcmp oeq float %t54, 0x4014000000000000
  br label %L6
L6:
  %t56 = phi i1 [ false, %L4 ], [ %t55, %L5 ]
  %t57 = zext i1 %t56 to i32
  %t58 = mul nsw i32 %t57, 4
  %t59 = load i32, ptr %v28, align 4
  %t60 = add nsw i32 %t59, %t58
  store i32 %t60, ptr %v28, align 4
  %t61 = load i64, ptr %v27, align 8
  %t62 = sext i32 32 to i64
  %t63 = shl i64 2, %t62
  %t64 = sext i32 1 to i64
  %t65 = or i64 %t63, %t64
  %t66 = icmp eq i64 %t61, %t65
  %t67 = zext i1 %t66 to i32
  %t68 = mul nsw i32 %t67, 8
  %t69 = load i32, ptr %v28, align 4
  %t70 = add nsw i32 %t69, %t68
  store i32 %t70, ptr %v28, align 4
  %t71 = load i32, ptr %v28, align 4
  ret i32 %t71
}

