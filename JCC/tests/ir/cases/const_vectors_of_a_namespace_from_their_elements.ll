target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?ONES@@3T__m128@@B" = internal constant [16 x i8] c"\00\00\80?\00\00\80?\00\00\80?\00\00\80?", align 16

@"?SHIFT@@3T__m128i@@B" = internal constant [16 x i8] c"\03\00\00\00\00\00\00\00\04\00\00\00\00\00\00\00", align 16

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v16 = alloca <4 x float>, align 16
  %v17 = alloca <4 x float>, align 16
  %v18 = alloca <2 x i64>, align 16
  store <4 x float> zeroinitializer, ptr %v16, align 1
  store float 0x3FF0000000000000, ptr %v16, align 4
  %t0 = getelementptr inbounds i8, ptr %v16, i64 4
  store float 0x4000000000000000, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v16, i64 8
  store float 0x4008000000000000, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v16, i64 12
  store float 0x4010000000000000, ptr %t2, align 4
  %t3 = load <4 x float>, ptr %v16, align 1
  %t4 = load <4 x float>, ptr @"?ONES@@3T__m128@@B", align 1
  %t5 = fmul <4 x float> %t3, %t4
  %t6 = load <4 x float>, ptr @"?ONES@@3T__m128@@B", align 1
  %t7 = fadd <4 x float> %t5, %t6
  store <4 x float> %t7, ptr %v17, align 1
  %t8 = load <2 x i64>, ptr @"?SHIFT@@3T__m128i@@B", align 1
  store <2 x i64> %t8, ptr %v18, align 1
  %t9 = sext i32 0 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %v17, i64 %t10
  %t12 = load float, ptr %t11, align 4
  %t13 = sext i32 3 to i64
  %t14 = mul i64 %t13, 4
  %t15 = getelementptr inbounds i8, ptr %v17, i64 %t14
  %t16 = load float, ptr %t15, align 4
  %t17 = fadd float %t12, %t16
  %t18 = fptosi float %t17 to i32
  %t19 = sext i32 1 to i64
  %t20 = mul i64 %t19, 8
  %t21 = getelementptr inbounds i8, ptr %v18, i64 %t20
  %t22 = load i64, ptr %t21, align 8
  %t23 = trunc i64 %t22 to i32
  %t24 = mul nsw i32 %t23, 100
  %t25 = add nsw i32 %t18, %t24
  ret i32 %t25
}

