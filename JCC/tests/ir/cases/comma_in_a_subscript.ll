target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v16 = alloca [4 x i32], align 4
  %v17 = alloca i32, align 4
  %v18 = alloca i32, align 4
  %v19 = alloca ptr, align 8
  %v20 = alloca i32, align 4
  %v21 = alloca [1 x i8], align 1
  %v22 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v16, i8 0, i64 16, i1 false)
  store i32 10, ptr %v16, align 4
  %t0 = getelementptr inbounds i8, ptr %v16, i64 4
  store i32 20, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v16, i64 8
  store i32 30, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v16, i64 12
  store i32 40, ptr %t2, align 4
  store i32 0, ptr %v17, align 4
  %t3 = load i32, ptr %v17, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %v17, align 4
  %t5 = load i32, ptr %v17, align 4
  %t6 = add nsw i32 %t5, 1
  %t7 = sext i32 %t6 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %v16, i64 %t8
  %t10 = load i32, ptr %t9, align 4
  store i32 %t10, ptr %v18, align 4
  store ptr %v16, ptr %v19, align 8
  %t11 = load ptr, ptr %v19, align 8
  %t12 = load i32, ptr %v17, align 4
  %t13 = add nsw i32 %t12, 1
  store i32 %t13, ptr %v17, align 4
  %t14 = sext i32 0 to i64
  %t15 = mul i64 %t14, 4
  %t16 = getelementptr inbounds i8, ptr %t11, i64 %t15
  %t17 = load i32, ptr %t16, align 4
  store i32 %t17, ptr %v20, align 4
  %t18 = call i32 @"??QS@@QEAAHH@Z"(ptr %v21, i32 5)
  %t19 = sext i32 %t18 to i64
  %t20 = mul i64 %t19, 4
  %t21 = getelementptr inbounds i8, ptr %v16, i64 %t20
  %t22 = load i32, ptr %t21, align 4
  store i32 %t22, ptr %v22, align 4
  %t23 = load i32, ptr %v18, align 4
  %t24 = load i32, ptr %v20, align 4
  %t25 = add nsw i32 %t23, %t24
  %t26 = load i32, ptr %v22, align 4
  %t27 = add nsw i32 %t25, %t26
  %t28 = load i32, ptr %v17, align 4
  %t29 = add nsw i32 %t27, %t28
  ret i32 %t29
}

define linkonce_odr dso_local i32 @"??QS@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v13 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v13, align 4
  ret i32 2
}

$"??QS@@QEAAHH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

