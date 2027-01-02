target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"run"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %v12 = alloca i32, align 4
  %v14 = alloca i32, align 4
  %v15 = alloca ptr, align 8
  %v16 = alloca double, align 8
  store i32 5, ptr %v12, align 4
  %t0 = load i32, ptr %v12, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = call ptr @llvm.stacksave.p0()
  store ptr %t3, ptr %m0, align 8
  %v13 = alloca i8, i64 %t2, align 16
  call void @llvm.memset.p0.i64(ptr align 16 %v13, i8 0, i64 %t2, i1 false)
  store i32 0, ptr %m1, align 4
  %t4 = load i32, ptr %m1, align 4
  store i32 %t4, ptr %v14, align 4
  store ptr null, ptr %m2, align 8
  %t5 = load ptr, ptr %m2, align 8
  store ptr %t5, ptr %v15, align 8
  store double 0.0, ptr %m3, align 8
  %t6 = load double, ptr %m3, align 8
  store double %t6, ptr %v16, align 8
  %t7 = sext i32 1 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %v13, i64 %t8
  store i32 7, ptr %t9, align 4
  %t10 = sext i32 0 to i64
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr %v13, i64 %t11
  %t13 = load i32, ptr %t12, align 4
  %t14 = sext i32 1 to i64
  %t15 = mul i64 %t14, 4
  %t16 = getelementptr inbounds i8, ptr %v13, i64 %t15
  %t17 = load i32, ptr %t16, align 4
  %t18 = mul nsw i32 %t17, 10
  %t19 = add nsw i32 %t13, %t18
  %t20 = sext i32 4 to i64
  %t21 = mul i64 %t20, 4
  %t22 = getelementptr inbounds i8, ptr %v13, i64 %t21
  %t23 = load i32, ptr %t22, align 4
  %t24 = add nsw i32 %t19, %t23
  %t25 = load i32, ptr %v14, align 4
  %t26 = add nsw i32 %t24, %t25
  %t27 = load ptr, ptr %v15, align 8
  %t28 = icmp eq ptr %t27, null
  %t29 = zext i1 %t28 to i32
  %t30 = mul nsw i32 %t29, 100
  %t31 = add nsw i32 %t26, %t30
  %t32 = load double, ptr %v16, align 8
  %t33 = fptosi double %t32 to i32
  %t34 = add nsw i32 %t31, %t33
  %t35 = load ptr, ptr %m0, align 8
  call void @llvm.stackrestore.p0(ptr %t35)
  ret i32 %t34
}

declare ptr @llvm.stacksave.p0()

declare void @llvm.stackrestore.p0(ptr)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

