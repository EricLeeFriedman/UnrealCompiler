target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?said@n2@@3IA" = internal global i32 0, align 4

@"?said@n3@@3IA" = internal global i32 0, align 4

@"?said@n4@@3IA" = internal global i32 0, align 4

@"?said@n5@@3IA" = internal global i32 0, align 4

@"?said@n6@@3IA" = internal global i32 0, align 4

@"?said@n7@@3IA" = internal global i32 0, align 4

@"?said@n8@@3IA" = internal global i32 0, align 4

define dso_local i32 @"?run@n0@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v41 = alloca i32, align 4
  store i32 0, ptr %v41, align 4
  %t0 = call i32 @"??$f@UD1@n0@@AEAH@n0@@YAH$$QEAUD1@0@AEAH@Z"(ptr %m0, ptr %v41)
  ret i32 %t0
}

define dso_local i32 @"?run@n1@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v72 = alloca i32, align 4
  store i32 0, ptr %v72, align 4
  %t0 = call i32 @"??$f@UD1@n1@@AEAH@n1@@YAH$$QEAUD1@0@AEAH@Z"(ptr %m0, ptr %v72)
  ret i32 %t0
}

define dso_local i32 @"?run@n2@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %v131 = alloca i32, align 4
  %v132 = alloca i32, align 4
  store i32 0, ptr %v131, align 4
  store i32 0, ptr %v132, align 4
  call void @"??$f@UD0@n2@@AEAH@n2@@YAX$$QEAUD0@0@AEAH@Z"(ptr %m0, ptr %v131)
  call void @"??$f@UD1@n2@@AEAH@n2@@YAX$$QEAUD1@0@AEAH@Z"(ptr %m1, ptr %v131)
  call void @"??$f@UD2@n2@@AEAH@n2@@YAX$$QEAUD2@0@AEAH@Z"(ptr %m2, ptr %v131)
  call void @"??$f@UD0@n2@@AEBH@n2@@YAX$$QEAUD0@0@AEBH@Z"(ptr %m3, ptr %v132)
  ret i32 0
}

define dso_local i32 @"?run@n3@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v175 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v175, i8 0, i64 4, i1 false)
  call void @"??$f@UD0@n3@@AEBUQ@2@@n3@@YAX$$QEAUD0@0@AEBUQ@0@@Z"(ptr %m0, ptr %v175)
  call void @"??$f@AEBUD0@n3@@AEBUQ@2@@n3@@YAXAEBUD0@0@AEBUQ@0@@Z"(ptr %m1, ptr %v175)
  ret i32 0
}

define dso_local i32 @"?run@n4@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v220 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v220, i8 0, i64 4, i1 false)
  call void @"??$f@UD0@n4@@AEBUQ@2@@n4@@YAX$$QEAUD0@0@AEBUQ@0@@Z"(ptr %m0, ptr %v220)
  call void @"??$f@AEBUD0@n4@@AEBUQ@2@@n4@@YAXAEBUD0@0@AEBUQ@0@@Z"(ptr %m1, ptr %v220)
  ret i32 0
}

define dso_local i32 @"?run@n5@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v256 = alloca i32, align 4
  %v257 = alloca double, align 8
  store i32 0, ptr %v256, align 4
  %t0 = sitofp i32 0 to double
  store double %t0, ptr %v257, align 8
  call void @"??$f@UD1@n5@@AEAH@n5@@YAX$$QEAUD1@0@AEAH@Z"(ptr %m0, ptr %v256)
  call void @"??$f@UD1@n5@@AEAN@n5@@YAX$$QEAUD1@0@AEAN@Z"(ptr %m1, ptr %v257)
  ret i32 0
}

define dso_local i32 @"?run@n6@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v293 = alloca i32, align 4
  %v294 = alloca double, align 8
  store i32 0, ptr %v293, align 4
  %t0 = sitofp i32 0 to double
  store double %t0, ptr %v294, align 8
  call void @"??$f@UD1@n6@@AEAH@n6@@YAX$$QEAUD1@0@AEAH@Z"(ptr %m0, ptr %v293)
  call void @"??$f@UD1@n6@@AEAN@n6@@YAX$$QEAUD1@0@AEAN@Z"(ptr %m1, ptr %v294)
  ret i32 0
}

define dso_local i32 @"?run@n7@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v332 = alloca i32, align 4
  %v333 = alloca double, align 8
  store i32 0, ptr %v332, align 4
  %t0 = sitofp i32 0 to double
  store double %t0, ptr %v333, align 8
  call void @"??$f@UD1@n7@@AEAH@n7@@YAX$$QEAUD1@0@AEAH@Z"(ptr %m0, ptr %v332)
  call void @"??$f@UD1@n7@@AEAN@n7@@YAX$$QEAUD1@0@AEAN@Z"(ptr %m1, ptr %v333)
  ret i32 0
}

define dso_local i32 @"?run@n8@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v371 = alloca i32, align 4
  %v372 = alloca double, align 8
  store i32 0, ptr %v371, align 4
  %t0 = sitofp i32 0 to double
  store double %t0, ptr %v372, align 8
  call void @"??$f@UD1@n8@@AEAH@n8@@YAX$$QEAUD1@0@AEAH@Z"(ptr %m0, ptr %v371)
  call void @"??$f@UD1@n8@@AEAN@n8@@YAX$$QEAUD1@0@AEAN@Z"(ptr %m1, ptr %v372)
  ret i32 0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v374 = alloca i32, align 4
  store i32 7, ptr %v374, align 4
  %t0 = load i32, ptr %v374, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?run@n0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v374, align 4
  %t4 = load i32, ptr %v374, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?run@n1@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v374, align 4
  %t8 = load i32, ptr %v374, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?run@n2@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v374, align 4
  %t12 = load i32, ptr %v374, align 4
  %t13 = mul i32 %t12, 31
  %t14 = load i32, ptr @"?said@n2@@3IA", align 4
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v374, align 4
  %t16 = load i32, ptr %v374, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?run@n3@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v374, align 4
  %t20 = load i32, ptr %v374, align 4
  %t21 = mul i32 %t20, 31
  %t22 = load i32, ptr @"?said@n3@@3IA", align 4
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v374, align 4
  %t24 = load i32, ptr %v374, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?run@n4@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v374, align 4
  %t28 = load i32, ptr %v374, align 4
  %t29 = mul i32 %t28, 31
  %t30 = load i32, ptr @"?said@n4@@3IA", align 4
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v374, align 4
  %t32 = load i32, ptr %v374, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?run@n5@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v374, align 4
  %t36 = load i32, ptr %v374, align 4
  %t37 = mul i32 %t36, 31
  %t38 = load i32, ptr @"?said@n5@@3IA", align 4
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v374, align 4
  %t40 = load i32, ptr %v374, align 4
  %t41 = mul i32 %t40, 31
  %t42 = call i32 @"?run@n6@@YAHXZ"()
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v374, align 4
  %t44 = load i32, ptr %v374, align 4
  %t45 = mul i32 %t44, 31
  %t46 = load i32, ptr @"?said@n6@@3IA", align 4
  %t47 = add i32 %t45, %t46
  store i32 %t47, ptr %v374, align 4
  %t48 = load i32, ptr %v374, align 4
  %t49 = mul i32 %t48, 31
  %t50 = call i32 @"?run@n7@@YAHXZ"()
  %t51 = add i32 %t49, %t50
  store i32 %t51, ptr %v374, align 4
  %t52 = load i32, ptr %v374, align 4
  %t53 = mul i32 %t52, 31
  %t54 = load i32, ptr @"?said@n7@@3IA", align 4
  %t55 = add i32 %t53, %t54
  store i32 %t55, ptr %v374, align 4
  %t56 = load i32, ptr %v374, align 4
  %t57 = mul i32 %t56, 31
  %t58 = call i32 @"?run@n8@@YAHXZ"()
  %t59 = add i32 %t57, %t58
  store i32 %t59, ptr %v374, align 4
  %t60 = load i32, ptr %v374, align 4
  %t61 = mul i32 %t60, 31
  %t62 = load i32, ptr @"?said@n8@@3IA", align 4
  %t63 = add i32 %t61, %t62
  store i32 %t63, ptr %v374, align 4
  %t64 = load i32, ptr %v374, align 4
  ret i32 %t64
}

define linkonce_odr dso_local i32 @"??$f@UD1@n0@@AEAH@n0@@YAH$$QEAUD1@0@AEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v36 = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  store ptr %a1, ptr %v37, align 8
  ret i32 0
}

$"??$f@UD1@n0@@AEAH@n0@@YAH$$QEAUD1@0@AEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@UD1@n1@@AEAH@n1@@YAH$$QEAUD1@0@AEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v67 = alloca ptr, align 8
  %v68 = alloca ptr, align 8
  store ptr %a0, ptr %v67, align 8
  store ptr %a1, ptr %v68, align 8
  ret i32 0
}

$"??$f@UD1@n1@@AEAH@n1@@YAH$$QEAUD1@0@AEAH@Z" = comdat any

define linkonce_odr dso_local void @"??$f@UD0@n2@@AEAH@n2@@YAX$$QEAUD0@0@AEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v126 = alloca ptr, align 8
  %v127 = alloca ptr, align 8
  store ptr %a0, ptr %v126, align 8
  store ptr %a1, ptr %v127, align 8
  %t0 = call i32 @"??$printf@$$V@n2@@YAHPEBD@Z"(ptr @.str.0)
  ret void
}

$"??$f@UD0@n2@@AEAH@n2@@YAX$$QEAUD0@0@AEAH@Z" = comdat any

define linkonce_odr dso_local void @"??$f@UD1@n2@@AEAH@n2@@YAX$$QEAUD1@0@AEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v126 = alloca ptr, align 8
  %v127 = alloca ptr, align 8
  store ptr %a0, ptr %v126, align 8
  store ptr %a1, ptr %v127, align 8
  %t0 = call i32 @"??$printf@$$V@n2@@YAHPEBD@Z"(ptr @.str.0)
  ret void
}

$"??$f@UD1@n2@@AEAH@n2@@YAX$$QEAUD1@0@AEAH@Z" = comdat any

define linkonce_odr dso_local void @"??$f@UD2@n2@@AEAH@n2@@YAX$$QEAUD2@0@AEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v126 = alloca ptr, align 8
  %v127 = alloca ptr, align 8
  store ptr %a0, ptr %v126, align 8
  store ptr %a1, ptr %v127, align 8
  %t0 = call i32 @"??$printf@$$V@n2@@YAHPEBD@Z"(ptr @.str.0)
  ret void
}

$"??$f@UD2@n2@@AEAH@n2@@YAX$$QEAUD2@0@AEAH@Z" = comdat any

define linkonce_odr dso_local void @"??$f@UD0@n2@@AEBH@n2@@YAX$$QEAUD0@0@AEBH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v126 = alloca ptr, align 8
  %v127 = alloca ptr, align 8
  store ptr %a0, ptr %v126, align 8
  store ptr %a1, ptr %v127, align 8
  %t0 = call i32 @"??$printf@$$V@n2@@YAHPEBD@Z"(ptr @.str.0)
  ret void
}

$"??$f@UD0@n2@@AEBH@n2@@YAX$$QEAUD0@0@AEBH@Z" = comdat any

define linkonce_odr dso_local void @"??$f@UD0@n3@@AEBUQ@2@@n3@@YAX$$QEAUD0@0@AEBUQ@0@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v170 = alloca ptr, align 8
  %v171 = alloca ptr, align 8
  store ptr %a0, ptr %v170, align 8
  store ptr %a1, ptr %v171, align 8
  %t0 = call i32 @"??$printf@$$V@n3@@YAHPEBD@Z"(ptr @.str.0)
  ret void
}

$"??$f@UD0@n3@@AEBUQ@2@@n3@@YAX$$QEAUD0@0@AEBUQ@0@@Z" = comdat any

define linkonce_odr dso_local void @"??$f@AEBUD0@n3@@AEBUQ@2@@n3@@YAXAEBUD0@0@AEBUQ@0@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v170 = alloca ptr, align 8
  %v171 = alloca ptr, align 8
  store ptr %a0, ptr %v170, align 8
  store ptr %a1, ptr %v171, align 8
  %t0 = call i32 @"??$printf@$$V@n3@@YAHPEBD@Z"(ptr @.str.0)
  ret void
}

$"??$f@AEBUD0@n3@@AEBUQ@2@@n3@@YAXAEBUD0@0@AEBUQ@0@@Z" = comdat any

define linkonce_odr dso_local void @"??$f@UD0@n4@@AEBUQ@2@@n4@@YAX$$QEAUD0@0@AEBUQ@0@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v215 = alloca ptr, align 8
  %v216 = alloca ptr, align 8
  store ptr %a0, ptr %v215, align 8
  store ptr %a1, ptr %v216, align 8
  %t0 = call i32 @"??$printf@$$V@n4@@YAHPEBD@Z"(ptr @.str.0)
  ret void
}

$"??$f@UD0@n4@@AEBUQ@2@@n4@@YAX$$QEAUD0@0@AEBUQ@0@@Z" = comdat any

define linkonce_odr dso_local void @"??$f@AEBUD0@n4@@AEBUQ@2@@n4@@YAXAEBUD0@0@AEBUQ@0@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v215 = alloca ptr, align 8
  %v216 = alloca ptr, align 8
  store ptr %a0, ptr %v215, align 8
  store ptr %a1, ptr %v216, align 8
  %t0 = call i32 @"??$printf@$$V@n4@@YAHPEBD@Z"(ptr @.str.0)
  ret void
}

$"??$f@AEBUD0@n4@@AEBUQ@2@@n4@@YAXAEBUD0@0@AEBUQ@0@@Z" = comdat any

define linkonce_odr dso_local void @"??$f@UD1@n5@@AEAH@n5@@YAX$$QEAUD1@0@AEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v251 = alloca ptr, align 8
  %v252 = alloca ptr, align 8
  store ptr %a0, ptr %v251, align 8
  store ptr %a1, ptr %v252, align 8
  %t0 = call i32 @"??$printf@$$V@n5@@YAHPEBD@Z"(ptr @.str.0)
  ret void
}

$"??$f@UD1@n5@@AEAH@n5@@YAX$$QEAUD1@0@AEAH@Z" = comdat any

define linkonce_odr dso_local void @"??$f@UD1@n5@@AEAN@n5@@YAX$$QEAUD1@0@AEAN@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v251 = alloca ptr, align 8
  %v252 = alloca ptr, align 8
  store ptr %a0, ptr %v251, align 8
  store ptr %a1, ptr %v252, align 8
  %t0 = load ptr, ptr %v251, align 8
  %t1 = load ptr, ptr %v252, align 8
  %t2 = call i32 @"??$g@N@T0@n5@@QEBAHAEAN@Z"(ptr %t0, ptr %t1)
  %t3 = call i32 @"??$printf@H@n5@@YAHPEBDH@Z"(ptr @.str.1, i32 %t2)
  ret void
}

$"??$f@UD1@n5@@AEAN@n5@@YAX$$QEAUD1@0@AEAN@Z" = comdat any

define linkonce_odr dso_local void @"??$f@UD1@n6@@AEAH@n6@@YAX$$QEAUD1@0@AEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v288 = alloca ptr, align 8
  %v289 = alloca ptr, align 8
  store ptr %a0, ptr %v288, align 8
  store ptr %a1, ptr %v289, align 8
  %t0 = load ptr, ptr %v288, align 8
  %t1 = load ptr, ptr %v289, align 8
  %t2 = call i32 @"??$g@H@T0@n6@@QEBAHAEAH@Z"(ptr %t0, ptr %t1)
  %t3 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.1, i32 %t2)
  ret void
}

$"??$f@UD1@n6@@AEAH@n6@@YAX$$QEAUD1@0@AEAH@Z" = comdat any

define linkonce_odr dso_local void @"??$f@UD1@n6@@AEAN@n6@@YAX$$QEAUD1@0@AEAN@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v288 = alloca ptr, align 8
  %v289 = alloca ptr, align 8
  store ptr %a0, ptr %v288, align 8
  store ptr %a1, ptr %v289, align 8
  %t0 = load ptr, ptr %v288, align 8
  %t1 = load ptr, ptr %v289, align 8
  %t2 = call i32 @"??$g@N@D1@n6@@QEBAHAEAN@Z"(ptr %t0, ptr %t1)
  %t3 = call i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr @.str.1, i32 %t2)
  ret void
}

$"??$f@UD1@n6@@AEAN@n6@@YAX$$QEAUD1@0@AEAN@Z" = comdat any

define linkonce_odr dso_local void @"??$f@UD1@n7@@AEAH@n7@@YAX$$QEAUD1@0@AEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v327 = alloca ptr, align 8
  %v328 = alloca ptr, align 8
  store ptr %a0, ptr %v327, align 8
  store ptr %a1, ptr %v328, align 8
  %t0 = call i32 @"??$printf@$$V@n7@@YAHPEBD@Z"(ptr @.str.0)
  ret void
}

$"??$f@UD1@n7@@AEAH@n7@@YAX$$QEAUD1@0@AEAH@Z" = comdat any

define linkonce_odr dso_local void @"??$f@UD1@n7@@AEAN@n7@@YAX$$QEAUD1@0@AEAN@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v327 = alloca ptr, align 8
  %v328 = alloca ptr, align 8
  store ptr %a0, ptr %v327, align 8
  store ptr %a1, ptr %v328, align 8
  %t0 = call i32 @"??$printf@$$V@n7@@YAHPEBD@Z"(ptr @.str.0)
  ret void
}

$"??$f@UD1@n7@@AEAN@n7@@YAX$$QEAUD1@0@AEAN@Z" = comdat any

define linkonce_odr dso_local void @"??$f@UD1@n8@@AEAH@n8@@YAX$$QEAUD1@0@AEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v366 = alloca ptr, align 8
  %v367 = alloca ptr, align 8
  store ptr %a0, ptr %v366, align 8
  store ptr %a1, ptr %v367, align 8
  %t0 = call i32 @"??$printf@$$V@n8@@YAHPEBD@Z"(ptr @.str.0)
  ret void
}

$"??$f@UD1@n8@@AEAH@n8@@YAX$$QEAUD1@0@AEAH@Z" = comdat any

define linkonce_odr dso_local void @"??$f@UD1@n8@@AEAN@n8@@YAX$$QEAUD1@0@AEAN@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v366 = alloca ptr, align 8
  %v367 = alloca ptr, align 8
  store ptr %a0, ptr %v366, align 8
  store ptr %a1, ptr %v367, align 8
  %t0 = load ptr, ptr %v366, align 8
  %t1 = load ptr, ptr %v367, align 8
  %t2 = call i32 @"??$g@N@?$T0@H@n8@@QEBAHAEAN@Z"(ptr %t0, ptr %t1)
  %t3 = call i32 @"??$printf@H@n8@@YAHPEBDH@Z"(ptr @.str.1, i32 %t2)
  ret void
}

$"??$f@UD1@n8@@AEAN@n8@@YAX$$QEAUD1@0@AEAN@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@$$V@n2@@YAHPEBD@Z"(ptr %a0) comdat {
L0:
  %v78 = alloca ptr, align 8
  store ptr %a0, ptr %v78, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %v78, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v78, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v78, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n2@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  ret i32 0
}

$"??$printf@$$V@n2@@YAHPEBD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@$$V@n3@@YAHPEBD@Z"(ptr %a0) comdat {
L0:
  %v138 = alloca ptr, align 8
  store ptr %a0, ptr %v138, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %v138, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v138, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v138, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n3@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  ret i32 0
}

$"??$printf@$$V@n3@@YAHPEBD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@$$V@n4@@YAHPEBD@Z"(ptr %a0) comdat {
L0:
  %v181 = alloca ptr, align 8
  store ptr %a0, ptr %v181, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %v181, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v181, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v181, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n4@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  ret i32 0
}

$"??$printf@$$V@n4@@YAHPEBD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@$$V@n5@@YAHPEBD@Z"(ptr %a0) comdat {
L0:
  %v226 = alloca ptr, align 8
  store ptr %a0, ptr %v226, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %v226, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v226, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v226, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n5@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  ret i32 0
}

$"??$printf@$$V@n5@@YAHPEBD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@N@T0@n5@@QEBAHAEAN@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v239 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v239, align 8
  ret i32 21
}

$"??$g@N@T0@n5@@QEBAHAEAN@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@H@n5@@YAHPEBDH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v226 = alloca ptr, align 8
  %v376 = alloca i32, align 4
  store ptr %a0, ptr %v226, align 8
  store i32 %a1, ptr %v376, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v226, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v226, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v226, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n5@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  %t8 = load i32, ptr %v376, align 4
  call void @"?say@n5@@YAXH@Z"(i32 %t8)
  ret i32 0
}

$"??$printf@H@n5@@YAHPEBDH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@H@T0@n6@@QEBAHAEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v276 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v276, align 8
  ret i32 21
}

$"??$g@H@T0@n6@@QEBAHAEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@H@n6@@YAHPEBDH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v263 = alloca ptr, align 8
  %v376 = alloca i32, align 4
  store ptr %a0, ptr %v263, align 8
  store i32 %a1, ptr %v376, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v263, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v263, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v263, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n6@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  %t8 = load i32, ptr %v376, align 4
  call void @"?say@n6@@YAXH@Z"(i32 %t8)
  ret i32 0
}

$"??$printf@H@n6@@YAHPEBDH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@N@D1@n6@@QEBAHAEAN@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v283 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v283, align 8
  ret i32 1
}

$"??$g@N@D1@n6@@QEBAHAEAN@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@$$V@n7@@YAHPEBD@Z"(ptr %a0) comdat {
L0:
  %v300 = alloca ptr, align 8
  store ptr %a0, ptr %v300, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %v300, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v300, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v300, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n7@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  ret i32 0
}

$"??$printf@$$V@n7@@YAHPEBD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@$$V@n8@@YAHPEBD@Z"(ptr %a0) comdat {
L0:
  %v339 = alloca ptr, align 8
  store ptr %a0, ptr %v339, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %v339, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v339, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v339, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n8@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  ret i32 0
}

$"??$printf@$$V@n8@@YAHPEBD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@N@?$T0@H@n8@@QEBAHAEAN@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v354 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v354, align 8
  ret i32 21
}

$"??$g@N@?$T0@H@n8@@QEBAHAEAN@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@H@n8@@YAHPEBDH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v339 = alloca ptr, align 8
  %v376 = alloca i32, align 4
  store ptr %a0, ptr %v339, align 8
  store i32 %a1, ptr %v376, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v339, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v339, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v339, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n8@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  %t8 = load i32, ptr %v376, align 4
  call void @"?say@n8@@YAXH@Z"(i32 %t8)
  ret i32 0
}

$"??$printf@H@n8@@YAHPEBDH@Z" = comdat any

define internal void @"?say@n2@@YAXH@Z"(i32 %a0) {
L0:
  %v75 = alloca i32, align 4
  store i32 %a0, ptr %v75, align 4
  %t0 = load i32, ptr @"?said@n2@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v75, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n2@@3IA", align 4
  ret void
}

define internal void @"?say@n3@@YAXH@Z"(i32 %a0) {
L0:
  %v135 = alloca i32, align 4
  store i32 %a0, ptr %v135, align 4
  %t0 = load i32, ptr @"?said@n3@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v135, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n3@@3IA", align 4
  ret void
}

define internal void @"?say@n4@@YAXH@Z"(i32 %a0) {
L0:
  %v178 = alloca i32, align 4
  store i32 %a0, ptr %v178, align 4
  %t0 = load i32, ptr @"?said@n4@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v178, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n4@@3IA", align 4
  ret void
}

define internal void @"?say@n5@@YAXH@Z"(i32 %a0) {
L0:
  %v223 = alloca i32, align 4
  store i32 %a0, ptr %v223, align 4
  %t0 = load i32, ptr @"?said@n5@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v223, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n5@@3IA", align 4
  ret void
}

define internal void @"?say@n6@@YAXH@Z"(i32 %a0) {
L0:
  %v260 = alloca i32, align 4
  store i32 %a0, ptr %v260, align 4
  %t0 = load i32, ptr @"?said@n6@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v260, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n6@@3IA", align 4
  ret void
}

define internal void @"?say@n7@@YAXH@Z"(i32 %a0) {
L0:
  %v297 = alloca i32, align 4
  store i32 %a0, ptr %v297, align 4
  %t0 = load i32, ptr @"?said@n7@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v297, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n7@@3IA", align 4
  ret void
}

define internal void @"?say@n8@@YAXH@Z"(i32 %a0) {
L0:
  %v336 = alloca i32, align 4
  store i32 %a0, ptr %v336, align 4
  %t0 = load i32, ptr @"?said@n8@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v336, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n8@@3IA", align 4
  ret void
}

@.str.0 = private unnamed_addr constant [3 x i8] c"- \00", align 1

@.str.1 = private unnamed_addr constant [4 x i8] c"%d \00", align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

