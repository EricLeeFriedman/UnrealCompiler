target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?g@@YAHXZ"() {
L0:
  %v23 = alloca [5 x i32], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v23, i8 0, i64 20, i1 false)
  %t0 = sext i32 3 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr %v23, i64 %t1
  store i32 7, ptr %t2, align 4
  %t3 = sext i32 3 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %v23, i64 %t4
  %t6 = load i32, ptr %t5, align 4
  ret i32 %t6
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v25 = alloca [5 x i32], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v25, i8 0, i64 20, i1 false)
  %t0 = call i32 @"??$f@H@@YAHPEAH@Z"(ptr %v25)
  %t1 = call i32 @"?g@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"??$f@H@@YAHPEAH@Z"(ptr %a0) comdat {
L0:
  %v19 = alloca ptr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %v19, align 8
  %t1 = sext i32 3 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  store i32 7, ptr %t3, align 4
  %t4 = load ptr, ptr %v19, align 8
  %t5 = sext i32 2 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %t4, i64 %t6
  store i32 0, ptr %t7, align 4
  %t8 = load ptr, ptr %v19, align 8
  %t9 = sext i32 3 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %t8, i64 %t10
  %t12 = load i32, ptr %t11, align 4
  %t13 = mul nsw i32 %t12, 10
  %t14 = load ptr, ptr %v19, align 8
  %t15 = sext i32 2 to i64
  %t16 = mul i64 %t15, 4
  %t17 = getelementptr inbounds i8, ptr %t14, i64 %t16
  %t18 = load i32, ptr %t17, align 4
  %t19 = add nsw i32 %t13, %t18
  ret i32 %t19
}

$"??$f@H@@YAHPEAH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

