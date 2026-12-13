target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f@G@UE@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v70 = alloca [16 x i8], align 8
  %v71 = alloca [16 x i8], align 8
  %v72 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v70, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v70, i8 0, i64 16, i1 false)
  %t0 = sitofp i32 2 to double
  store double %t0, ptr %v70, align 8
  %t1 = getelementptr inbounds i8, ptr %v70, i64 8
  %t2 = sitofp i32 3 to double
  store double %t2, ptr %t1, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v71, i8 0, i64 16, i1 false)
  store i32 3, ptr %m0, align 4
  %t3 = call zeroext i1 @"??$Slice@N$0?0$00@G@UE@@YA_NAEBU?$Mat@N$0?0$00$0A@$0?0$00@@AEBHAEAU?$Mat@N$0?0$0?0$0A@$0?0$0?0@@@Z"(ptr %v70, ptr %m0, ptr %v71)
  %t4 = sext i32 0 to i64
  %t5 = mul i64 %t4, 8
  %t6 = getelementptr inbounds i8, ptr %v71, i64 %t5
  %t7 = load double, ptr %t6, align 8
  %t8 = fptosi double %t7 to i32
  store i32 %t8, ptr %v72, align 4
  store i32 3, ptr %m1, align 4
  store i32 4, ptr %m2, align 4
  %t9 = call zeroext i1 @"??$Slice@N$0?0$00@G@UE@@YA_NAEBU?$Mat@N$0?0$00$0A@$0?0$00@@AEBH1AEAU?$Mat@N$0?0$0?0$0A@$0?0$0?0@@@Z"(ptr %v70, ptr %m1, ptr %m2, ptr %v71)
  %t10 = load i32, ptr %v72, align 4
  %t11 = mul nsw i32 %t10, 100
  %t12 = sext i32 0 to i64
  %t13 = mul i64 %t12, 8
  %t14 = getelementptr inbounds i8, ptr %v71, i64 %t13
  %t15 = load double, ptr %t14, align 8
  %t16 = fptosi double %t15 to i32
  %t17 = add nsw i32 %t11, %t16
  ret i32 %t17
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?f@G@UE@@YAHXZ"()
  ret i32 %t0
}

define linkonce_odr dso_local zeroext i1 @"??$Slice@N$0?0$00@G@UE@@YA_NAEBU?$Mat@N$0?0$00$0A@$0?0$00@@AEBHAEAU?$Mat@N$0?0$0?0$0A@$0?0$0?0@@@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v53 = alloca ptr, align 8
  %v54 = alloca ptr, align 8
  %v55 = alloca ptr, align 8
  store ptr %a0, ptr %v53, align 8
  store ptr %a1, ptr %v54, align 8
  store ptr %a2, ptr %v55, align 8
  %t0 = load ptr, ptr %v53, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load double, ptr %t3, align 8
  %t5 = load ptr, ptr %v54, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = sitofp i32 %t6 to double
  %t8 = fadd double %t4, %t7
  %t9 = load ptr, ptr %v55, align 8
  %t10 = sext i32 0 to i64
  %t11 = mul i64 %t10, 8
  %t12 = getelementptr inbounds i8, ptr %t9, i64 %t11
  store double %t8, ptr %t12, align 8
  ret i1 true
}

$"??$Slice@N$0?0$00@G@UE@@YA_NAEBU?$Mat@N$0?0$00$0A@$0?0$00@@AEBHAEAU?$Mat@N$0?0$0?0$0A@$0?0$0?0@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$Slice@N$0?0$00@G@UE@@YA_NAEBU?$Mat@N$0?0$00$0A@$0?0$00@@AEBH1AEAU?$Mat@N$0?0$0?0$0A@$0?0$0?0@@@Z"(ptr %a0, ptr %a1, ptr %a2, ptr %a3) comdat {
L0:
  %v61 = alloca ptr, align 8
  %v62 = alloca ptr, align 8
  %v63 = alloca ptr, align 8
  %v64 = alloca ptr, align 8
  store ptr %a0, ptr %v61, align 8
  store ptr %a1, ptr %v62, align 8
  store ptr %a2, ptr %v63, align 8
  store ptr %a3, ptr %v64, align 8
  %t0 = load ptr, ptr %v61, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load double, ptr %t3, align 8
  %t5 = load ptr, ptr %v62, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = sitofp i32 %t6 to double
  %t8 = fmul double %t4, %t7
  %t9 = load ptr, ptr %v63, align 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = sitofp i32 %t10 to double
  %t12 = fadd double %t8, %t11
  %t13 = load ptr, ptr %v64, align 8
  %t14 = sext i32 0 to i64
  %t15 = mul i64 %t14, 8
  %t16 = getelementptr inbounds i8, ptr %t13, i64 %t15
  store double %t12, ptr %t16, align 8
  ret i1 true
}

$"??$Slice@N$0?0$00@G@UE@@YA_NAEBU?$Mat@N$0?0$00$0A@$0?0$00@@AEBH1AEAU?$Mat@N$0?0$0?0$0A@$0?0$0?0@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

