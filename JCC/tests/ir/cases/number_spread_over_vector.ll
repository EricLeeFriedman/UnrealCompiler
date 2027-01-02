target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = insertelement <4 x i32> poison, i32 7, i64 0
  %t1 = shufflevector <4 x i32> %t0, <4 x i32> poison, <4 x i32> zeroinitializer
  store <4 x i32> %t1, ptr @"?glob@@3T?$__vector@H$03@__clang@@A", align 1
  ret void
}

@"?glob@@3T?$__vector@H$03@__clang@@A" = dso_local global [16 x i8] zeroinitializer, align 16

define internal void @"global.init.1"() {
L0:
  %t0 = insertelement <4 x i32> poison, i32 8, i64 0
  %t1 = shufflevector <4 x i32> %t0, <4 x i32> poison, <4 x i32> zeroinitializer
  store <4 x i32> %t1, ptr @"?cg@@3T?$__vector@H$03@__clang@@B", align 1
  ret void
}

@"?cg@@3T?$__vector@H$03@__clang@@B" = internal global [16 x i8] zeroinitializer, align 16

define dso_local i32 @"?c_0@@YAHXZ"() {
L0:
  %v23 = alloca <4 x i32>, align 16
  %t0 = insertelement <4 x i32> poison, i32 3, i64 0
  %t1 = shufflevector <4 x i32> %t0, <4 x i32> poison, <4 x i32> zeroinitializer
  store <4 x i32> %t1, ptr %v23, align 1
  %t2 = sext i32 2 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %v23, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  ret i32 %t5
}

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  %v25 = alloca <4 x i32>, align 16
  %t0 = insertelement <4 x i32> poison, i32 3, i64 0
  %t1 = shufflevector <4 x i32> %t0, <4 x i32> poison, <4 x i32> zeroinitializer
  store <4 x i32> %t1, ptr %v25, align 1
  %t2 = sext i32 2 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %v25, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  ret i32 %t5
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %t0 = call ptr @"??0S@@QEAA@H@Z"(ptr %m0, i32 4)
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %m0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

define dso_local i32 @"?c_3@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [32 x i8], align 8
  %t0 = call ptr @"??0?$P@H$03@@QEAA@H@Z"(ptr %m0, i32 4)
  %t1 = call i32 @"?s@?$P@H$03@@QEAAHXZ"(ptr %m0)
  %t2 = call ptr @"??0?$P@M$07@@QEAA@M@Z"(ptr %m1, float 0x4012000000000000)
  %t3 = call float @"?s@?$P@M$07@@QEAAMXZ"(ptr %m1)
  %t4 = sitofp i32 %t1 to float
  %t5 = fadd float %t4, %t3
  %t6 = fptosi float %t5 to i32
  ret i32 %t6
}

define dso_local i32 @"?c_4@@YAHXZ"() {
L0:
  %v43 = alloca <4 x i32>, align 16
  %t0 = insertelement <4 x i32> poison, i32 5, i64 0
  %t1 = shufflevector <4 x i32> %t0, <4 x i32> poison, <4 x i32> zeroinitializer
  store <4 x i32> %t1, ptr %v43, align 1
  %t2 = load <4 x i32>, ptr %v43, align 1
  %t3 = insertelement <4 x i32> poison, i32 1, i64 0
  %t4 = shufflevector <4 x i32> %t3, <4 x i32> poison, <4 x i32> zeroinitializer
  %t5 = add <4 x i32> %t2, %t4
  store <4 x i32> %t5, ptr %v43, align 1
  %t6 = sext i32 3 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %v43, i64 %t7
  %t9 = load i32, ptr %t8, align 4
  ret i32 %t9
}

define dso_local i32 @"?c_6@@YAHXZ"() {
L0:
  %v45 = alloca <4 x i32>, align 16
  store <4 x i32> zeroinitializer, ptr %v45, align 1
  store i32 1, ptr %v45, align 4
  %t0 = getelementptr inbounds i8, ptr %v45, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v45, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v45, i64 12
  store i32 4, ptr %t2, align 4
  %t3 = load <4 x i32>, ptr %v45, align 1
  %t4 = insertelement <4 x i32> poison, i32 2, i64 0
  %t5 = shufflevector <4 x i32> %t4, <4 x i32> poison, <4 x i32> zeroinitializer
  %t6 = mul <4 x i32> %t3, %t5
  %t7 = insertelement <4 x i32> poison, i32 1, i64 0
  %t8 = shufflevector <4 x i32> %t7, <4 x i32> poison, <4 x i32> zeroinitializer
  %t9 = add <4 x i32> %t6, %t8
  store <4 x i32> %t9, ptr %v45, align 1
  %t10 = sext i32 3 to i64
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr %v45, i64 %t11
  %t13 = load i32, ptr %t12, align 4
  ret i32 %t13
}

define dso_local i32 @"?c_8@@YAHXZ"() {
L0:
  %t0 = insertelement <4 x i32> poison, i32 9, i64 0
  %t1 = shufflevector <4 x i32> %t0, <4 x i32> poison, <4 x i32> zeroinitializer
  %t2 = sext i32 1 to i64
  %t3 = extractelement <4 x i32> %t1, i64 %t2
  %t4 = insertelement <4 x i32> poison, i32 8, i64 0
  %t5 = shufflevector <4 x i32> %t4, <4 x i32> poison, <4 x i32> zeroinitializer
  %t6 = sext i32 1 to i64
  %t7 = extractelement <4 x i32> %t5, i64 %t6
  %t8 = add nsw i32 %t3, %t7
  %t9 = insertelement <4 x i32> poison, i32 3, i64 0
  %t10 = shufflevector <4 x i32> %t9, <4 x i32> poison, <4 x i32> zeroinitializer
  %t11 = sext i32 2 to i64
  %t12 = extractelement <4 x i32> %t10, i64 %t11
  %t13 = add nsw i32 %t8, %t12
  %t14 = insertelement <4 x float> poison, float 0x4004000000000000, i64 0
  %t15 = shufflevector <4 x float> %t14, <4 x float> poison, <4 x i32> zeroinitializer
  %t16 = sext i32 3 to i64
  %t17 = extractelement <4 x float> %t15, i64 %t16
  %t18 = sitofp i32 2 to float
  %t19 = fmul float %t17, %t18
  %t20 = fptosi float %t19 to i32
  %t21 = add nsw i32 %t13, %t20
  ret i32 %t21
}

define dso_local i32 @"?c_9@@YAHXZ"() {
L0:
  %v48 = alloca <4 x float>, align 16
  %v49 = alloca <4 x float>, align 16
  %t0 = sitofp i32 3 to float
  %t1 = insertelement <4 x float> poison, float %t0, i64 0
  %t2 = shufflevector <4 x float> %t1, <4 x float> poison, <4 x i32> zeroinitializer
  store <4 x float> %t2, ptr %v48, align 1
  %t3 = fptrunc double 0x4004000000000000 to float
  %t4 = insertelement <4 x float> poison, float %t3, i64 0
  %t5 = shufflevector <4 x float> %t4, <4 x float> poison, <4 x i32> zeroinitializer
  store <4 x float> %t5, ptr %v49, align 1
  %t6 = sext i32 1 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %v48, i64 %t7
  %t9 = load float, ptr %t8, align 4
  %t10 = sitofp i32 2 to float
  %t11 = fmul float %t9, %t10
  %t12 = sext i32 1 to i64
  %t13 = mul i64 %t12, 4
  %t14 = getelementptr inbounds i8, ptr %v49, i64 %t13
  %t15 = load float, ptr %t14, align 4
  %t16 = sitofp i32 4 to float
  %t17 = fmul float %t15, %t16
  %t18 = fadd float %t11, %t17
  %t19 = fptosi float %t18 to i32
  ret i32 %t19
}

define dso_local i32 @"?c_10@@YAHXZ"() {
L0:
  %v51 = alloca <4 x i32>, align 16
  store <4 x i32> zeroinitializer, ptr %v51, align 1
  store i32 1, ptr %v51, align 4
  %t0 = getelementptr inbounds i8, ptr %v51, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v51, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v51, i64 12
  store i32 4, ptr %t2, align 4
  %t3 = load <4 x i32>, ptr %v51, align 1
  %t4 = insertelement <4 x i32> poison, i32 2, i64 0
  %t5 = shufflevector <4 x i32> %t4, <4 x i32> poison, <4 x i32> zeroinitializer
  %t6 = add <4 x i32> %t3, %t5
  store <4 x i32> %t6, ptr %v51, align 1
  %t7 = load <4 x i32>, ptr %v51, align 1
  %t8 = insertelement <4 x i32> poison, i32 3, i64 0
  %t9 = shufflevector <4 x i32> %t8, <4 x i32> poison, <4 x i32> zeroinitializer
  %t10 = mul <4 x i32> %t7, %t9
  store <4 x i32> %t10, ptr %v51, align 1
  %t11 = sext i32 2 to i64
  %t12 = mul i64 %t11, 4
  %t13 = getelementptr inbounds i8, ptr %v51, i64 %t12
  %t14 = load i32, ptr %t13, align 4
  ret i32 %t14
}

define dso_local i32 @"?c_11@@YAHXZ"() {
L0:
  %v53 = alloca <4 x i32>, align 16
  store <4 x i32> zeroinitializer, ptr %v53, align 1
  store i32 3, ptr %v53, align 4
  %t0 = sext i32 0 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr %v53, i64 %t1
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = sext i32 1 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %v53, i64 %t6
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t4, %t8
  ret i32 %t9
}

define dso_local i32 @"?c_12@@YAHXZ"() {
L0:
  %v55 = alloca <4 x i32>, align 16
  store <4 x i32> zeroinitializer, ptr %v55, align 1
  store i32 3, ptr %v55, align 4
  %t0 = sext i32 0 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr %v55, i64 %t1
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = sext i32 1 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %v55, i64 %t6
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t4, %t8
  ret i32 %t9
}

define dso_local i32 @"?u_13@@YAH_N@Z"(i1 zeroext %a0) {
L0:
  %v56 = alloca i8, align 1
  %v58 = alloca <4 x i32>, align 16
  %v59 = alloca <4 x i32>, align 16
  %v60 = alloca <4 x i32>, align 16
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v56, align 1
  %t1 = insertelement <4 x i32> poison, i32 1, i64 0
  %t2 = shufflevector <4 x i32> %t1, <4 x i32> poison, <4 x i32> zeroinitializer
  store <4 x i32> %t2, ptr %v58, align 1
  %t3 = insertelement <4 x i32> poison, i32 2, i64 0
  %t4 = shufflevector <4 x i32> %t3, <4 x i32> poison, <4 x i32> zeroinitializer
  store <4 x i32> %t4, ptr %v59, align 1
  %t5 = load i8, ptr %v56, align 1
  %t6 = trunc i8 %t5 to i1
  br i1 %t6, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t7 = phi ptr [ %v58, %L1 ], [ %v59, %L2 ]
  %t8 = load <4 x i32>, ptr %t7, align 1
  store <4 x i32> %t8, ptr %v60, align 1
  %t9 = sext i32 1 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %v60, i64 %t10
  %t12 = load i32, ptr %t11, align 4
  ret i32 %t12
}

define dso_local i32 @"?c_14@@YAHXZ"() {
L0:
  %v66 = alloca [32 x i8], align 8
  %t0 = insertelement <4 x i32> poison, i32 3, i64 0
  %t1 = shufflevector <4 x i32> %t0, <4 x i32> poison, <4 x i32> zeroinitializer
  store <4 x i32> %t1, ptr %v66, align 1
  %t2 = getelementptr inbounds i8, ptr %v66, i64 16
  %t3 = insertelement <4 x float> zeroinitializer, float 0x3FF8000000000000, i32 0
  store <4 x float> %t3, ptr %t2, align 1
  %t4 = sext i32 3 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %v66, i64 %t5
  %t7 = load i32, ptr %t6, align 4
  %t8 = getelementptr inbounds i8, ptr %v66, i64 16
  %t9 = sext i32 0 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %t8, i64 %t10
  %t12 = load float, ptr %t11, align 4
  %t13 = sitofp i32 2 to float
  %t14 = fmul float %t12, %t13
  %t15 = sitofp i32 %t7 to float
  %t16 = fadd float %t15, %t14
  %t17 = getelementptr inbounds i8, ptr %v66, i64 16
  %t18 = sext i32 1 to i64
  %t19 = mul i64 %t18, 4
  %t20 = getelementptr inbounds i8, ptr %t17, i64 %t19
  %t21 = load float, ptr %t20, align 4
  %t22 = sitofp i32 8 to float
  %t23 = fmul float %t21, %t22
  %t24 = fadd float %t16, %t23
  %t25 = fptosi float %t24 to i32
  ret i32 %t25
}

define dso_local i32 @"?c_15@@YAHXZ"() {
L0:
  %v68 = alloca ptr, align 8
  %v69 = alloca i32, align 4
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 16)
  %t1 = insertelement <4 x i32> poison, i32 4, i64 0
  %t2 = shufflevector <4 x i32> %t1, <4 x i32> poison, <4 x i32> zeroinitializer
  store <4 x i32> %t2, ptr %t0, align 1
  store ptr %t0, ptr %v68, align 8
  %t3 = load ptr, ptr %v68, align 8
  %t4 = sext i32 2 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %t3, i64 %t5
  %t7 = load i32, ptr %t6, align 4
  store i32 %t7, ptr %v69, align 4
  %t8 = load ptr, ptr %v68, align 8
  %t9 = icmp ne ptr %t8, null
  br i1 %t9, label %L1, label %L2
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %t8, i64 16)
  br label %L2
L2:
  %t10 = load i32, ptr %v69, align 4
  ret i32 %t10
}

define dso_local i32 @"?c_16@@YAHXZ"() {
L0:
  %t0 = sext i32 3 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"?glob@@3T?$__vector@H$03@__clang@@A", i64 %t1
  %t3 = load i32, ptr %t2, align 4
  ret i32 %t3
}

define dso_local i32 @"?c_17@@YAHXZ"() {
L0:
  %v74 = alloca i32, align 4
  %t0 = insertelement <4 x i32> poison, i32 8, i64 0
  %t1 = shufflevector <4 x i32> %t0, <4 x i32> poison, <4 x i32> zeroinitializer
  %t2 = sext i32 2 to i64
  %t3 = extractelement <4 x i32> %t1, i64 %t2
  store i32 %t3, ptr %v74, align 4
  %t4 = load i32, ptr %v74, align 4
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v76 = alloca i32, align 4
  store i32 0, ptr %v76, align 4
  %t0 = load i32, ptr %v76, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v76, align 4
  %t4 = load i32, ptr %v76, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_1@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v76, align 4
  %t8 = load i32, ptr %v76, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_2@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v76, align 4
  %t12 = load i32, ptr %v76, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_3@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v76, align 4
  %t16 = load i32, ptr %v76, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_4@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v76, align 4
  %t20 = load i32, ptr %v76, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_6@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v76, align 4
  %t24 = load i32, ptr %v76, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_8@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v76, align 4
  %t28 = load i32, ptr %v76, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?c_9@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v76, align 4
  %t32 = load i32, ptr %v76, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?c_10@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v76, align 4
  %t36 = load i32, ptr %v76, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?c_11@@YAHXZ"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v76, align 4
  %t40 = load i32, ptr %v76, align 4
  %t41 = mul i32 %t40, 31
  %t42 = call i32 @"?c_12@@YAHXZ"()
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v76, align 4
  %t44 = load i32, ptr %v76, align 4
  %t45 = mul i32 %t44, 31
  %t46 = call i32 @"?c_14@@YAHXZ"()
  %t47 = add i32 %t45, %t46
  store i32 %t47, ptr %v76, align 4
  %t48 = load i32, ptr %v76, align 4
  %t49 = mul i32 %t48, 31
  %t50 = call i32 @"?c_15@@YAHXZ"()
  %t51 = add i32 %t49, %t50
  store i32 %t51, ptr %v76, align 4
  %t52 = load i32, ptr %v76, align 4
  %t53 = mul i32 %t52, 31
  %t54 = call i32 @"?c_16@@YAHXZ"()
  %t55 = add i32 %t53, %t54
  store i32 %t55, ptr %v76, align 4
  %t56 = load i32, ptr %v76, align 4
  %t57 = mul i32 %t56, 31
  %t58 = call i32 @"?c_17@@YAHXZ"()
  %t59 = add i32 %t57, %t58
  store i32 %t59, ptr %v76, align 4
  %t60 = load i32, ptr %v76, align 4
  %t61 = and i32 %t60, 2147483647
  ret i32 %t61
}

define linkonce_odr dso_local ptr @"??0S@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v29, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v29, align 4
  %t3 = insertelement <4 x i32> poison, i32 %t2, i64 0
  %t4 = shufflevector <4 x i32> %t3, <4 x i32> poison, <4 x i32> zeroinitializer
  store <4 x i32> %t4, ptr %t1, align 1
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0S@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$P@H$03@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v38, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v38, align 4
  %t3 = insertelement <4 x i32> poison, i32 %t2, i64 0
  %t4 = shufflevector <4 x i32> %t3, <4 x i32> poison, <4 x i32> zeroinitializer
  store <4 x i32> %t4, ptr %t1, align 1
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$P@H$03@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"?s@?$P@H$03@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = sub nsw i32 4, 1
  %t7 = sext i32 %t6 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %t5, i64 %t8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t4, %t10
  ret i32 %t11
}

$"?s@?$P@H$03@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$P@M$07@@QEAA@M@Z"(ptr %this, float %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca float, align 4
  store ptr %this, ptr %this.addr, align 8
  store float %a0, ptr %v38, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load float, ptr %v38, align 4
  %t3 = insertelement <8 x float> poison, float %t2, i64 0
  %t4 = shufflevector <8 x float> %t3, <8 x float> poison, <8 x i32> zeroinitializer
  store <8 x float> %t4, ptr %t1, align 1
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$P@M$07@@QEAA@M@Z" = comdat any

define linkonce_odr dso_local float @"?s@?$P@M$07@@QEAAMXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load float, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = sub nsw i32 8, 1
  %t7 = sext i32 %t6 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %t5, i64 %t8
  %t10 = load float, ptr %t9, align 4
  %t11 = fadd float %t4, %t10
  ret float %t11
}

$"?s@?$P@M$07@@QEAAMXZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

