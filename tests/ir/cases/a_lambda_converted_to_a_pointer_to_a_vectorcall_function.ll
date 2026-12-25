target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v14 = alloca i32, align 4
  store i32 %a0, ptr %v14, align 4
  %t0 = load i32, ptr %v14, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

@"?vr@@3P6QHH@ZEA" = dso_local global <{ ptr }> <{ ptr @"lambda.0.invoke.vector" }>, align 8

define internal float @"lambda.1"(ptr %closure, float %a0, float %a1) {
L0:
  %v18 = alloca float, align 4
  %v19 = alloca float, align 4
  store float %a0, ptr %v18, align 4
  store float %a1, ptr %v19, align 4
  %t0 = load float, ptr %v18, align 4
  %t1 = load float, ptr %v19, align 4
  %t2 = fsub float %t0, %t1
  ret float %t2
}

@"?vf@@3P6QMMM@ZEA" = dso_local global <{ ptr }> <{ ptr @"lambda.1.invoke.vector" }>, align 8

define internal <4 x float> @"lambda.2"(ptr %closure, <4 x float> %a0) {
L0:
  %v22 = alloca <4 x float>, align 16
  store <4 x float> %a0, ptr %v22, align 1
  %t0 = load <4 x float>, ptr %v22, align 1
  ret <4 x float> %t0
}

@"?vm@@3P6Q?AT__m128@@T1@@ZEA" = dso_local global <{ ptr }> <{ ptr @"lambda.2.invoke.vector" }>, align 8

define internal i32 @"lambda.3"(ptr %closure, i32 %a0) {
L0:
  %v27 = alloca i32, align 4
  store i32 %a0, ptr %v27, align 4
  %t0 = load i32, ptr %v27, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v24 = alloca <4 x float>, align 16
  %v26 = alloca ptr, align 8
  store <4 x float> zeroinitializer, ptr %v24, align 1
  %t0 = sitofp i32 1 to float
  store float %t0, ptr %v24, align 4
  %t1 = sitofp i32 2 to float
  %t2 = getelementptr inbounds i8, ptr %v24, i64 4
  store float %t1, ptr %t2, align 4
  store ptr @"lambda.3.invoke.vector", ptr %v26, align 8
  %t3 = load ptr, ptr @"?vr@@3P6QHH@ZEA", align 8
  %t4 = call x86_vectorcallcc i32 %t3(i32 3)
  %t5 = load ptr, ptr @"?vf@@3P6QMMM@ZEA", align 8
  %t6 = sitofp i32 2 to float
  %t7 = sitofp i32 9 to float
  %t8 = call x86_vectorcallcc float %t5(float %t7, float %t6)
  %t9 = fptosi float %t8 to i32
  %t10 = mul nsw i32 %t9, 10
  %t11 = add nsw i32 %t4, %t10
  %t12 = load ptr, ptr @"?vm@@3P6Q?AT__m128@@T1@@ZEA", align 8
  %t13 = load <4 x float>, ptr %v24, align 1
  %t14 = call x86_vectorcallcc <4 x float> %t12(<4 x float> %t13)
  %t15 = sext i32 1 to i64
  %t16 = extractelement <4 x float> %t14, i64 %t15
  %t17 = fptosi float %t16 to i32
  %t18 = mul nsw i32 %t17, 1000
  %t19 = add nsw i32 %t11, %t18
  %t20 = load ptr, ptr %v26, align 8
  %t21 = call x86_vectorcallcc i32 %t20(i32 5)
  %t22 = mul nsw i32 %t21, 10000
  %t23 = add nsw i32 %t19, %t22
  ret i32 %t23
}

define internal x86_vectorcallcc i32 @"lambda.0.invoke.vector"(i32 %a0) {
L0:
  %r = call i32 @"lambda.0"(ptr null, i32 %a0)
  ret i32 %r
}

define internal x86_vectorcallcc float @"lambda.1.invoke.vector"(float %a0, float %a1) {
L0:
  %r = call float @"lambda.1"(ptr null, float %a0, float %a1)
  ret float %r
}

define internal x86_vectorcallcc <4 x float> @"lambda.2.invoke.vector"(<4 x float> %a0) {
L0:
  %r = call <4 x float> @"lambda.2"(ptr null, <4 x float> %a0)
  ret <4 x float> %r
}

define internal x86_vectorcallcc i32 @"lambda.3.invoke.vector"(i32 %a0) {
L0:
  %r = call i32 @"lambda.3"(ptr null, i32 %a0)
  ret i32 %r
}

