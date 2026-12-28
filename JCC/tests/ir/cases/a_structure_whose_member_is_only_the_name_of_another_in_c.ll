target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"run"() {
L0:
  %v40 = alloca [12 x i8], align 4
  %v41 = alloca [8 x i8], align 8
  %v42 = alloca [16 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v42, i8 0, i64 16, i1 false)
  store i32 1, ptr %v42, align 4
  %t0 = trunc i64 12 to i32
  store i32 %t0, ptr %v40, align 4
  %t1 = getelementptr inbounds i8, ptr %v40, i64 4
  store i32 5, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v40, i64 8
  store i32 7, ptr %t2, align 4
  store i64 12884901892, ptr %v41, align 8
  %t3 = getelementptr inbounds i8, ptr %v42, i64 8
  store i32 9, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %v42, i64 12
  store i32 3, ptr %t4, align 4
  %t5 = call i32 @"get"(ptr %v40)
  %t6 = mul nsw i32 %t5, 1000
  %t7 = getelementptr inbounds i8, ptr %v40, i64 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul nsw i32 %t8, 100
  %t10 = add nsw i32 %t6, %t9
  %t11 = getelementptr inbounds i8, ptr %v41, i64 4
  %t12 = load i32, ptr %t11, align 4
  %t13 = mul nsw i32 %t12, 10
  %t14 = add nsw i32 %t10, %t13
  %t15 = load i32, ptr %v41, align 4
  %t16 = add nsw i32 %t14, %t15
  %t17 = getelementptr inbounds i8, ptr %v42, i64 8
  %t18 = load i32, ptr %t17, align 4
  %t19 = add nsw i32 %t16, %t18
  %t20 = load i32, ptr %v42, align 4
  %t21 = add nsw i32 %t19, %t20
  %t22 = getelementptr inbounds i8, ptr %v42, i64 12
  %t23 = load i32, ptr %t22, align 4
  %t24 = add nsw i32 %t21, %t23
  %t25 = trunc i64 16 to i32
  %t26 = add nsw i32 %t24, %t25
  ret i32 %t26
}

define internal i32 @"get"(ptr %a0) {
L0:
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %v37, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

