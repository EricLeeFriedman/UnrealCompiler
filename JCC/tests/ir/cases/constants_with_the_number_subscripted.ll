target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g@@3QBUV@@B" = internal constant [24 x i8] c"\04\00\00\00\0C\00\00\00\05\00\00\00\0F\00\00\00\06\00\00\00\12\00\00\00", align 16

@"?num@@3QAY02$$CBHA" = internal global [24 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00\05\00\00\00\06\00\00\00", align 16

@"?rt@@3PAHA" = internal global [4 x i32] zeroinitializer, align 16

@"?cv@@3UCv@@B" = internal constant <{ ptr }> <{ ptr getelementptr (i8, ptr @"?num@@3QAY02$$CBHA", i64 12) }>, align 8

@"?hh@@3UH@@B" = internal constant [20 x i8] c"\01\00\00\00\07\00\00\00\15\00\00\00\08\00\00\00\18\00\00\00", align 4

define dso_local i32 @"?c_a@@YAHXZ"() {
L0:
  ret i32 84412
}

define dso_local i32 @"?c_b@@YAHXZ"() {
L0:
  ret i32 24
}

define dso_local i32 @"?c_c@@YAHXZ"() {
L0:
  ret i32 63
}

define dso_local i32 @"?c_d@@YAHXZ"() {
L0:
  ret i32 1004
}

define dso_local i32 @"?c_e@@YAHXZ"() {
L0:
  ret i32 1004
}

define dso_local i32 @"?c_j@@YAHXZ"() {
L0:
  ret i32 6015
}

define dso_local i32 @"?c_k@@YAHXZ"() {
L0:
  ret i32 6
}

define dso_local i32 @"?c_l@@YAHXZ"() {
L0:
  ret i32 98
}

define dso_local i32 @"?c_m@@YAHXZ"() {
L0:
  ret i32 5
}

define dso_local i32 @"?c_n@@YAHXZ"() {
L0:
  ret i32 32
}

define dso_local i32 @"?c_o@@YAHXZ"() {
L0:
  ret i32 60
}

define dso_local i32 @"?c_p@@YAHXZ"() {
L0:
  ret i32 32
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v74 = alloca i32, align 4
  store i32 0, ptr %v74, align 4
  %t0 = load i32, ptr %v74, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_a@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v74, align 4
  %t4 = load i32, ptr %v74, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_b@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v74, align 4
  %t8 = load i32, ptr %v74, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_c@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v74, align 4
  %t12 = load i32, ptr %v74, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_d@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v74, align 4
  %t16 = load i32, ptr %v74, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_e@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v74, align 4
  %t20 = load i32, ptr %v74, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_j@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v74, align 4
  %t24 = load i32, ptr %v74, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_k@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v74, align 4
  %t28 = load i32, ptr %v74, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?c_l@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v74, align 4
  %t32 = load i32, ptr %v74, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?c_m@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v74, align 4
  %t36 = load i32, ptr %v74, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?c_n@@YAHXZ"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v74, align 4
  %t40 = load i32, ptr %v74, align 4
  %t41 = mul i32 %t40, 31
  %t42 = call i32 @"?c_o@@YAHXZ"()
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v74, align 4
  %t44 = load i32, ptr %v74, align 4
  %t45 = mul i32 %t44, 31
  %t46 = call i32 @"?c_p@@YAHXZ"()
  %t47 = add i32 %t45, %t46
  store i32 %t47, ptr %v74, align 4
  %t48 = load i32, ptr %v74, align 4
  %t49 = and i32 %t48, 2147483647
  ret i32 %t49
}

