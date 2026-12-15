target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"nan_c" = internal constant [8 x i8] c"\00\00\00\00\00\00\F8\FF", align 8

@"inf_c" = internal constant [8 x i8] c"\00\00\00\00\00\00\F0\7F", align 8

define dso_local i32 @"run"() {
L0:
  %v24 = alloca double, align 8
  store double 0x7FF0000000000000, ptr %v24, align 8
  %t0 = call i32 @"compare"(double 0x3FF0000000000000, double 0x4000000000000000)
  %t1 = fdiv double 0x0000000000000000, 0x0000000000000000
  %t2 = call i32 @"compare"(double %t1, double 0x3FF0000000000000)
  %t3 = mul nsw i32 %t2, 64
  %t4 = add nsw i32 %t0, %t3
  %t5 = sext i32 40 to i64
  %t6 = shl i64 1, %t5
  %t7 = call i32 @"bits"(i32 80, i64 %t6)
  %t8 = srem i32 %t7, 1000
  %t9 = mul nsw i32 %t8, 10000
  %t10 = add nsw i32 %t4, %t9
  %t11 = call i32 @"on_stack"(i32 9)
  %t12 = mul nsw i32 %t11, 100000
  %t13 = add nsw i32 %t10, %t12
  %t14 = load double, ptr %v24, align 8
  %t15 = fcmp ogt double %t14, 0x7FE1CCF385EBC8A0
  %t16 = zext i1 %t15 to i32
  %t17 = mul nsw i32 %t16, 1000000000
  %t18 = add nsw i32 %t13, %t17
  %t19 = fdiv double 0x3FF0000000000000, 0x0000000000000000
  %t20 = fcmp ogt double %t19, 0x7FE1CCF385EBC8A0
  %t21 = zext i1 %t20 to i32
  %t22 = add nsw i32 %t18, %t21
  ret i32 %t22
}

define internal i32 @"compare"(double %a0, double %a1) {
L0:
  %v11 = alloca double, align 8
  %v12 = alloca double, align 8
  store double %a0, ptr %v11, align 8
  store double %a1, ptr %v12, align 8
  %t0 = load double, ptr %v11, align 8
  %t1 = load double, ptr %v12, align 8
  %t2 = fcmp uno double %t0, %t1
  %t3 = zext i1 %t2 to i32
  %t4 = load double, ptr %v11, align 8
  %t5 = load double, ptr %v12, align 8
  %t6 = fcmp ogt double %t4, %t5
  %t7 = zext i1 %t6 to i32
  %t8 = mul nsw i32 2, %t7
  %t9 = add nsw i32 %t3, %t8
  %t10 = load double, ptr %v11, align 8
  %t11 = load double, ptr %v12, align 8
  %t12 = fcmp oge double %t10, %t11
  %t13 = zext i1 %t12 to i32
  %t14 = mul nsw i32 4, %t13
  %t15 = add nsw i32 %t9, %t14
  %t16 = load double, ptr %v11, align 8
  %t17 = load double, ptr %v12, align 8
  %t18 = fcmp olt double %t16, %t17
  %t19 = zext i1 %t18 to i32
  %t20 = mul nsw i32 8, %t19
  %t21 = add nsw i32 %t15, %t20
  %t22 = load double, ptr %v11, align 8
  %t23 = load double, ptr %v12, align 8
  %t24 = fcmp ole double %t22, %t23
  %t25 = zext i1 %t24 to i32
  %t26 = mul nsw i32 16, %t25
  %t27 = add nsw i32 %t21, %t26
  %t28 = load double, ptr %v11, align 8
  %t29 = load double, ptr %v12, align 8
  %t30 = fcmp one double %t28, %t29
  %t31 = zext i1 %t30 to i32
  %t32 = mul nsw i32 32, %t31
  %t33 = add nsw i32 %t27, %t32
  ret i32 %t33
}

define internal i32 @"bits"(i32 %a0, i64 %a1) {
L0:
  %v14 = alloca i32, align 4
  %v15 = alloca i64, align 8
  store i32 %a0, ptr %v14, align 4
  store i64 %a1, ptr %v15, align 8
  %t0 = load i32, ptr %v14, align 4
  %t2 = call i32 @llvm.cttz.i32(i32 %t0, i1 true)
  %t3 = add i32 %t2, 1
  %t4 = icmp eq i32 %t0, 0
  %t1 = select i1 %t4, i32 0, i32 %t3
  %t5 = load i64, ptr %v15, align 8
  %t7 = call i64 @llvm.cttz.i64(i64 %t5, i1 true)
  %t8 = add i64 %t7, 1
  %t9 = icmp eq i64 %t5, 0
  %t6 = select i1 %t9, i64 0, i64 %t8
  %t10 = trunc i64 %t6 to i32
  %t11 = mul nsw i32 %t10, 100
  %t12 = add nsw i32 %t1, %t11
  %t13 = load i32, ptr %v14, align 4
  %t15 = ashr i32 %t13, 31
  %t16 = xor i32 %t13, %t15
  %t17 = call i32 @llvm.ctlz.i32(i32 %t16, i1 false)
  %t14 = sub i32 %t17, 1
  %t18 = mul nsw i32 %t14, 10000
  %t19 = add nsw i32 %t12, %t18
  %t20 = load i32, ptr %v14, align 4
  %t22 = call i32 @llvm.ctpop.i32(i32 %t20)
  %t21 = and i32 %t22, 1
  %t23 = mul nsw i32 %t21, 1000000
  %t24 = add nsw i32 %t19, %t23
  %t25 = load i32, ptr %v14, align 4
  %t26 = call i32 @llvm.ctpop.i32(i32 %t25)
  %t27 = mul nsw i32 %t26, 10000000
  %t28 = add nsw i32 %t24, %t27
  ret i32 %t28
}

define internal i32 @"on_stack"(i32 %a0) {
L0:
  %v17 = alloca i32, align 4
  %v19 = alloca ptr, align 8
  %v20 = alloca i32, align 4
  store i32 %a0, ptr %v17, align 4
  %t0 = load i32, ptr %v17, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = alloca i8, i64 %t1, align 16
  store ptr %t2, ptr %v19, align 8
  store i32 0, ptr %v20, align 4
  br label %L1
L1:
  %t3 = load i32, ptr %v20, align 4
  %t4 = load i32, ptr %v17, align 4
  %t5 = icmp slt i32 %t3, %t4
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = load i32, ptr %v20, align 4
  %t7 = trunc i32 %t6 to i8
  %t8 = load ptr, ptr %v19, align 8
  %t9 = load i32, ptr %v20, align 4
  %t10 = sext i32 %t9 to i64
  %t11 = getelementptr inbounds i8, ptr %t8, i64 %t10
  store i8 %t7, ptr %t11, align 1
  br label %L3
L3:
  %t12 = load i32, ptr %v20, align 4
  %t13 = add nsw i32 %t12, 1
  store i32 %t13, ptr %v20, align 4
  br label %L1
L4:
  %t14 = load ptr, ptr %v19, align 8
  %t15 = load i32, ptr %v17, align 4
  %t16 = sub nsw i32 %t15, 1
  %t17 = sext i32 %t16 to i64
  %t18 = getelementptr inbounds i8, ptr %t14, i64 %t17
  %t19 = load i8, ptr %t18, align 1
  %t20 = mul nsw i32 1, 100
  %t21 = sext i8 %t19 to i32
  %t22 = add nsw i32 %t21, %t20
  %t23 = mul nsw i32 0, 1000
  %t24 = add nsw i32 %t22, %t23
  %t25 = mul nsw i32 1, 10000
  %t26 = add nsw i32 %t24, %t25
  ret i32 %t26
}

declare i32 @llvm.cttz.i32(i32, i1)

declare i64 @llvm.cttz.i64(i64, i1)

declare i32 @llvm.ctlz.i32(i32, i1)

declare i32 @llvm.ctpop.i32(i32)

