target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() "target-features"="+cmov,+crc32,+cx16,+cx8,+fxsr,+mmx,+popcnt,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+avx" {
L0:
  %v25 = alloca <8 x float>, align 32
  %v26 = alloca [1 x i8], align 1
  %v29 = alloca ptr, align 8
  store <8 x float> zeroinitializer, ptr %v25, align 1
  %t0 = sitofp i32 1 to float
  store float %t0, ptr %v25, align 4
  %t1 = sitofp i32 2 to float
  %t2 = getelementptr inbounds i8, ptr %v25, i64 4
  store float %t1, ptr %t2, align 4
  %t3 = sitofp i32 3 to float
  %t4 = getelementptr inbounds i8, ptr %v25, i64 8
  store float %t3, ptr %t4, align 4
  %t5 = sitofp i32 4 to float
  %t6 = getelementptr inbounds i8, ptr %v25, i64 12
  store float %t5, ptr %t6, align 4
  %t7 = sitofp i32 5 to float
  %t8 = getelementptr inbounds i8, ptr %v25, i64 16
  store float %t7, ptr %t8, align 4
  %t9 = sitofp i32 6 to float
  %t10 = getelementptr inbounds i8, ptr %v25, i64 20
  store float %t9, ptr %t10, align 4
  %t11 = sitofp i32 7 to float
  %t12 = getelementptr inbounds i8, ptr %v25, i64 24
  store float %t11, ptr %t12, align 4
  %t13 = sitofp i32 8 to float
  %t14 = getelementptr inbounds i8, ptr %v25, i64 28
  store float %t13, ptr %t14, align 4
  store ptr @"?add@@YA?AT__m256@@T1@0@Z", ptr %v29, align 8
  %t15 = load ptr, ptr %v29, align 8
  %t16 = load <8 x float>, ptr %v25, align 1
  %t17 = load <8 x float>, ptr %v25, align 1
  %t18 = call <8 x float> %t15(<8 x float> %t17, <8 x float> %t16)
  %t19 = sext i32 7 to i64
  %t20 = extractelement <8 x float> %t18, i64 %t19
  %t21 = call <8 x float> @"?get@S@@QEAA?AT__m256@@H@Z"(ptr %v26, i32 9)
  %t22 = load <8 x float>, ptr %v25, align 1
  %t23 = call x86_vectorcallcc <8 x float> @"?swapped@@YQ?AT__m256@@T1@0@Z"(<8 x float> %t22, <8 x float> %t21)
  %t24 = sext i32 0 to i64
  %t25 = extractelement <8 x float> %t23, i64 %t24
  %t26 = fadd float %t20, %t25
  %t27 = call <8 x float> @"?get@S@@QEAA?AT__m256@@H@Z"(ptr %v26, i32 3)
  %t28 = sext i32 0 to i64
  %t29 = extractelement <8 x float> %t27, i64 %t28
  %t30 = fadd float %t26, %t29
  %t31 = fptosi float %t30 to i32
  ret i32 %t31
}

define internal <8 x float> @"?add@@YA?AT__m256@@T1@0@Z"(<8 x float> %a0, <8 x float> %a1) "target-features"="+cmov,+crc32,+cx16,+cx8,+fxsr,+mmx,+popcnt,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+avx" {
L0:
  %v17 = alloca <8 x float>, align 32
  %v18 = alloca <8 x float>, align 32
  %v20 = alloca i32, align 4
  store <8 x float> %a0, ptr %v17, align 1
  store <8 x float> %a1, ptr %v18, align 1
  store i32 0, ptr %v20, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v20, align 4
  %t1 = icmp slt i32 %t0, 8
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load i32, ptr %v20, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %v18, i64 %t4
  %t6 = load float, ptr %t5, align 4
  %t7 = sitofp i32 10 to float
  %t8 = fmul float %t6, %t7
  %t9 = load i32, ptr %v20, align 4
  %t10 = sext i32 %t9 to i64
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr %v17, i64 %t11
  %t13 = load float, ptr %t12, align 4
  %t14 = fadd float %t13, %t8
  store float %t14, ptr %t12, align 4
  br label %L3
L3:
  %t15 = load i32, ptr %v20, align 4
  %t16 = add nsw i32 %t15, 1
  store i32 %t16, ptr %v20, align 4
  br label %L1
L4:
  %t17 = load <8 x float>, ptr %v17, align 1
  ret <8 x float> %t17
}

define linkonce_odr dso_local <8 x float> @"?get@S@@QEAA?AT__m256@@H@Z"(ptr %this, i32 %a0) "target-features"="+cmov,+crc32,+cx16,+cx8,+fxsr,+mmx,+popcnt,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+avx" comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  %v16 = alloca <8 x float>, align 32
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  store <8 x float> zeroinitializer, ptr %v16, align 1
  %t0 = load i32, ptr %v14, align 4
  %t1 = sitofp i32 %t0 to float
  store float %t1, ptr %v16, align 4
  %t2 = sitofp i32 2 to float
  %t3 = getelementptr inbounds i8, ptr %v16, i64 4
  store float %t2, ptr %t3, align 4
  %t4 = sitofp i32 3 to float
  %t5 = getelementptr inbounds i8, ptr %v16, i64 8
  store float %t4, ptr %t5, align 4
  %t6 = sitofp i32 4 to float
  %t7 = getelementptr inbounds i8, ptr %v16, i64 12
  store float %t6, ptr %t7, align 4
  %t8 = sitofp i32 5 to float
  %t9 = getelementptr inbounds i8, ptr %v16, i64 16
  store float %t8, ptr %t9, align 4
  %t10 = sitofp i32 6 to float
  %t11 = getelementptr inbounds i8, ptr %v16, i64 20
  store float %t10, ptr %t11, align 4
  %t12 = sitofp i32 7 to float
  %t13 = getelementptr inbounds i8, ptr %v16, i64 24
  store float %t12, ptr %t13, align 4
  %t14 = sitofp i32 8 to float
  %t15 = getelementptr inbounds i8, ptr %v16, i64 28
  store float %t14, ptr %t15, align 4
  %t16 = load <8 x float>, ptr %v16, align 1
  ret <8 x float> %t16
}

$"?get@S@@QEAA?AT__m256@@H@Z" = comdat any

define internal x86_vectorcallcc <8 x float> @"?swapped@@YQ?AT__m256@@T1@0@Z"(<8 x float> %a0, <8 x float> %a1) "target-features"="+cmov,+crc32,+cx16,+cx8,+fxsr,+mmx,+popcnt,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+avx" {
L0:
  %v21 = alloca <8 x float>, align 32
  %v22 = alloca <8 x float>, align 32
  store <8 x float> %a0, ptr %v21, align 1
  store <8 x float> %a1, ptr %v22, align 1
  %t0 = load <8 x float>, ptr %v21, align 1
  %t1 = load <8 x float>, ptr %v22, align 1
  %t2 = call <8 x float> @"?add@@YA?AT__m256@@T1@0@Z"(<8 x float> %t1, <8 x float> %t0)
  ret <8 x float> %t2
}

