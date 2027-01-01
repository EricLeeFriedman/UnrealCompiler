target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?s@@3QB_SB" = internal constant [8 x i8] c"a\00\AC b\00\00\00", align 2

@"?ptr@@3PEBDEB" = dso_local global <{ ptr }> <{ ptr @.str.1 }>, align 8

define dso_local i32 @"?c_a@@YAHXZ"() {
L0:
  %t0 = sext i8 55 to i32
  %t1 = mul nsw i32 %t0, 100
  %t2 = sext i32 %t1 to i64
  %t3 = add i64 %t2, 4
  %t4 = trunc i64 %t3 to i32
  ret i32 %t4
}

define dso_local i32 @"?c_b@@YAHXZ"() {
L0:
  %v13 = alloca ptr, align 8
  store ptr @.str.2, ptr %v13, align 8
  %t0 = load ptr, ptr %v13, align 8
  %t1 = sext i32 0 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i8, ptr %t2, align 1
  %t4 = zext i8 %t3 to i32
  %t5 = mul nsw i32 %t4, 65536
  %t6 = load ptr, ptr %v13, align 8
  %t7 = sext i32 1 to i64
  %t8 = getelementptr inbounds i8, ptr %t6, i64 %t7
  %t9 = load i8, ptr %t8, align 1
  %t10 = zext i8 %t9 to i32
  %t11 = mul nsw i32 %t10, 256
  %t12 = add nsw i32 %t5, %t11
  %t13 = load ptr, ptr %v13, align 8
  %t14 = sext i32 2 to i64
  %t15 = getelementptr inbounds i8, ptr %t13, i64 %t14
  %t16 = load i8, ptr %t15, align 1
  %t17 = sext i8 %t16 to i32
  %t18 = add nsw i32 %t12, %t17
  ret i32 %t18
}

define dso_local i32 @"?c_c@@YAHXZ"() {
L0:
  %t0 = zext i16 945 to i32
  %t1 = zext i16 8212 to i32
  %t2 = add nsw i32 %t0, %t1
  %t3 = add i32 %t2, 128512
  ret i32 %t3
}

define dso_local i32 @"?c_d@@YAHXZ"() {
L0:
  %v16 = alloca ptr, align 8
  store ptr @.str.3, ptr %v16, align 8
  %t0 = load ptr, ptr %v16, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 2
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i16, ptr %t3, align 2
  %t5 = zext i16 %t4 to i32
  %t6 = and i32 %t5, 4095
  %t7 = mul nsw i32 %t6, 65536
  %t8 = load ptr, ptr %v16, align 8
  %t9 = sext i32 1 to i64
  %t10 = mul i64 %t9, 2
  %t11 = getelementptr inbounds i8, ptr %t8, i64 %t10
  %t12 = load i16, ptr %t11, align 2
  %t13 = zext i16 %t12 to i32
  %t14 = add nsw i32 %t7, %t13
  ret i32 %t14
}

define dso_local i32 @"?c_e@@YAHXZ"() {
L0:
  %t0 = sext i32 1000 to i64
  %t1 = mul i64 8, %t0
  %t2 = sext i32 100 to i64
  %t3 = mul i64 6, %t2
  %t4 = add i64 %t1, %t3
  %t5 = add i64 %t4, 12
  %t6 = trunc i64 %t5 to i32
  ret i32 %t6
}

define dso_local i32 @"?c_f@@YAHXZ"() {
L0:
  ret i32 8364
}

define dso_local i32 @"?c_g@@YAHXZ"() {
L0:
  ret i32 12049765
}

define dso_local i32 @"?c_h@@YAHXZ"() {
L0:
  ret i32 1
}

define dso_local i32 @"?c_i@@YAHXZ"() {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

define dso_local i32 @"?c_j@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?ptr@@3PEBDEB", align 8
  %t1 = sext i32 1 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i8, ptr %t2, align 1
  %t4 = zext i8 %t3 to i32
  ret i32 %t4
}

define dso_local i32 @"?c_k@@YAHXZ"() {
L0:
  %t0 = trunc i64 14 to i32
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v35 = alloca i32, align 4
  store i32 0, ptr %v35, align 4
  %t0 = load i32, ptr %v35, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_a@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v35, align 4
  %t4 = load i32, ptr %v35, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_b@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v35, align 4
  %t8 = load i32, ptr %v35, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_c@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v35, align 4
  %t12 = load i32, ptr %v35, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_d@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v35, align 4
  %t16 = load i32, ptr %v35, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_e@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v35, align 4
  %t20 = load i32, ptr %v35, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_f@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v35, align 4
  %t24 = load i32, ptr %v35, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_g@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v35, align 4
  %t28 = load i32, ptr %v35, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?c_h@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v35, align 4
  %t32 = load i32, ptr %v35, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?c_i@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v35, align 4
  %t36 = load i32, ptr %v35, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?c_j@@YAHXZ"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v35, align 4
  %t40 = load i32, ptr %v35, align 4
  %t41 = mul i32 %t40, 31
  %t42 = call i32 @"?c_k@@YAHXZ"()
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v35, align 4
  %t44 = load i32, ptr %v35, align 4
  %t45 = and i32 %t44, 2147483647
  ret i32 %t45
}

@.str.0 = private unnamed_addr constant [4 x i16] [i16 97, i16 8364, i16 98, i16 0], align 2

@.str.1 = private unnamed_addr constant [3 x i8] c"\C2\B2\00", align 1

@.str.2 = private unnamed_addr constant [4 x i8] c"\C2\B0C\00", align 1

@.str.3 = private unnamed_addr constant [4 x i16] [i16 55357, i16 56832, i16 33, i16 0], align 2

