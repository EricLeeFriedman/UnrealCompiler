target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v19 = alloca [5 x i32], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v19, i8 0, i64 20, i1 false)
  store i32 1, ptr %v19, align 4
  %t0 = getelementptr inbounds i8, ptr %v19, i64 12
  store i32 4, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v19, i64 16
  store i32 5, ptr %t1, align 4
  %t2 = call i32 @"??$f@$01@@YAHXZ"()
  %t3 = udiv i64 20, 4
  %t4 = trunc i64 %t3 to i32
  %t5 = mul nsw i32 %t4, 1000
  %t6 = add nsw i32 %t2, %t5
  %t7 = sext i32 3 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %v19, i64 %t8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t6, %t10
  %t12 = sext i32 4 to i64
  %t13 = mul i64 %t12, 4
  %t14 = getelementptr inbounds i8, ptr %v19, i64 %t13
  %t15 = load i32, ptr %t14, align 4
  %t16 = mul nsw i32 %t15, 10
  %t17 = add nsw i32 %t11, %t16
  ret i32 %t17
}

define linkonce_odr dso_local i32 @"??$f@$01@@YAHXZ"() comdat {
L0:
  %v16 = alloca [1 x i32], align 4
  %v17 = alloca [3 x i32], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v16, i8 0, i64 4, i1 false)
  store i32 7, ptr %v16, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v17, i8 0, i64 12, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v17, i64 8
  store i32 5, ptr %t0, align 4
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %v16, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 2 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %v17, i64 %t6
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t4, %t8
  %t10 = udiv i64 12, 4
  %t11 = trunc i64 %t10 to i32
  %t12 = mul nsw i32 %t11, 100
  %t13 = add nsw i32 %t9, %t12
  ret i32 %t13
}

$"??$f@$01@@YAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

