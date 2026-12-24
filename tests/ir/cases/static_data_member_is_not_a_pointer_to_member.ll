target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v104 = alloca i32, align 4
  %v105 = alloca [14 x i32], align 4
  %v106 = alloca i32, align 4
  store i32 0, ptr %v104, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v105, i8 0, i64 56, i1 false)
  %t0 = trunc i64 2 to i32
  store i32 %t0, ptr %v105, align 4
  %t1 = getelementptr inbounds i8, ptr %v105, i64 4
  %t2 = trunc i64 2 to i32
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %v105, i64 8
  %t4 = trunc i64 1 to i32
  store i32 %t4, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %v105, i64 12
  %t6 = trunc i64 2 to i32
  store i32 %t6, ptr %t5, align 4
  %t7 = getelementptr inbounds i8, ptr %v105, i64 16
  %t8 = trunc i64 2 to i32
  store i32 %t8, ptr %t7, align 4
  %t9 = getelementptr inbounds i8, ptr %v105, i64 20
  %t10 = trunc i64 2 to i32
  store i32 %t10, ptr %t9, align 4
  %t11 = getelementptr inbounds i8, ptr %v105, i64 24
  %t12 = trunc i64 2 to i32
  store i32 %t12, ptr %t11, align 4
  %t13 = getelementptr inbounds i8, ptr %v105, i64 28
  %t14 = trunc i64 2 to i32
  store i32 %t14, ptr %t13, align 4
  %t15 = getelementptr inbounds i8, ptr %v105, i64 32
  %t16 = trunc i64 1 to i32
  store i32 %t16, ptr %t15, align 4
  %t17 = getelementptr inbounds i8, ptr %v105, i64 36
  %t18 = trunc i64 2 to i32
  store i32 %t18, ptr %t17, align 4
  %t19 = getelementptr inbounds i8, ptr %v105, i64 40
  %t20 = trunc i64 2 to i32
  store i32 %t20, ptr %t19, align 4
  %t21 = getelementptr inbounds i8, ptr %v105, i64 44
  %t22 = trunc i64 1 to i32
  store i32 %t22, ptr %t21, align 4
  %t23 = getelementptr inbounds i8, ptr %v105, i64 48
  %t24 = zext i1 true to i32
  store i32 %t24, ptr %t23, align 4
  %t25 = getelementptr inbounds i8, ptr %v105, i64 52
  %t26 = zext i1 false to i32
  store i32 %t26, ptr %t25, align 4
  store ptr %v105, ptr %m0, align 8
  %t27 = getelementptr inbounds i8, ptr %v105, i64 56
  store ptr %t27, ptr %m1, align 8
  br label %L1
L1:
  %t28 = load ptr, ptr %m0, align 8
  %t29 = load ptr, ptr %m1, align 8
  %t30 = icmp ne ptr %t28, %t29
  br i1 %t30, label %L2, label %L4
L2:
  %t31 = load ptr, ptr %m0, align 8
  %t32 = load i32, ptr %t31, align 4
  store i32 %t32, ptr %v106, align 4
  %t33 = load i32, ptr %v104, align 4
  %t34 = mul nsw i32 %t33, 3
  %t35 = load i32, ptr %v106, align 4
  %t36 = add nsw i32 %t34, %t35
  store i32 %t36, ptr %v104, align 4
  br label %L3
L3:
  %t37 = load ptr, ptr %m0, align 8
  %t38 = getelementptr inbounds i8, ptr %t37, i64 4
  store ptr %t38, ptr %m0, align 8
  br label %L1
L4:
  %t39 = load i32, ptr %v104, align 4
  ret i32 %t39
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

