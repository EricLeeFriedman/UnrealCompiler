target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v17 = alloca [3 x i32], align 4
  %v18 = alloca [2 x [3 x i32]], align 4
  %v19 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v17, i8 0, i64 12, i1 false)
  store i32 1, ptr %v17, align 4
  %t0 = getelementptr inbounds i8, ptr %v17, i64 4
  store i32 20, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v17, i64 8
  store i32 3, ptr %t1, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v18, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v18, i8 0, i64 12, i1 false)
  store i32 1, ptr %v18, align 4
  %t2 = getelementptr inbounds i8, ptr %v18, i64 4
  store i32 2, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v18, i64 8
  store i32 3, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %v18, i64 12
  call void @llvm.memset.p0.i64(ptr align 4 %t4, i8 0, i64 12, i1 false)
  store i32 4, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  store i32 50, ptr %t5, align 4
  %t6 = getelementptr inbounds i8, ptr %t4, i64 8
  store i32 6, ptr %t6, align 4
  store ptr %v17, ptr %v19, align 8
  %t7 = sext i32 0 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %v17, i64 %t8
  store i32 5, ptr %t9, align 4
  %t10 = call i32 @"??$second@$$BY02H@@YAHAEAY02H@Z"(ptr %v17)
  %t11 = sext i32 1 to i64
  %t12 = mul i64 %t11, 12
  %t13 = getelementptr inbounds i8, ptr %v18, i64 %t12
  %t14 = sext i32 1 to i64
  %t15 = mul i64 %t14, 4
  %t16 = getelementptr inbounds i8, ptr %t13, i64 %t15
  %t17 = load i32, ptr %t16, align 4
  %t18 = add nsw i32 %t10, %t17
  %t19 = load ptr, ptr %v19, align 8
  %t20 = sext i32 0 to i64
  %t21 = mul i64 %t20, 4
  %t22 = getelementptr inbounds i8, ptr %t19, i64 %t21
  %t23 = load i32, ptr %t22, align 4
  %t24 = add nsw i32 %t18, %t23
  ret i32 %t24
}

define linkonce_odr dso_local i32 @"??$second@$$BY02H@@YAHAEAY02H@Z"(ptr %a0) comdat {
L0:
  %v12 = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  store ptr %t0, ptr %v15, align 8
  %t1 = load ptr, ptr %v15, align 8
  %t2 = sext i32 1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  ret i32 %t5
}

$"??$second@$$BY02H@@YAHAEAY02H@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

