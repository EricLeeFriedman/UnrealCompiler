target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v17 = alloca <16 x i8>, align 16
  %v18 = alloca <8 x i16>, align 16
  %v19 = alloca <4 x i32>, align 16
  %v20 = alloca <2 x i64>, align 16
  %v21 = alloca <4 x float>, align 16
  store <16 x i8> zeroinitializer, ptr %v17, align 1
  %t0 = trunc i32 1 to i8
  store i8 %t0, ptr %v17, align 1
  %t1 = trunc i32 2 to i8
  %t2 = getelementptr inbounds i8, ptr %v17, i64 1
  store i8 %t1, ptr %t2, align 1
  %t3 = trunc i32 3 to i8
  %t4 = getelementptr inbounds i8, ptr %v17, i64 2
  store i8 %t3, ptr %t4, align 1
  %t5 = trunc i32 4 to i8
  %t6 = getelementptr inbounds i8, ptr %v17, i64 3
  store i8 %t5, ptr %t6, align 1
  %t7 = trunc i32 5 to i8
  %t8 = getelementptr inbounds i8, ptr %v17, i64 4
  store i8 %t7, ptr %t8, align 1
  %t9 = trunc i32 6 to i8
  %t10 = getelementptr inbounds i8, ptr %v17, i64 5
  store i8 %t9, ptr %t10, align 1
  %t11 = trunc i32 7 to i8
  %t12 = getelementptr inbounds i8, ptr %v17, i64 6
  store i8 %t11, ptr %t12, align 1
  %t13 = trunc i32 8 to i8
  %t14 = getelementptr inbounds i8, ptr %v17, i64 7
  store i8 %t13, ptr %t14, align 1
  %t15 = trunc i32 9 to i8
  %t16 = getelementptr inbounds i8, ptr %v17, i64 8
  store i8 %t15, ptr %t16, align 1
  %t17 = trunc i32 10 to i8
  %t18 = getelementptr inbounds i8, ptr %v17, i64 9
  store i8 %t17, ptr %t18, align 1
  %t19 = trunc i32 11 to i8
  %t20 = getelementptr inbounds i8, ptr %v17, i64 10
  store i8 %t19, ptr %t20, align 1
  %t21 = trunc i32 12 to i8
  %t22 = getelementptr inbounds i8, ptr %v17, i64 11
  store i8 %t21, ptr %t22, align 1
  %t23 = trunc i32 13 to i8
  %t24 = getelementptr inbounds i8, ptr %v17, i64 12
  store i8 %t23, ptr %t24, align 1
  %t25 = trunc i32 14 to i8
  %t26 = getelementptr inbounds i8, ptr %v17, i64 13
  store i8 %t25, ptr %t26, align 1
  %t27 = trunc i32 15 to i8
  %t28 = getelementptr inbounds i8, ptr %v17, i64 14
  store i8 %t27, ptr %t28, align 1
  %t29 = sub nsw i32 0, 16
  %t30 = trunc i32 %t29 to i8
  %t31 = getelementptr inbounds i8, ptr %v17, i64 15
  store i8 %t30, ptr %t31, align 1
  store <8 x i16> zeroinitializer, ptr %v18, align 1
  %t32 = trunc i32 10 to i16
  store i16 %t32, ptr %v18, align 2
  %t33 = trunc i32 20 to i16
  %t34 = getelementptr inbounds i8, ptr %v18, i64 2
  store i16 %t33, ptr %t34, align 2
  %t35 = trunc i32 30 to i16
  %t36 = getelementptr inbounds i8, ptr %v18, i64 4
  store i16 %t35, ptr %t36, align 2
  %t37 = trunc i32 40 to i16
  %t38 = getelementptr inbounds i8, ptr %v18, i64 6
  store i16 %t37, ptr %t38, align 2
  %t39 = trunc i32 50 to i16
  %t40 = getelementptr inbounds i8, ptr %v18, i64 8
  store i16 %t39, ptr %t40, align 2
  %t41 = trunc i32 60 to i16
  %t42 = getelementptr inbounds i8, ptr %v18, i64 10
  store i16 %t41, ptr %t42, align 2
  %t43 = trunc i32 70 to i16
  %t44 = getelementptr inbounds i8, ptr %v18, i64 12
  store i16 %t43, ptr %t44, align 2
  %t45 = sub nsw i32 0, 80
  %t46 = trunc i32 %t45 to i16
  %t47 = getelementptr inbounds i8, ptr %v18, i64 14
  store i16 %t46, ptr %t47, align 2
  store <4 x i32> zeroinitializer, ptr %v19, align 1
  store i32 100, ptr %v19, align 4
  %t48 = getelementptr inbounds i8, ptr %v19, i64 4
  store i32 200, ptr %t48, align 4
  %t49 = getelementptr inbounds i8, ptr %v19, i64 8
  store i32 300, ptr %t49, align 4
  %t50 = getelementptr inbounds i8, ptr %v19, i64 12
  store i32 400, ptr %t50, align 4
  store <2 x i64> zeroinitializer, ptr %v20, align 1
  %t51 = sext i32 1000 to i64
  store i64 %t51, ptr %v20, align 8
  %t52 = sext i32 2000 to i64
  %t53 = getelementptr inbounds i8, ptr %v20, i64 8
  store i64 %t52, ptr %t53, align 8
  store <4 x float> zeroinitializer, ptr %v21, align 1
  store float 0x3FE0000000000000, ptr %v21, align 4
  %t54 = getelementptr inbounds i8, ptr %v21, i64 4
  store float 0x3FF8000000000000, ptr %t54, align 4
  %t55 = getelementptr inbounds i8, ptr %v21, i64 8
  store float 0x4004000000000000, ptr %t55, align 4
  %t56 = getelementptr inbounds i8, ptr %v21, i64 12
  store float 0x400C000000000000, ptr %t56, align 4
  %t57 = load <16 x i8>, ptr %v17, align 1
  %t58 = extractelement <16 x i8> %t57, i64 15
  %t59 = load <8 x i16>, ptr %v18, align 1
  %t60 = extractelement <8 x i16> %t59, i64 7
  %t61 = sext i8 %t58 to i32
  %t62 = sext i16 %t60 to i32
  %t63 = add nsw i32 %t61, %t62
  %t64 = load <4 x i32>, ptr %v19, align 1
  %t65 = extractelement <4 x i32> %t64, i64 2
  %t66 = add nsw i32 %t63, %t65
  %t67 = load <2 x i64>, ptr %v20, align 1
  %t68 = extractelement <2 x i64> %t67, i64 1
  %t69 = trunc i64 %t68 to i32
  %t70 = add nsw i32 %t66, %t69
  %t71 = load <4 x float>, ptr %v21, align 1
  %t72 = extractelement <4 x float> %t71, i64 3
  %t73 = sitofp i32 2 to float
  %t74 = fmul float %t72, %t73
  %t75 = fptosi float %t74 to i32
  %t76 = add nsw i32 %t70, %t75
  ret i32 %t76
}

