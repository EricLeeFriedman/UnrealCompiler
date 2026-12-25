target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@c_nttp_a@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v22 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$f@_J$00@c_nttp_a@@YAHU?$K@$M_J00@0@@Z"(i8 %t0)
  ret i32 %t1
}

define dso_local i32 @"?run@c_nttp_b@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v35 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$f@_J$00@c_nttp_b@@YAHU?$K@_J$00@0@@Z"(i8 %t0)
  ret i32 %t1
}

define dso_local i32 @"?run@c_nttp_c@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v46 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$f@$MD0GB@@c_nttp_c@@YAHU?$K@$MD0GB@@0@@Z"(i8 %t0)
  ret i32 %t1
}

define dso_local i32 @"?run@c_nttp_d@@YAHXZ"() {
L0:
  ret i32 11
}

define dso_local i32 @"?run@c_nttp_value_type_partial@@YAHXZ"() {
L0:
  %t0 = mul nsw i32 1, 100
  %t1 = mul nsw i32 2, 10
  %t2 = add nsw i32 %t0, %t1
  %t3 = add nsw i32 %t2, 0
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v83 = alloca i32, align 4
  store i32 0, ptr %v83, align 4
  %t0 = load i32, ptr %v83, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?run@c_nttp_a@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v83, align 4
  %t4 = load i32, ptr %v83, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?run@c_nttp_b@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v83, align 4
  %t8 = load i32, ptr %v83, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?run@c_nttp_c@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v83, align 4
  %t12 = load i32, ptr %v83, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?run@c_nttp_d@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v83, align 4
  %t16 = load i32, ptr %v83, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?run@c_nttp_value_type_partial@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v83, align 4
  %t20 = load i32, ptr %v83, align 4
  %t21 = urem i32 %t20, 1000000007
  ret i32 %t21
}

define linkonce_odr dso_local i32 @"??$f@_J$00@c_nttp_a@@YAHU?$K@$M_J00@0@@Z"(i8 %a0) comdat {
L0:
  %v18 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v18, align 1
  %t0 = trunc i64 8 to i32
  ret i32 %t0
}

$"??$f@_J$00@c_nttp_a@@YAHU?$K@$M_J00@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@_J$00@c_nttp_b@@YAHU?$K@_J$00@0@@Z"(i8 %a0) comdat {
L0:
  %v31 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v31, align 1
  %t0 = trunc i64 8 to i32
  ret i32 %t0
}

$"??$f@_J$00@c_nttp_b@@YAHU?$K@_J$00@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@$MD0GB@@c_nttp_c@@YAHU?$K@$MD0GB@@0@@Z"(i8 %a0) comdat {
L0:
  %v42 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v42, align 1
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$f@$MD0GB@@c_nttp_c@@YAHU?$K@$MD0GB@@0@@Z" = comdat any

