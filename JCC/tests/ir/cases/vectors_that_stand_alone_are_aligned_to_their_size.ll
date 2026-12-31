target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?wrong@@3HA" = dso_local global i32 0, align 4

@"?global@@3T__m128@@A" = dso_local global <4 x float> zeroinitializer, align 16

@"?list@@3PAT__m128@@A" = dso_local global [48 x i8] zeroinitializer, align 16

$"?shared@@3T__m128@@A" = comdat any

@"?shared@@3T__m128@@A" = linkonce_odr dso_local global [16 x i8] c"\00\00@@\00\00\00\00\00\00\00\00\00\00\00\00", comdat, align 16

@"?member@S@@2T__m128@@A" = dso_local global [16 x i8] c"\00\00\80@\00\00\00\00\00\00\00\00\00\00\00\00", align 16

define dso_local void @"?check@@YAXPEBXH@Z"(ptr %a0, i32 %a1) {
L0:
  %v14 = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %a0, ptr %v14, align 8
  store i32 %a1, ptr %v15, align 4
  %t0 = load ptr, ptr %v14, align 8
  %t1 = ptrtoint ptr %t0 to i64
  %t2 = load i32, ptr %v15, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = urem i64 %t1, %t3
  %t5 = sext i32 0 to i64
  %t6 = icmp ne i64 %t4, %t5
  %t7 = load i32, ptr @"?wrong@@3HA", align 4
  %t8 = zext i1 %t6 to i32
  %t9 = add nsw i32 %t7, %t8
  store i32 %t9, ptr @"?wrong@@3HA", align 4
  ret void
}

define dso_local float @"?use@@YAMAEBT__m128@@@Z"(ptr %a0) {
L0:
  %v17 = alloca ptr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %v17, align 8
  call void @"?check@@YAXPEBXH@Z"(ptr %t0, i32 16)
  %t1 = load ptr, ptr %v17, align 8
  %t2 = sext i32 0 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  %t5 = load float, ptr %t4, align 4
  ret float %t5
}

define dso_local <4 x float> @"?twice@@YA?AT__m128@@T1@@Z"(<4 x float> %a0) {
L0:
  %v29 = alloca <4 x float>, align 16
  store <4 x float> %a0, ptr %v29, align 1
  %t0 = call float @"?use@@YAMAEBT__m128@@@Z"(ptr %v29)
  %t1 = load <4 x float>, ptr %v29, align 1
  %t2 = load <4 x float>, ptr %v29, align 1
  %t3 = fadd <4 x float> %t1, %t2
  ret <4 x float> %t3
}

define internal float @"lambda.0"(ptr %closure, <4 x float> %a0) {
L0:
  %v39 = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  %v50 = alloca <4 x float>, align 16
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v39, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 16
  store ptr %c1, ptr %v38, align 8
  store <4 x float> %a0, ptr %v50, align 1
  %t0 = load ptr, ptr %v39, align 8
  %t1 = call float @"?use@@YAMAEBT__m128@@@Z"(ptr %t0)
  %t2 = call float @"?use@@YAMAEBT__m128@@@Z"(ptr %v50)
  %t3 = fadd float %t1, %t2
  ret float %t3
}

define dso_local float @"?locals@@YAMAEBT__m128@@T1@D@Z"(ptr %a0, <4 x float> %a1, i8 %a2) {
L0:
  %m0 = alloca [16 x i8], align 16
  %m1 = alloca [16 x i8], align 16
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [16 x i8], align 16
  %m4 = alloca [32 x i8], align 16
  %m5 = alloca [16 x i8], align 16
  %v34 = alloca ptr, align 8
  %v35 = alloca <4 x float>, align 16
  %v36 = alloca i8, align 1
  %v38 = alloca i8, align 1
  %v39 = alloca <4 x float>, align 16
  %v40 = alloca i8, align 1
  %v41 = alloca [2 x <4 x float>], align 16
  %v42 = alloca <2 x i32>, align 8
  %v46 = alloca float, align 4
  %v47 = alloca ptr, align 8
  %v48 = alloca ptr, align 8
  %v49 = alloca [32 x i8], align 16
  store ptr %a0, ptr %v34, align 8
  store <4 x float> %a1, ptr %v35, align 1
  store i8 %a2, ptr %v36, align 1
  %t0 = trunc i32 1 to i8
  store i8 %t0, ptr %v38, align 1
  %t1 = load ptr, ptr %v34, align 8
  %t2 = load <4 x float>, ptr %t1, align 1
  store <4 x float> %t2, ptr %v39, align 1
  %t3 = trunc i32 2 to i8
  store i8 %t3, ptr %v40, align 1
  call void @llvm.memset.p0.i64(ptr align 16 %v41, i8 0, i64 32, i1 false)
  %t4 = load <4 x float>, ptr %v39, align 1
  store <4 x float> %t4, ptr %v41, align 1
  store <2 x i32> zeroinitializer, ptr %v42, align 1
  store i32 1, ptr %v42, align 4
  %t5 = getelementptr inbounds i8, ptr %v42, i64 4
  store i32 2, ptr %t5, align 4
  call void @"?check@@YAXPEBXH@Z"(ptr %v42, i32 8)
  %t6 = load atomic i32, ptr @"static.45.2.guard" unordered, align 4
  %t7 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t8 = load i32, ptr %t7, align 4
  %t9 = icmp sgt i32 %t6, %t8
  br i1 %t9, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.45.2.guard")
  %t10 = load atomic i32, ptr @"static.45.2.guard" unordered, align 4
  %t11 = icmp eq i32 %t10, -1
  br i1 %t11, label %L2, label %L3
L2:
  %v45 = getelementptr inbounds i8, ptr @"static.45.2", i64 0
  %t12 = load <4 x float>, ptr %v35, align 1
  %t13 = call <4 x float> @"?twice@@YA?AT__m128@@T1@@Z"(<4 x float> %t12)
  store <4 x float> %t13, ptr %v45, align 1
  call void @_Init_thread_footer(ptr @"static.45.2.guard")
  br label %L3
L3:
  %t14 = call float @"?use@@YAMAEBT__m128@@@Z"(ptr %v39)
  %t15 = sext i32 1 to i64
  %t16 = mul i64 %t15, 16
  %t17 = getelementptr inbounds i8, ptr %v41, i64 %t16
  %t18 = call float @"?use@@YAMAEBT__m128@@@Z"(ptr %t17)
  %t19 = fadd float %t14, %t18
  %t20 = call float @"?use@@YAMAEBT__m128@@@Z"(ptr @"static.44.1")
  %t21 = fadd float %t19, %t20
  %t22 = call float @"?use@@YAMAEBT__m128@@@Z"(ptr @"static.45.2")
  %t23 = fadd float %t21, %t22
  %t24 = call float @"?use@@YAMAEBT__m128@@@Z"(ptr %v35)
  %t25 = fadd float %t23, %t24
  %t26 = load <4 x float>, ptr %v39, align 1
  %t27 = load <4 x float>, ptr %v35, align 1
  %t28 = fadd <4 x float> %t26, %t27
  store <4 x float> %t28, ptr %m0, align 1
  %t29 = call float @"?use@@YAMAEBT__m128@@@Z"(ptr %m0)
  %t30 = fadd float %t25, %t29
  store float %t30, ptr %v46, align 4
  %t31 = load <4 x float>, ptr %v39, align 1
  %t32 = load <4 x float>, ptr %v39, align 1
  %t33 = fadd <4 x float> %t31, %t32
  store <4 x float> %t33, ptr %m1, align 1
  store ptr %m1, ptr %v47, align 8
  %t34 = call <4 x float> @"??BConverts@@QEBA?AT__m128@@XZ"(ptr %m2)
  store <4 x float> %t34, ptr %m3, align 1
  store ptr %m3, ptr %v48, align 8
  %t35 = load <4 x float>, ptr %v39, align 1
  store <4 x float> %t35, ptr %m4, align 1
  %t36 = getelementptr inbounds i8, ptr %m4, i64 16
  %t37 = load i8, ptr %v38, align 1
  store i8 %t37, ptr %t36, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 16 %v49, ptr align 16 %m4, i64 32, i1 false)
  %t38 = load ptr, ptr %v47, align 8
  %t39 = call float @"?use@@YAMAEBT__m128@@@Z"(ptr %t38)
  %t40 = load ptr, ptr %v48, align 8
  %t41 = call float @"?use@@YAMAEBT__m128@@@Z"(ptr %t40)
  %t42 = fadd float %t39, %t41
  %t43 = load <4 x float>, ptr %v35, align 1
  %t44 = call float @"lambda.0"(ptr %v49, <4 x float> %t43)
  %t45 = fadd float %t42, %t44
  %t46 = load i8, ptr %v40, align 1
  %t47 = icmp ne i8 %t46, 0
  br i1 %t47, label %L4, label %L5
L4:
  %t48 = load <4 x float>, ptr %v39, align 1
  br label %L6
L5:
  %t49 = load <4 x float>, ptr %v39, align 1
  %t50 = load <4 x float>, ptr %v35, align 1
  %t51 = fadd <4 x float> %t49, %t50
  br label %L6
L6:
  %t52 = phi <4 x float> [ %t48, %L4 ], [ %t51, %L5 ]
  store <4 x float> %t52, ptr %m5, align 1
  %t53 = call float @"?use@@YAMAEBT__m128@@@Z"(ptr %m5)
  %t54 = fadd float %t45, %t53
  %t55 = load float, ptr %v46, align 4
  %t56 = fadd float %t55, %t54
  store float %t56, ptr %v46, align 4
  %t57 = load float, ptr %v46, align 4
  %t58 = sext i32 1 to i64
  %t59 = mul i64 %t58, 4
  %t60 = getelementptr inbounds i8, ptr %v42, i64 %t59
  %t61 = load i32, ptr %t60, align 4
  %t62 = sitofp i32 %t61 to float
  %t63 = fadd float %t57, %t62
  %t64 = load i8, ptr %v36, align 1
  %t65 = sitofp i8 %t64 to float
  %t66 = fadd float %t63, %t65
  %t67 = load i8, ptr %v38, align 1
  %t68 = sitofp i8 %t67 to float
  %t69 = fadd float %t66, %t68
  %t70 = load i8, ptr @"static.43.0", align 1
  %t71 = sitofp i8 %t70 to float
  %t72 = fadd float %t69, %t71
  ret float %t72
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v52 = alloca <4 x float>, align 16
  %v53 = alloca <4 x float>, align 16
  %v54 = alloca float, align 4
  store <4 x float> zeroinitializer, ptr %v52, align 1
  %t0 = sitofp i32 1 to float
  store float %t0, ptr %v52, align 4
  %t1 = sitofp i32 2 to float
  %t2 = getelementptr inbounds i8, ptr %v52, i64 4
  store float %t1, ptr %t2, align 4
  store <4 x float> zeroinitializer, ptr %v53, align 1
  %t3 = sitofp i32 3 to float
  store float %t3, ptr %v53, align 4
  %t4 = trunc i32 5 to i8
  %t5 = load <4 x float>, ptr %v53, align 1
  %t6 = call float @"?locals@@YAMAEBT__m128@@T1@D@Z"(ptr %v52, <4 x float> %t5, i8 %t4)
  store float %t6, ptr %v54, align 4
  %t7 = call float @"?use@@YAMAEBT__m128@@@Z"(ptr @"?global@@3T__m128@@A")
  %t8 = sext i32 1 to i64
  %t9 = mul i64 %t8, 16
  %t10 = getelementptr inbounds i8, ptr @"?list@@3PAT__m128@@A", i64 %t9
  %t11 = call float @"?use@@YAMAEBT__m128@@@Z"(ptr %t10)
  %t12 = fadd float %t7, %t11
  %t13 = call float @"?use@@YAMAEBT__m128@@@Z"(ptr @"?shared@@3T__m128@@A")
  %t14 = fadd float %t12, %t13
  %t15 = call float @"?use@@YAMAEBT__m128@@@Z"(ptr @"??$of_template@T__m128@@@@3T__m128@@A")
  %t16 = fadd float %t14, %t15
  %t17 = call float @"?use@@YAMAEBT__m128@@@Z"(ptr @"?member@S@@2T__m128@@A")
  %t18 = fadd float %t16, %t17
  %t19 = load float, ptr %v54, align 4
  %t20 = fadd float %t19, %t18
  store float %t20, ptr %v54, align 4
  %t21 = load float, ptr %v54, align 4
  %t22 = fptosi float %t21 to i32
  %t23 = mul nsw i32 %t22, 10
  %t24 = load i32, ptr @"?wrong@@3HA", align 4
  %t25 = add nsw i32 %t23, %t24
  ret i32 %t25
}

define linkonce_odr dso_local <4 x float> @"??BConverts@@QEBA?AT__m128@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sitofp i32 7 to float
  %t1 = insertelement <4 x float> zeroinitializer, float %t0, i32 0
  ret <4 x float> %t1
}

$"??BConverts@@QEBA?AT__m128@@XZ" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@"static.43.0" = internal global i8 0, align 1

@"static.44.1" = internal global <4 x float> zeroinitializer, align 16

@"static.45.2" = internal global <4 x float> zeroinitializer, align 16

@"static.45.2.guard" = internal global i32 0, align 4

$"??$of_template@T__m128@@@@3T__m128@@A" = comdat any

@"??$of_template@T__m128@@@@3T__m128@@A" = linkonce_odr dso_local global [16 x i8] c"\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", comdat, align 16

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

