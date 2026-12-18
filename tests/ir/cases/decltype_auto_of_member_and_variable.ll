target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g@@3HA" = dso_local global i32 5, align 4

define dso_local ptr @"?ref@@YAAEAHXZ"() {
L0:
  ret ptr @"?g@@3HA"
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v18 = alloca [8 x i8], align 4
  %v19 = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  %v22 = alloca i32, align 4
  %v23 = alloca i32, align 4
  %v24 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v18, i8 0, i64 8, i1 false)
  store i32 3, ptr %v18, align 4
  %t0 = getelementptr inbounds i8, ptr %v18, i64 4
  store i32 4, ptr %t0, align 4
  store ptr %v18, ptr %v19, align 8
  %t1 = call ptr @"?ref@@YAAEAHXZ"()
  store ptr %t1, ptr %v20, align 8
  %t2 = load ptr, ptr %v20, align 8
  store ptr %t2, ptr %v21, align 8
  %t3 = load i32, ptr %v18, align 4
  store i32 %t3, ptr %v22, align 4
  %t4 = load ptr, ptr %v19, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load i32, ptr %t5, align 4
  store i32 %t6, ptr %v23, align 4
  store ptr %v18, ptr %v24, align 8
  %t7 = load ptr, ptr %v21, align 8
  store i32 10, ptr %t7, align 4
  %t8 = load ptr, ptr %v24, align 8
  store i32 7, ptr %t8, align 4
  %t9 = load i32, ptr @"?g@@3HA", align 4
  %t10 = mul nsw i32 %t9, 1000
  %t11 = load i32, ptr %v22, align 4
  %t12 = mul nsw i32 %t11, 100
  %t13 = add nsw i32 %t10, %t12
  %t14 = load i32, ptr %v23, align 4
  %t15 = mul nsw i32 %t14, 10
  %t16 = add nsw i32 %t13, %t15
  %t17 = load i32, ptr %v18, align 4
  %t18 = add nsw i32 %t16, %t17
  ret i32 %t18
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

