target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() "target-features"="+cmov,+crc32,+cx16,+cx8,+fxsr,+mmx,+popcnt,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+avx" {
L0:
  %v26 = alloca <2 x double>, align 16
  %v27 = alloca <4 x double>, align 32
  %v28 = alloca i32, align 4
  %v29 = alloca i32, align 4
  %v30 = alloca [8 x i8], align 1
  store <2 x double> zeroinitializer, ptr %v26, align 1
  store double 0x3FF0000000000000, ptr %v26, align 8
  %t0 = getelementptr inbounds i8, ptr %v26, i64 8
  store double 0x4000000000000000, ptr %t0, align 8
  %t1 = load <2 x double>, ptr %v26, align 1
  %t2 = call <4 x double> @"?widen@@YA?AU__m256d@@U__m128d@@@Z"(<2 x double> %t1)
  store <4 x double> %t2, ptr %v27, align 1
  store i32 50, ptr %v28, align 4
  %t3 = atomicrmw sub ptr %v28, i32 8 seq_cst, align 4
  store i32 %t3, ptr %v29, align 4
  call void @llvm.memset.p0.i64(ptr align 1 %v30, i8 0, i64 8, i1 false)
  %t4 = sext i32 1 to i64
  %t5 = getelementptr inbounds i8, ptr %v30, i64 %t4
  %t6 = trunc i32 3 to i8
  %t7 = sext i32 4 to i64
  call void @llvm.memset.p0.i64(ptr %t5, i8 %t6, i64 %t7, i1 true)
  %t8 = sext i32 0 to i64
  %t9 = mul i64 %t8, 8
  %t10 = getelementptr inbounds i8, ptr %v27, i64 %t9
  %t11 = load double, ptr %t10, align 8
  %t12 = fptosi double %t11 to i32
  %t13 = sext i32 1 to i64
  %t14 = mul i64 %t13, 8
  %t15 = getelementptr inbounds i8, ptr %v27, i64 %t14
  %t16 = load double, ptr %t15, align 8
  %t17 = fptosi double %t16 to i32
  %t18 = mul nsw i32 %t17, 10
  %t19 = add nsw i32 %t12, %t18
  %t20 = load i32, ptr %v29, align 4
  %t21 = load atomic volatile i32, ptr %v28 acquire, align 4
  %t22 = sub nsw i32 %t20, %t21
  %t23 = mul nsw i32 %t22, 100
  %t24 = add nsw i32 %t19, %t23
  %t25 = sext i32 1 to i64
  %t26 = getelementptr inbounds i8, ptr %v30, i64 %t25
  %t27 = load i8, ptr %t26, align 1
  %t28 = zext i8 %t27 to i32
  %t29 = mul nsw i32 %t28, 1000
  %t30 = add nsw i32 %t24, %t29
  %t31 = sext i32 4 to i64
  %t32 = getelementptr inbounds i8, ptr %v30, i64 %t31
  %t33 = load i8, ptr %t32, align 1
  %t34 = zext i8 %t33 to i32
  %t35 = mul nsw i32 %t34, 10000
  %t36 = add nsw i32 %t30, %t35
  %t37 = sext i32 5 to i64
  %t38 = getelementptr inbounds i8, ptr %v30, i64 %t37
  %t39 = load i8, ptr %t38, align 1
  %t40 = zext i8 %t39 to i32
  %t41 = add nsw i32 %t36, %t40
  %t42 = call i32 @"?dialects@@YAII@Z"(i32 7)
  %t43 = mul nsw i32 %t42, 100000
  %t44 = add nsw i32 %t41, %t43
  ret i32 %t44
}

define internal <4 x double> @"?widen@@YA?AU__m256d@@U__m128d@@@Z"(<2 x double> %a0) "target-features"="+cmov,+crc32,+cx16,+cx8,+fxsr,+mmx,+popcnt,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+avx" {
L0:
  %v20 = alloca <2 x double>, align 16
  store <2 x double> %a0, ptr %v20, align 1
  %t0 = load <2 x double>, ptr %v20, align 1
  %t1 = shufflevector <2 x double> %t0, <2 x double> zeroinitializer, <4 x i32> <i32 0, i32 1, i32 2, i32 3>
  ret <4 x double> %t1
}

define internal i32 @"?dialects@@YAII@Z"(i32 %a0) {
L0:
  %v22 = alloca i32, align 4
  %v24 = alloca i32, align 4
  store i32 %a0, ptr %v22, align 4
  store i32 0, ptr %v24, align 4
  %t0 = load i32, ptr %v22, align 4
  %t1 = call i32 asm sideeffect "mov$(l$) $($1, $0$|$0, $1$)", "=r,r,~{dirflag},~{fpsr},~{flags}"(i32 %t0)
  store i32 %t1, ptr %v24, align 4
  %t2 = load i32, ptr %v24, align 4
  ret i32 %t2
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

