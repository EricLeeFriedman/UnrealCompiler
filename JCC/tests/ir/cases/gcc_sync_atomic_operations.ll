target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v17 = alloca [16 x i8], align 8
  %v18 = alloca i32, align 4
  %v19 = alloca i64, align 8
  %v20 = alloca i64, align 8
  %v21 = alloca i64, align 8
  %v22 = alloca i64, align 8
  %v23 = alloca i32, align 4
  %v24 = alloca i8, align 1
  %v25 = alloca i32, align 4
  %v26 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v17, i8 0, i64 16, i1 false)
  %t0 = sext i32 3 to i64
  store i64 %t0, ptr %v17, align 8
  store i32 0, ptr %v18, align 4
  %t1 = sext i32 1 to i64
  %t2 = atomicrmw sub ptr %v17, i64 %t1 seq_cst, align 8
  store i64 %t2, ptr %v19, align 8
  %t3 = sext i32 5 to i64
  %t4 = atomicrmw add ptr %v17, i64 %t3 seq_cst, align 8
  store i64 %t4, ptr %v20, align 8
  %t5 = sext i32 1 to i64
  %t6 = atomicrmw sub ptr %v17, i64 %t5 seq_cst, align 8
  %t7 = sext i32 0 to i64
  %t8 = icmp ugt i64 %t6, %t7
  br i1 %t8, label %L1, label %L2
L1:
  %t9 = load i64, ptr %v19, align 8
  %t10 = sext i32 100 to i64
  %t11 = add i64 %t9, %t10
  store i64 %t11, ptr %v19, align 8
  br label %L2
L2:
  %t12 = sext i32 2 to i64
  %t13 = atomicrmw add ptr %v17, i64 %t12 seq_cst, align 8
  %t14 = add i64 %t13, %t12
  store i64 %t14, ptr %v21, align 8
  %t15 = sext i32 1 to i64
  %t16 = atomicrmw sub ptr %v17, i64 %t15 seq_cst, align 8
  %t17 = sub i64 %t16, %t15
  store i64 %t17, ptr %v22, align 8
  %t18 = cmpxchg ptr %v18, i32 0, i32 7 seq_cst seq_cst, align 4
  %t19 = extractvalue { i32, i1 } %t18, 0
  store i32 %t19, ptr %v23, align 4
  %t20 = cmpxchg ptr %v18, i32 7, i32 9 seq_cst seq_cst, align 4
  %t21 = extractvalue { i32, i1 } %t20, 1
  %t22 = zext i1 %t21 to i8
  store i8 %t22, ptr %v24, align 1
  %t23 = atomicrmw xchg ptr %v18, i32 4 seq_cst, align 4
  store i32 %t23, ptr %v25, align 4
  %t24 = atomicrmw or ptr %v18, i32 16 seq_cst, align 4
  %t25 = atomicrmw and ptr %v18, i32 20 seq_cst, align 4
  %t26 = and i32 %t25, 20
  store i32 %t26, ptr %v26, align 4
  %t27 = load i64, ptr %v19, align 8
  %t28 = load i64, ptr %v20, align 8
  %t29 = add i64 %t27, %t28
  %t30 = load i64, ptr %v21, align 8
  %t31 = add i64 %t29, %t30
  %t32 = load i64, ptr %v22, align 8
  %t33 = add i64 %t31, %t32
  %t34 = load i32, ptr %v23, align 4
  %t35 = sext i32 %t34 to i64
  %t36 = add i64 %t33, %t35
  %t37 = load i8, ptr %v24, align 1
  %t38 = trunc i8 %t37 to i1
  %t39 = zext i1 %t38 to i64
  %t40 = add i64 %t36, %t39
  %t41 = load i32, ptr %v25, align 4
  %t42 = sext i32 %t41 to i64
  %t43 = add i64 %t40, %t42
  %t44 = load i32, ptr %v26, align 4
  %t45 = sext i32 %t44 to i64
  %t46 = add i64 %t43, %t45
  %t47 = load i64, ptr %v17, align 8
  %t48 = add i64 %t46, %t47
  %t49 = trunc i64 %t48 to i32
  ret i32 %t49
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

