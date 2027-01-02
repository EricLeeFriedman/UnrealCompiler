target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?c_0@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  %t1 = load i32, ptr %m1, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 4, i1 false)
  %t2 = load i32, ptr %m2, align 4
  %t3 = call i32 @"??$f0@HH$$ZD@@YAHU?$H@H@@0U?$H@D@@@Z"(i32 %t2, i32 %t1, i8 %t0)
  ret i32 %t3
}

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f1@HH$$ZD@@YAHHHD@Z"(i32 1, i32 2, i8 99)
  ret i32 %t0
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f1@$$V$$ZHHD@@YAHHHD@Z"(i32 1, i32 2, i8 99)
  ret i32 %t0
}

define dso_local i32 @"?c_3@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f1@$$V$$ZHHD@@YAHHHD@Z"(i32 1, i32 2, i8 99)
  ret i32 %t0
}

define dso_local i32 @"?c_4@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f1@H$$ZHD@@YAHHHD@Z"(i32 1, i32 2, i8 99)
  ret i32 %t0
}

define dso_local i32 @"?c_5@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f2@$$V@@YAHH@Z"(i32 1)
  ret i32 %t0
}

define dso_local i32 @"?c_6@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f2@HH@@YAHHHH@Z"(i32 1, i32 2, i32 3)
  ret i32 %t0
}

define dso_local i32 @"?c_7@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f3@HHD@@YAHHHD@Z"(i32 1, i32 2, i8 99)
  ret i32 %t0
}

define dso_local i32 @"?c_8@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f3@$$VD@@YAHD@Z"(i8 99)
  ret i32 %t0
}

define dso_local i32 @"?c_9@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$f4@HH$$ZD@@YAHU?$Tp@HH@@HHD@Z"(i8 %t0, i32 1, i32 2, i8 99)
  ret i32 %t1
}

define dso_local i32 @"?c_10@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$g@HH@?$S@HH@@SAHHHHH@Z"(i32 1, i32 2, i32 3, i32 4)
  ret i32 %t0
}

define dso_local i32 @"?c_11@@YAHXZ"() {
L0:
  %t0 = mul nsw i32 9, 100
  %t1 = add nsw i32 %t0, 8
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v76 = alloca i32, align 4
  store i32 0, ptr %v76, align 4
  %t0 = load i32, ptr %v76, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v76, align 4
  %t4 = load i32, ptr %v76, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_1@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v76, align 4
  %t8 = load i32, ptr %v76, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_2@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v76, align 4
  %t12 = load i32, ptr %v76, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_3@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v76, align 4
  %t16 = load i32, ptr %v76, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_4@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v76, align 4
  %t20 = load i32, ptr %v76, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_5@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v76, align 4
  %t24 = load i32, ptr %v76, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_6@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v76, align 4
  %t28 = load i32, ptr %v76, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?c_7@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v76, align 4
  %t32 = load i32, ptr %v76, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?c_8@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v76, align 4
  %t36 = load i32, ptr %v76, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?c_9@@YAHXZ"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v76, align 4
  %t40 = load i32, ptr %v76, align 4
  %t41 = mul i32 %t40, 31
  %t42 = call i32 @"?c_10@@YAHXZ"()
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v76, align 4
  %t44 = load i32, ptr %v76, align 4
  %t45 = mul i32 %t44, 31
  %t46 = call i32 @"?c_11@@YAHXZ"()
  %t47 = add i32 %t45, %t46
  store i32 %t47, ptr %v76, align 4
  %t48 = load i32, ptr %v76, align 4
  %t49 = and i32 %t48, 2147483647
  ret i32 %t49
}

define linkonce_odr dso_local i32 @"??$f0@HH$$ZD@@YAHU?$H@H@@0U?$H@D@@@Z"(i32 %a0, i32 %a1, i8 %a2) comdat {
L0:
  %v78 = alloca [4 x i8], align 4
  %v79 = alloca [4 x i8], align 4
  %v334 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v78, align 4
  store i32 %a1, ptr %v79, align 4
  store i8 %a2, ptr %v334, align 1
  %t0 = sext i32 10 to i64
  %t1 = mul i64 2, %t0
  %t2 = add i64 %t1, 1
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"??$f0@HH$$ZD@@YAHU?$H@H@@0U?$H@D@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f1@HH$$ZD@@YAHHHD@Z"(i32 %a0, i32 %a1, i8 %a2) comdat {
L0:
  %v78 = alloca i32, align 4
  %v79 = alloca i32, align 4
  %v334 = alloca i8, align 1
  store i32 %a0, ptr %v78, align 4
  store i32 %a1, ptr %v79, align 4
  store i8 %a2, ptr %v334, align 1
  %t0 = sext i32 10 to i64
  %t1 = mul i64 2, %t0
  %t2 = add i64 %t1, 1
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"??$f1@HH$$ZD@@YAHHHD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f1@$$V$$ZHHD@@YAHHHD@Z"(i32 %a0, i32 %a1, i8 %a2) comdat {
L0:
  %v78 = alloca i32, align 4
  %v79 = alloca i32, align 4
  %v80 = alloca i8, align 1
  store i32 %a0, ptr %v78, align 4
  store i32 %a1, ptr %v79, align 4
  store i8 %a2, ptr %v80, align 1
  %t0 = sext i32 10 to i64
  %t1 = mul i64 0, %t0
  %t2 = add i64 %t1, 3
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"??$f1@$$V$$ZHHD@@YAHHHD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f1@H$$ZHD@@YAHHHD@Z"(i32 %a0, i32 %a1, i8 %a2) comdat {
L0:
  %v78 = alloca i32, align 4
  %v334 = alloca i32, align 4
  %v335 = alloca i8, align 1
  store i32 %a0, ptr %v78, align 4
  store i32 %a1, ptr %v334, align 4
  store i8 %a2, ptr %v335, align 1
  %t0 = sext i32 10 to i64
  %t1 = mul i64 1, %t0
  %t2 = add i64 %t1, 2
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"??$f1@H$$ZHD@@YAHHHD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f2@$$V@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v40 = alloca i32, align 4
  store i32 %a0, ptr %v40, align 4
  %t0 = sext i32 10 to i64
  %t1 = mul i64 0, %t0
  %t2 = load i32, ptr %v40, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = add i64 %t1, %t3
  %t5 = trunc i64 %t4 to i32
  ret i32 %t5
}

$"??$f2@$$V@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f2@HH@@YAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v78 = alloca i32, align 4
  %v79 = alloca i32, align 4
  %v40 = alloca i32, align 4
  store i32 %a0, ptr %v78, align 4
  store i32 %a1, ptr %v79, align 4
  store i32 %a2, ptr %v40, align 4
  %t0 = sext i32 10 to i64
  %t1 = mul i64 2, %t0
  %t2 = load i32, ptr %v40, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = add i64 %t1, %t3
  %t5 = trunc i64 %t4 to i32
  ret i32 %t5
}

$"??$f2@HH@@YAHHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f3@HHD@@YAHHHD@Z"(i32 %a0, i32 %a1, i8 %a2) comdat {
L0:
  %v78 = alloca i32, align 4
  %v79 = alloca i32, align 4
  %v48 = alloca i8, align 1
  store i32 %a0, ptr %v78, align 4
  store i32 %a1, ptr %v79, align 4
  store i8 %a2, ptr %v48, align 1
  %t0 = sext i32 10 to i64
  %t1 = mul i64 2, %t0
  %t2 = add i64 %t1, 1
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"??$f3@HHD@@YAHHHD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f3@$$VD@@YAHD@Z"(i8 %a0) comdat {
L0:
  %v48 = alloca i8, align 1
  store i8 %a0, ptr %v48, align 1
  %t0 = sext i32 10 to i64
  %t1 = mul i64 0, %t0
  %t2 = add i64 %t1, 1
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"??$f3@$$VD@@YAHD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f4@HH$$ZD@@YAHU?$Tp@HH@@HHD@Z"(i8 %a0, i32 %a1, i32 %a2, i8 %a3) comdat {
L0:
  %v55 = alloca [1 x i8], align 1
  %v78 = alloca i32, align 4
  %v79 = alloca i32, align 4
  %v334 = alloca i8, align 1
  store i8 %a0, ptr %v55, align 1
  store i32 %a1, ptr %v78, align 4
  store i32 %a2, ptr %v79, align 4
  store i8 %a3, ptr %v334, align 1
  %t0 = sext i32 10 to i64
  %t1 = mul i64 2, %t0
  %t2 = add i64 %t1, 1
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"??$f4@HH$$ZD@@YAHU?$Tp@HH@@HHD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@HH@?$S@HH@@SAHHHHH@Z"(i32 %a0, i32 %a1, i32 %a2, i32 %a3) comdat {
L0:
  %v78 = alloca i32, align 4
  %v79 = alloca i32, align 4
  %v334 = alloca i32, align 4
  %v335 = alloca i32, align 4
  store i32 %a0, ptr %v78, align 4
  store i32 %a1, ptr %v79, align 4
  store i32 %a2, ptr %v334, align 4
  store i32 %a3, ptr %v335, align 4
  %t0 = sext i32 10 to i64
  %t1 = mul i64 2, %t0
  %t2 = add i64 %t1, 2
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"??$g@HH@?$S@HH@@SAHHHHH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

