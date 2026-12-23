target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?take@@YAXAEBIPEAI@Z"(ptr %a0, ptr %a1) {
L0:
  %v11 = alloca ptr, align 8
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v11, align 8
  store ptr %a1, ptr %v12, align 8
  %t0 = load ptr, ptr %v11, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v12, align 8
  store i32 %t1, ptr %t2, align 4
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [4 x i8], align 4
  %v15 = alloca i32, align 4
  %v16 = alloca i32, align 4
  %v17 = alloca ptr, align 8
  %v18 = alloca i32, align 4
  %v19 = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  store i32 7, ptr %v15, align 4
  store i32 0, ptr %v16, align 4
  %t0 = load i32, ptr %v15, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = load i32, ptr %v15, align 4
  store i32 %t1, ptr %m1, align 4
  call void @"?take@@YAXAEBIPEAI@Z"(ptr %m1, ptr %v16)
  %t2 = load i32, ptr %v15, align 4
  %t3 = sitofp i32 %t2 to float
  store float %t3, ptr %m2, align 4
  store ptr %m2, ptr %v17, align 8
  %t4 = load i32, ptr %v15, align 4
  store i32 %t4, ptr %m3, align 4
  %t5 = load i32, ptr %m3, align 4
  %t6 = add i32 %t5, 1
  store i32 %t6, ptr %v18, align 4
  %t7 = load i32, ptr %v15, align 4
  %t8 = sext i32 %t7 to i64
  store i64 %t8, ptr %m4, align 8
  store ptr %m4, ptr %v19, align 8
  %t9 = load i32, ptr %v15, align 4
  %t10 = add nsw i32 %t9, 2
  store i32 %t10, ptr %m5, align 4
  store ptr %m5, ptr %v20, align 8
  store i32 100, ptr %v15, align 4
  %t11 = load i32, ptr %v16, align 4
  %t12 = mul i32 %t11, 10000
  %t13 = load ptr, ptr %v17, align 8
  %t14 = load float, ptr %t13, align 4
  %t15 = fptosi float %t14 to i32
  %t16 = mul nsw i32 %t15, 1000
  %t17 = add i32 %t12, %t16
  %t18 = load i32, ptr %v18, align 4
  %t19 = mul i32 %t18, 10
  %t20 = add i32 %t17, %t19
  %t21 = load ptr, ptr %v19, align 8
  %t22 = load i64, ptr %t21, align 8
  %t23 = trunc i64 %t22 to i32
  %t24 = add i32 %t20, %t23
  %t25 = load ptr, ptr %v20, align 8
  %t26 = load i32, ptr %t25, align 4
  %t27 = add i32 %t24, %t26
  ret i32 %t27
}

