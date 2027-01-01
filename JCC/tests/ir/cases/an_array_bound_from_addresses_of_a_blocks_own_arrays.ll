target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?first@@3UBegin@@B" = comdat any

@"?first@@3UBegin@@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

$"?last@@3UEnd@@B" = comdat any

@"?last@@3UEnd@@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

$"?count@@3USize@@B" = comdat any

@"?count@@3USize@@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

define dso_local i32 @"?g@@YAHXZ"() {
L0:
  %v43 = alloca i64, align 8
  %v44 = alloca [5 x i32], align 4
  %v45 = alloca [3 x i32], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v44, i8 0, i64 20, i1 false)
  store i32 2, ptr %v44, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v45, i8 0, i64 12, i1 false)
  store i32 1, ptr %v45, align 4
  %t0 = udiv i64 20, 4
  %t1 = sext i32 100 to i64
  %t2 = mul i64 %t0, %t1
  %t3 = udiv i64 12, 4
  %t4 = sext i32 10 to i64
  %t5 = mul i64 %t3, %t4
  %t6 = add i64 %t2, %t5
  %t7 = trunc i64 %t6 to i32
  %t8 = sext i32 0 to i64
  %t9 = mul i64 %t8, 4
  %t10 = getelementptr inbounds i8, ptr %v44, i64 %t9
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t7, %t11
  %t13 = sext i32 0 to i64
  %t14 = mul i64 %t13, 4
  %t15 = getelementptr inbounds i8, ptr %v45, i64 %t14
  %t16 = load i32, ptr %t15, align 4
  %t17 = add nsw i32 %t12, %t16
  ret i32 %t17
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f@H@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"?g@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"??$f@H@@YAHXZ"() comdat {
L0:
  %v37 = alloca [3 x i32], align 4
  %v38 = alloca i64, align 8
  %v39 = alloca [3 x i32], align 4
  %v40 = alloca [4 x i32], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v37, i8 0, i64 12, i1 false)
  store i32 1, ptr %v37, align 4
  %t0 = getelementptr inbounds i8, ptr %v37, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v37, i64 8
  store i32 3, ptr %t1, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v39, i8 0, i64 12, i1 false)
  store i32 4, ptr %v39, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v40, i8 0, i64 16, i1 false)
  %t2 = udiv i64 12, 4
  %t3 = sext i32 100 to i64
  %t4 = mul i64 %t2, %t3
  %t5 = udiv i64 16, 4
  %t6 = sext i32 10 to i64
  %t7 = mul i64 %t5, %t6
  %t8 = add i64 %t4, %t7
  %t9 = trunc i64 %t8 to i32
  %t10 = sext i32 0 to i64
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr %v39, i64 %t11
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t9, %t13
  ret i32 %t14
}

$"??$f@H@@YAHXZ" = comdat any

@"static.42.0" = internal global [10 x i8] zeroinitializer, align 2

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

