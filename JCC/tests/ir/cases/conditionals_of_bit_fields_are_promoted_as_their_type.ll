target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?c_6@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v26 = alloca [24 x i8], align 8
  %v27 = alloca i8, align 1
  call void @llvm.memset.p0.i64(ptr align 8 %v26, i8 0, i64 24, i1 false)
  %t0 = trunc i32 5 to i8
  %t1 = load i8, ptr %v26, align 1
  %t2 = and i8 %t1, -16
  %t3 = and i8 %t0, 15
  %t4 = shl i8 %t3, 0
  %t5 = or i8 %t2, %t4
  store i8 %t5, ptr %v26, align 1
  %t6 = trunc i32 1 to i8
  %t7 = load i8, ptr %v26, align 1
  %t8 = and i8 %t7, -113
  %t9 = and i8 %t6, 7
  %t10 = shl i8 %t9, 4
  %t11 = or i8 %t8, %t10
  store i8 %t11, ptr %v26, align 1
  %t12 = trunc i32 7 to i16
  %t13 = load i16, ptr %v26, align 1
  %t14 = and i16 %t13, -897
  %t15 = and i16 %t12, 7
  %t16 = shl i16 %t15, 7
  %t17 = or i16 %t14, %t16
  store i16 %t17, ptr %v26, align 1
  %t18 = load i8, ptr %v26, align 1
  %t19 = lshr i8 %t18, 4
  %t20 = trunc i8 %t19 to i3
  %t21 = sext i3 %t20 to i32
  %t22 = icmp ne i32 %t21, 0
  %t23 = zext i1 %t22 to i8
  store i8 %t23, ptr %v27, align 1
  %t24 = load i8, ptr %v27, align 1
  %t25 = trunc i8 %t24 to i1
  br i1 %t25, label %L1, label %L2
L1:
  %t26 = load i8, ptr %v26, align 1
  %t27 = trunc i8 %t26 to i4
  %t28 = zext i4 %t27 to i32
  store i32 %t28, ptr %m0, align 4
  br label %L3
L2:
  %t29 = load i16, ptr %v26, align 1
  %t30 = lshr i16 %t29, 7
  %t31 = trunc i16 %t30 to i3
  %t32 = zext i3 %t31 to i32
  store i32 %t32, ptr %m1, align 4
  br label %L3
L3:
  %t33 = phi ptr [ %m0, %L1 ], [ %m1, %L2 ]
  %t34 = load i32, ptr %t33, align 4
  %t35 = sub i32 %t34, 6
  %t36 = icmp ult i32 %t35, 0
  %t37 = zext i1 %t36 to i32
  ret i32 %t37
}

define dso_local i32 @"?c_7@@YAHXZ"() {
L0:
  %v32 = alloca i8, align 1
  %t0 = zext i1 false to i8
  store i8 %t0, ptr %v32, align 1
  %t1 = load i8, ptr %v32, align 1
  %t2 = trunc i8 %t1 to i1
  %t3 = zext i1 %t2 to i32
  ret i32 %t3
}

define dso_local i32 @"?c_8@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v34 = alloca [24 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v34, i8 0, i64 24, i1 false)
  %t0 = trunc i32 5 to i8
  %t1 = load i8, ptr %v34, align 1
  %t2 = and i8 %t1, -16
  %t3 = and i8 %t0, 15
  %t4 = shl i8 %t3, 0
  %t5 = or i8 %t2, %t4
  store i8 %t5, ptr %v34, align 1
  %t6 = trunc i32 1 to i8
  %t7 = load i8, ptr %v34, align 1
  %t8 = and i8 %t7, -113
  %t9 = and i8 %t6, 7
  %t10 = shl i8 %t9, 4
  %t11 = or i8 %t8, %t10
  store i8 %t11, ptr %v34, align 1
  %t12 = trunc i32 7 to i16
  %t13 = load i16, ptr %v34, align 1
  %t14 = and i16 %t13, -897
  %t15 = and i16 %t12, 7
  %t16 = shl i16 %t15, 7
  %t17 = or i16 %t14, %t16
  store i16 %t17, ptr %v34, align 1
  %t18 = load i8, ptr %v34, align 1
  %t19 = lshr i8 %t18, 4
  %t20 = trunc i8 %t19 to i3
  %t21 = sext i3 %t20 to i32
  %t22 = icmp ne i32 %t21, 0
  br i1 %t22, label %L1, label %L2
L1:
  %t23 = load i8, ptr %v34, align 1
  %t24 = trunc i8 %t23 to i4
  %t25 = zext i4 %t24 to i32
  store i32 %t25, ptr %m0, align 4
  br label %L3
L2:
  %t26 = load i16, ptr %v34, align 1
  %t27 = lshr i16 %t26, 7
  %t28 = trunc i16 %t27 to i3
  %t29 = zext i3 %t28 to i32
  store i32 %t29, ptr %m1, align 4
  br label %L3
L3:
  %t30 = phi ptr [ %m0, %L1 ], [ %m1, %L2 ]
  %t31 = load i32, ptr %t30, align 4
  %t32 = sub i32 0, %t31
  %t33 = udiv i32 %t32, 2
  ret i32 %t33
}

define dso_local i32 @"?c_10@@YAHXZ"() {
L0:
  ret i32 9
}

define dso_local i32 @"?c_11@@YAHXZ"() {
L0:
  ret i32 5
}

define dso_local i32 @"?c_12@@YAHXZ"() {
L0:
  ret i32 1
}

define dso_local i32 @"?c_13@@YAHXZ"() {
L0:
  ret i32 7
}

define dso_local i32 @"?c_14@@YAHXZ"() {
L0:
  ret i32 9
}

define dso_local i32 @"?c_15@@YAHXZ"() {
L0:
  ret i32 9
}

define dso_local i32 @"?c_16@@YAHXZ"() {
L0:
  ret i32 9
}

define dso_local i32 @"?c_17@@YAHXZ"() {
L0:
  ret i32 9
}

define dso_local i32 @"?c_18@@YAHXZ"() {
L0:
  ret i32 9
}

define dso_local i32 @"?c_19@@YAHXZ"() {
L0:
  ret i32 9
}

define dso_local i32 @"?c_20@@YAHXZ"() {
L0:
  ret i32 7
}

define dso_local i32 @"?c_21@@YAHXZ"() {
L0:
  ret i32 7
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v64 = alloca i32, align 4
  store i32 0, ptr %v64, align 4
  %t0 = load i32, ptr %v64, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_6@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v64, align 4
  %t4 = load i32, ptr %v64, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_7@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v64, align 4
  %t8 = load i32, ptr %v64, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_8@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v64, align 4
  %t12 = load i32, ptr %v64, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_10@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v64, align 4
  %t16 = load i32, ptr %v64, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_11@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v64, align 4
  %t20 = load i32, ptr %v64, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_12@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v64, align 4
  %t24 = load i32, ptr %v64, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_13@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v64, align 4
  %t28 = load i32, ptr %v64, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?c_14@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v64, align 4
  %t32 = load i32, ptr %v64, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?c_15@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v64, align 4
  %t36 = load i32, ptr %v64, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?c_16@@YAHXZ"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v64, align 4
  %t40 = load i32, ptr %v64, align 4
  %t41 = mul i32 %t40, 31
  %t42 = call i32 @"?c_17@@YAHXZ"()
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v64, align 4
  %t44 = load i32, ptr %v64, align 4
  %t45 = mul i32 %t44, 31
  %t46 = call i32 @"?c_18@@YAHXZ"()
  %t47 = add i32 %t45, %t46
  store i32 %t47, ptr %v64, align 4
  %t48 = load i32, ptr %v64, align 4
  %t49 = mul i32 %t48, 31
  %t50 = call i32 @"?c_19@@YAHXZ"()
  %t51 = add i32 %t49, %t50
  store i32 %t51, ptr %v64, align 4
  %t52 = load i32, ptr %v64, align 4
  %t53 = mul i32 %t52, 31
  %t54 = call i32 @"?c_20@@YAHXZ"()
  %t55 = add i32 %t53, %t54
  store i32 %t55, ptr %v64, align 4
  %t56 = load i32, ptr %v64, align 4
  %t57 = mul i32 %t56, 31
  %t58 = call i32 @"?c_21@@YAHXZ"()
  %t59 = add i32 %t57, %t58
  store i32 %t59, ptr %v64, align 4
  %t60 = load i32, ptr %v64, align 4
  %t61 = and i32 %t60, 2147483647
  ret i32 %t61
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

@"?c@@3_NA" = external dso_local global i8, align 1

