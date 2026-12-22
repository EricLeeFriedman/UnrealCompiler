target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i64 @"?mix@@YA_J_J0@Z"(i64 81985529216486895, i64 1147797409030816545)
  %t1 = sext i32 2147483647 to i64
  %t2 = and i64 %t0, %t1
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

define internal i64 @"?mix@@YA_J_J0@Z"(i64 %a0, i64 %a1) "target-features"="+cmov,+crc32,+cx16,+cx8,+fxsr,+mmx,+popcnt,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+aes,+pclmul" {
L0:
  %v13 = alloca i64, align 8
  %v14 = alloca i64, align 8
  %v16 = alloca <2 x i64>, align 16
  %v17 = alloca <2 x i64>, align 16
  %v18 = alloca <2 x i64>, align 16
  store i64 %a0, ptr %v13, align 8
  store i64 %a1, ptr %v14, align 8
  store <2 x i64> zeroinitializer, ptr %v16, align 1
  %t0 = load i64, ptr %v13, align 8
  store i64 %t0, ptr %v16, align 8
  %t1 = load i64, ptr %v14, align 8
  %t2 = getelementptr inbounds i8, ptr %v16, i64 8
  store i64 %t1, ptr %t2, align 8
  store <2 x i64> zeroinitializer, ptr %v17, align 1
  %t3 = load i64, ptr %v14, align 8
  store i64 %t3, ptr %v17, align 8
  %t4 = load i64, ptr %v13, align 8
  %t5 = getelementptr inbounds i8, ptr %v17, i64 8
  store i64 %t4, ptr %t5, align 8
  %t6 = load <2 x i64>, ptr %v16, align 1
  %t7 = load <2 x i64>, ptr %v17, align 1
  %t8 = call <2 x i64> @llvm.x86.aesni.aesenc(<2 x i64> %t6, <2 x i64> %t7)
  store <2 x i64> %t8, ptr %v18, align 1
  %t9 = load <2 x i64>, ptr %v18, align 1
  %t10 = load <2 x i64>, ptr %v17, align 1
  %t11 = call <2 x i64> @llvm.x86.aesni.aesenclast(<2 x i64> %t9, <2 x i64> %t10)
  store <2 x i64> %t11, ptr %v18, align 1
  %t12 = load <2 x i64>, ptr %v18, align 1
  %t13 = load <2 x i64>, ptr %v16, align 1
  %t14 = call <2 x i64> @llvm.x86.aesni.aesdec(<2 x i64> %t12, <2 x i64> %t13)
  store <2 x i64> %t14, ptr %v18, align 1
  %t15 = load <2 x i64>, ptr %v18, align 1
  %t16 = load <2 x i64>, ptr %v16, align 1
  %t17 = call <2 x i64> @llvm.x86.aesni.aesdeclast(<2 x i64> %t15, <2 x i64> %t16)
  store <2 x i64> %t17, ptr %v18, align 1
  %t18 = load <2 x i64>, ptr %v18, align 1
  %t19 = call <2 x i64> @llvm.x86.aesni.aesimc(<2 x i64> %t18)
  store <2 x i64> %t19, ptr %v18, align 1
  %t20 = load <2 x i64>, ptr %v18, align 1
  %t21 = call <2 x i64> @llvm.x86.aesni.aeskeygenassist(<2 x i64> %t20, i8 27)
  store <2 x i64> %t21, ptr %v18, align 1
  %t22 = load <2 x i64>, ptr %v18, align 1
  %t23 = load <2 x i64>, ptr %v16, align 1
  %t24 = call <2 x i64> @llvm.x86.pclmulqdq(<2 x i64> %t22, <2 x i64> %t23, i8 17)
  store <2 x i64> %t24, ptr %v18, align 1
  %t25 = sext i32 0 to i64
  %t26 = mul i64 %t25, 8
  %t27 = getelementptr inbounds i8, ptr %v18, i64 %t26
  %t28 = load i64, ptr %t27, align 8
  %t29 = sext i32 1 to i64
  %t30 = mul i64 %t29, 8
  %t31 = getelementptr inbounds i8, ptr %v18, i64 %t30
  %t32 = load i64, ptr %t31, align 8
  %t33 = xor i64 %t28, %t32
  ret i64 %t33
}

declare <2 x i64> @llvm.x86.aesni.aesenc(<2 x i64>, <2 x i64>)

declare <2 x i64> @llvm.x86.aesni.aesenclast(<2 x i64>, <2 x i64>)

declare <2 x i64> @llvm.x86.aesni.aesdec(<2 x i64>, <2 x i64>)

declare <2 x i64> @llvm.x86.aesni.aesdeclast(<2 x i64>, <2 x i64>)

declare <2 x i64> @llvm.x86.aesni.aesimc(<2 x i64>)

declare <2 x i64> @llvm.x86.aesni.aeskeygenassist(<2 x i64>, i8)

declare <2 x i64> @llvm.x86.pclmulqdq(<2 x i64>, <2 x i64>, i8)

