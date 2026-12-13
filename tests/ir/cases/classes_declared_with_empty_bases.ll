target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v52 = alloca i32, align 4
  %v53 = alloca [16 x i8], align 8
  %t0 = trunc i64 4 to i32
  %t1 = ptrtoint ptr null to i64
  %t2 = trunc i64 %t1 to i32
  %t3 = mul nsw i32 %t2, 3
  %t4 = add nsw i32 %t0, %t3
  store i32 %t4, ptr %v52, align 4
  %t5 = load i32, ptr %v52, align 4
  %t6 = mul nsw i32 %t5, 31
  %t7 = trunc i64 8 to i32
  %t8 = add nsw i32 %t6, %t7
  %t9 = getelementptr inbounds i8, ptr null, i64 4
  %t10 = ptrtoint ptr %t9 to i64
  %t11 = trunc i64 %t10 to i32
  %t12 = mul nsw i32 %t11, 3
  %t13 = add nsw i32 %t8, %t12
  store i32 %t13, ptr %v52, align 4
  %t14 = load i32, ptr %v52, align 4
  %t15 = mul nsw i32 %t14, 31
  %t16 = trunc i64 1 to i32
  %t17 = add nsw i32 %t15, %t16
  %t18 = trunc i64 16 to i32
  %t19 = mul nsw i32 %t18, 3
  %t20 = add nsw i32 %t17, %t19
  store i32 %t20, ptr %v52, align 4
  %t21 = load i32, ptr %v52, align 4
  %t22 = mul nsw i32 %t21, 31
  %t23 = trunc i64 16 to i32
  %t24 = add nsw i32 %t22, %t23
  %t25 = trunc i64 13 to i32
  %t26 = mul nsw i32 %t25, 3
  %t27 = add nsw i32 %t24, %t26
  %t28 = getelementptr inbounds i8, ptr null, i64 5
  %t29 = ptrtoint ptr %t28 to i64
  %t30 = trunc i64 %t29 to i32
  %t31 = mul nsw i32 %t30, 5
  %t32 = add nsw i32 %t27, %t31
  store i32 %t32, ptr %v52, align 4
  %t33 = load i32, ptr %v52, align 4
  %t34 = mul nsw i32 %t33, 31
  %t35 = trunc i64 1 to i32
  %t36 = add nsw i32 %t34, %t35
  %t37 = trunc i64 8 to i32
  %t38 = mul nsw i32 %t37, 3
  %t39 = add nsw i32 %t36, %t38
  %t40 = getelementptr inbounds i8, ptr null, i64 4
  %t41 = ptrtoint ptr %t40 to i64
  %t42 = trunc i64 %t41 to i32
  %t43 = mul nsw i32 %t42, 5
  %t44 = add nsw i32 %t39, %t43
  store i32 %t44, ptr %v52, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v53, i8 0, i64 16, i1 false)
  store ptr @"??_7V@@6B@", ptr %v53, align 8
  store ptr @"??_7Polymorphic@@6B@", ptr %v53, align 8
  %t45 = getelementptr inbounds i8, ptr %v53, i64 8
  store i32 4, ptr %t45, align 4
  %t46 = load i32, ptr %v52, align 4
  %t47 = mul nsw i32 %t46, 31
  %t48 = load ptr, ptr %v53, align 8
  %t49 = getelementptr inbounds ptr, ptr %t48, i64 0
  %t50 = load ptr, ptr %t49, align 8
  %t51 = call i32 %t50(ptr %v53)
  %t52 = add nsw i32 %t47, %t51
  %t53 = getelementptr inbounds i8, ptr %v53, i64 8
  %t54 = load i32, ptr %t53, align 4
  %t55 = add nsw i32 %t52, %t54
  ret i32 %t55
}

@"??_7V@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?f@V@@UEAAHXZ"], comdat, align 8

$"??_7V@@6B@" = comdat any

@"??_7Polymorphic@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?f@V@@UEAAHXZ"], comdat, align 8

$"??_7Polymorphic@@6B@" = comdat any

define linkonce_odr dso_local i32 @"?f@V@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?f@V@@UEAAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

