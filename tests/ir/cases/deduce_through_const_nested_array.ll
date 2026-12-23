target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v26 = alloca [2 x [2 x i32]], align 4
  %v27 = alloca [48 x i8], align 4
  %v28 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v26, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v26, i8 0, i64 8, i1 false)
  store i32 7, ptr %v26, align 4
  %t0 = getelementptr inbounds i8, ptr %v26, i64 4
  store i32 8, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v26, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  store i32 9, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 10, ptr %t2, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v27, i8 0, i64 48, i1 false)
  %t3 = call i32 @"??$set@$$BY111H@?$Holder@$$BY2211H@@QEAAIAEAY111$$CBH@Z"(ptr %v27, ptr %v26)
  store i32 %t3, ptr %v28, align 4
  %t4 = load i32, ptr %v28, align 4
  %t5 = mul i32 %t4, 100
  %t6 = sext i32 0 to i64
  %t7 = mul i64 %t6, 16
  %t8 = getelementptr inbounds i8, ptr %v27, i64 %t7
  %t9 = sext i32 0 to i64
  %t10 = mul i64 %t9, 8
  %t11 = getelementptr inbounds i8, ptr %t8, i64 %t10
  %t12 = sext i32 0 to i64
  %t13 = mul i64 %t12, 4
  %t14 = getelementptr inbounds i8, ptr %t11, i64 %t13
  %t15 = load i32, ptr %t14, align 4
  %t16 = add i32 %t5, %t15
  ret i32 %t16
}

define linkonce_odr dso_local i32 @"??$set@$$BY111H@?$Holder@$$BY2211H@@QEAAIAEAY111$$CBH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %v22, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call i32 @"??$fill@$$BY111H@@YAIQEAY111HAEAY111$$CBH@Z"(ptr %t1, ptr %t0)
  ret i32 %t2
}

$"??$set@$$BY111H@?$Holder@$$BY2211H@@QEAAIAEAY111$$CBH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$fill@$$BY111H@@YAIQEAY111HAEAY111$$CBH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v12 = alloca ptr, align 8
  %v13 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  store ptr %a1, ptr %v13, align 8
  %t0 = load ptr, ptr %v13, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = sext i32 0 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %t3, i64 %t5
  %t7 = load i32, ptr %t6, align 4
  %t8 = load ptr, ptr %v12, align 8
  %t9 = sext i32 0 to i64
  %t10 = mul i64 %t9, 16
  %t11 = getelementptr inbounds i8, ptr %t8, i64 %t10
  %t12 = sext i32 0 to i64
  %t13 = mul i64 %t12, 8
  %t14 = getelementptr inbounds i8, ptr %t11, i64 %t13
  %t15 = sext i32 0 to i64
  %t16 = mul i64 %t15, 4
  %t17 = getelementptr inbounds i8, ptr %t14, i64 %t16
  store i32 %t7, ptr %t17, align 4
  %t18 = udiv i64 16, 4
  %t19 = trunc i64 %t18 to i32
  ret i32 %t19
}

$"??$fill@$$BY111H@@YAIQEAY111HAEAY111$$CBH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

