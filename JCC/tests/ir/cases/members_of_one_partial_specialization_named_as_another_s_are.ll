target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v66 = alloca [6 x float], align 4
  %v67 = alloca [16 x i8], align 8
  %v68 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v66, i8 0, i64 24, i1 false)
  %t0 = sitofp i32 1 to float
  store float %t0, ptr %v66, align 4
  %t1 = getelementptr inbounds i8, ptr %v66, i64 4
  %t2 = sitofp i32 2 to float
  store float %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %v66, i64 8
  %t4 = sitofp i32 3 to float
  store float %t4, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %v66, i64 12
  %t6 = sitofp i32 4 to float
  store float %t6, ptr %t5, align 4
  %t7 = getelementptr inbounds i8, ptr %v66, i64 16
  %t8 = sitofp i32 5 to float
  store float %t8, ptr %t7, align 4
  %t9 = getelementptr inbounds i8, ptr %v66, i64 20
  %t10 = sitofp i32 6 to float
  store float %t10, ptr %t9, align 4
  %t11 = call ptr @"??0?$Lex@$00M$S@@QEAA@HHPEAM@Z"(ptr %v67, i32 2, i32 3, ptr %v66)
  %t12 = call ptr @"??0?$Lex@$00M$01$02@@QEAA@PEAM@Z"(ptr %v68, ptr %v66)
  %t13 = call ptr @"??R?$Lex@$00M$S@@QEAAAEAMHH@Z"(ptr %v67, i32 1, i32 2)
  %t14 = load float, ptr %t13, align 4
  %t15 = fptosi float %t14 to i32
  %t16 = call ptr @"??R?$Lex@$00M$01$02@@QEAAAEAMHH@Z"(ptr %v68, i32 1, i32 1)
  %t17 = load float, ptr %t16, align 4
  %t18 = fptosi float %t17 to i32
  %t19 = mul nsw i32 %t18, 10
  %t20 = add nsw i32 %t15, %t19
  %t21 = call i32 @"?cols@?$Lex@$00M$S@@QEBAHXZ"(ptr %v67)
  %t22 = mul nsw i32 %t21, 100
  %t23 = add nsw i32 %t20, %t22
  ret i32 %t23
}

define linkonce_odr dso_local ptr @"??0?$Lex@$00M$S@@QEAA@HHPEAM@Z"(ptr %this, i32 %a0, i32 %a1, ptr %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v44 = alloca i32, align 4
  %v45 = alloca i32, align 4
  %v46 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v44, align 4
  store i32 %a1, ptr %v45, align 4
  store ptr %a2, ptr %v46, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v44, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load i32, ptr %v45, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %t1, i64 8
  %t6 = load ptr, ptr %v46, align 8
  store ptr %t6, ptr %t5, align 8
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0?$Lex@$00M$S@@QEAA@HHPEAM@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Lex@$00M$01$02@@QEAA@PEAM@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v57, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v57, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 3, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$Lex@$00M$01$02@@QEAA@PEAM@Z" = comdat any

define linkonce_odr dso_local ptr @"??R?$Lex@$00M$S@@QEAAAEAMHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v49 = alloca i32, align 4
  %v50 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v49, align 4
  store i32 %a1, ptr %v50, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load i32, ptr %v50, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = load i32, ptr %v49, align 4
  %t8 = mul nsw i32 %t6, %t7
  %t9 = add nsw i32 %t3, %t8
  %t10 = sext i32 %t9 to i64
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr %t2, i64 %t11
  ret ptr %t12
}

$"??R?$Lex@$00M$S@@QEAAAEAMHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??R?$Lex@$00M$01$02@@QEAAAEAMHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v62 = alloca i32, align 4
  %v63 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v62, align 4
  store i32 %a1, ptr %v63, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %v63, align 4
  %t3 = load i32, ptr %v62, align 4
  %t4 = mul nsw i32 3, %t3
  %t5 = add nsw i32 %t2, %t4
  %t6 = sext i32 %t5 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %t1, i64 %t7
  ret ptr %t8
}

$"??R?$Lex@$00M$01$02@@QEAAAEAMHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?cols@?$Lex@$00M$S@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

$"?cols@?$Lex@$00M$S@@QEBAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

