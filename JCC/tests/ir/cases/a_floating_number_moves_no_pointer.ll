target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?p@@3PEADEA" = dso_local global ptr null, align 8

@"?n@@3HA" = dso_local global i32 0, align 4

@"?s1_a@@3US1@@A" = dso_local global [1 x i8] zeroinitializer, align 1

@"?s2_a@@3US2@@A" = dso_local global [1 x i8] zeroinitializer, align 1

@"?s3_a@@3US3@@A" = dso_local global [1 x i8] zeroinitializer, align 1

@"?s4_a@@3US4@@A" = dso_local global [1 x i8] zeroinitializer, align 1

@"?s1_c@@3US1@@A" = dso_local global [1 x i8] zeroinitializer, align 1

@"?s2_c@@3US2@@A" = dso_local global [1 x i8] zeroinitializer, align 1

@"?s3_c@@3US3@@A" = dso_local global [1 x i8] zeroinitializer, align 1

@"?s4_c@@3US4@@A" = dso_local global [1 x i8] zeroinitializer, align 1

@"?s1_d@@3US1@@A" = dso_local global [1 x i8] zeroinitializer, align 1

@"?s2_d@@3US2@@A" = dso_local global [1 x i8] zeroinitializer, align 1

@"?s3_d@@3US3@@A" = dso_local global [1 x i8] zeroinitializer, align 1

@"?s4_d@@3US4@@A" = dso_local global [1 x i8] zeroinitializer, align 1

define dso_local i32 @"?c_j@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$show@AEAPEADUS1@@@@YAHAEAPEAD$$QEAUS1@@@Z"(ptr @"?p@@3PEADEA", ptr %m0)
  %t1 = call i32 @"??$show@AEAPEADUS2@@@@YAHAEAPEAD$$QEAUS2@@@Z"(ptr @"?p@@3PEADEA", ptr %m1)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$show@AEAPEADUS3@@@@YAHAEAPEAD$$QEAUS3@@@Z"(ptr @"?p@@3PEADEA", ptr %m2)
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$show@AEAPEADUS4@@@@YAHAEAPEAD$$QEAUS4@@@Z"(ptr @"?p@@3PEADEA", ptr %m3)
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define dso_local i32 @"?c_k@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call zeroext i1 @"??$dr@US1@@@@YA_NUS1@@@Z"(i8 %t0)
  %t2 = load i8, ptr %m1, align 1
  %t3 = call zeroext i1 @"??$dr@US2@@@@YA_NUS2@@@Z"(i8 %t2)
  %t4 = zext i1 %t3 to i32
  %t5 = mul nsw i32 %t4, 10
  %t6 = zext i1 %t1 to i32
  %t7 = add nsw i32 %t6, %t5
  %t8 = load i8, ptr %m2, align 1
  %t9 = call zeroext i1 @"??$dr@US3@@@@YA_NUS3@@@Z"(i8 %t8)
  %t10 = zext i1 %t9 to i32
  %t11 = mul nsw i32 %t10, 100
  %t12 = add nsw i32 %t7, %t11
  ret i32 %t12
}

define dso_local i32 @"?u_a@@YAHXZ"() {
L0:
  %t0 = call zeroext i1 @"??$a@US1@@@@YA_NAEAUS1@@@Z"(ptr @"?s1_a@@3US1@@A")
  %t1 = call zeroext i1 @"??$a@US2@@@@YA_NAEAUS2@@@Z"(ptr @"?s2_a@@3US2@@A")
  %t2 = zext i1 %t1 to i32
  %t3 = mul nsw i32 %t2, 10
  %t4 = zext i1 %t0 to i32
  %t5 = add nsw i32 %t4, %t3
  %t6 = call zeroext i1 @"??$a@US3@@@@YA_NAEAUS3@@@Z"(ptr @"?s3_a@@3US3@@A")
  %t7 = zext i1 %t6 to i32
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t5, %t8
  %t10 = call zeroext i1 @"??$a@US4@@@@YA_NAEAUS4@@@Z"(ptr @"?s4_a@@3US4@@A")
  %t11 = zext i1 %t10 to i32
  %t12 = mul nsw i32 %t11, 1000
  %t13 = add nsw i32 %t9, %t12
  ret i32 %t13
}

define dso_local i32 @"?u_c@@YAHXZ"() {
L0:
  %t0 = call zeroext i1 @"??$c@US1@@@@YA_NAEAUS1@@@Z"(ptr @"?s1_c@@3US1@@A")
  %t1 = call zeroext i1 @"??$c@US2@@@@YA_NAEAUS2@@@Z"(ptr @"?s2_c@@3US2@@A")
  %t2 = zext i1 %t1 to i32
  %t3 = mul nsw i32 %t2, 10
  %t4 = zext i1 %t0 to i32
  %t5 = add nsw i32 %t4, %t3
  %t6 = call zeroext i1 @"??$c@US3@@@@YA_NAEAUS3@@@Z"(ptr @"?s3_c@@3US3@@A")
  %t7 = zext i1 %t6 to i32
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t5, %t8
  %t10 = call zeroext i1 @"??$c@US4@@@@YA_NAEAUS4@@@Z"(ptr @"?s4_c@@3US4@@A")
  %t11 = zext i1 %t10 to i32
  %t12 = mul nsw i32 %t11, 1000
  %t13 = add nsw i32 %t9, %t12
  ret i32 %t13
}

define dso_local i32 @"?u_d@@YAHXZ"() {
L0:
  %t0 = call zeroext i1 @"??$d@US1@@@@YA_NAEAUS1@@@Z"(ptr @"?s1_d@@3US1@@A")
  %t1 = call zeroext i1 @"??$d@US2@@@@YA_NAEAUS2@@@Z"(ptr @"?s2_d@@3US2@@A")
  %t2 = zext i1 %t1 to i32
  %t3 = mul nsw i32 %t2, 10
  %t4 = zext i1 %t0 to i32
  %t5 = add nsw i32 %t4, %t3
  %t6 = call zeroext i1 @"??$d@US3@@@@YA_NAEAUS3@@@Z"(ptr @"?s3_d@@3US3@@A")
  %t7 = zext i1 %t6 to i32
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t5, %t8
  %t10 = call zeroext i1 @"??$d@US4@@@@YA_NAEAUS4@@@Z"(ptr @"?s4_d@@3US4@@A")
  %t11 = zext i1 %t10 to i32
  %t12 = mul nsw i32 %t11, 1000
  %t13 = add nsw i32 %t9, %t12
  ret i32 %t13
}

define dso_local i32 @"?c_beside@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$show@AEAPEADUS1@other@@@@YAHAEAPEAD$$QEAUS1@other@@@Z"(ptr @"?p@@3PEADEA", ptr %m0)
  %t1 = call i32 @"??$show@AEAPEADUS2@other@@@@YAHAEAPEAD$$QEAUS2@other@@@Z"(ptr @"?p@@3PEADEA", ptr %m1)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$show@AEAPEADUS3@other@@@@YAHAEAPEAD$$QEAUS3@other@@@Z"(ptr @"?p@@3PEADEA", ptr %m2)
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$show@AEAPEADUS4@other@@@@YAHAEAPEAD$$QEAUS4@other@@@Z"(ptr @"?p@@3PEADEA", ptr %m3)
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define dso_local i32 @"?c_n@@YAHXZ"() {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 %t4, 4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 false to i32
  %t8 = mul nsw i32 %t7, 8
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 false to i32
  %t11 = mul nsw i32 %t10, 16
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 %t13, 32
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 %t16, 64
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 true to i32
  %t20 = mul nsw i32 %t19, 128
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 true to i32
  %t23 = mul nsw i32 %t22, 256
  %t24 = add nsw i32 %t21, %t23
  ret i32 %t24
}

define dso_local i32 @"?c_o@@YAHXZ"() {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 %t4, 4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 %t7, 8
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 %t10, 16
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 false to i32
  %t14 = mul nsw i32 %t13, 32
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 %t16, 64
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 false to i32
  %t20 = mul nsw i32 %t19, 128
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 true to i32
  %t23 = mul nsw i32 %t22, 256
  %t24 = add nsw i32 %t21, %t23
  %t25 = zext i1 true to i32
  %t26 = mul nsw i32 %t25, 512
  %t27 = add nsw i32 %t24, %t26
  %t28 = zext i1 false to i32
  %t29 = mul nsw i32 %t28, 1024
  %t30 = add nsw i32 %t27, %t29
  ret i32 %t30
}

define dso_local i32 @"?c_casts@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$q@AEBUC0@@UC1@@@@YAHXZ"()
  %t1 = call i32 @"??$q@UC0@@UH1@@@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$q@AEAUC0@@UJ1@@@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$q@UC0@@UE1@@@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"??$q@UH1@@UC0@@@@YAHXZ"()
  %t11 = mul nsw i32 %t10, 10000
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v208 = alloca i32, align 4
  store i32 0, ptr %v208, align 4
  %t0 = load i32, ptr %v208, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_j@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v208, align 4
  %t4 = load i32, ptr %v208, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_k@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v208, align 4
  %t8 = load i32, ptr %v208, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_beside@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v208, align 4
  %t12 = load i32, ptr %v208, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_n@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v208, align 4
  %t16 = load i32, ptr %v208, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_o@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v208, align 4
  %t20 = load i32, ptr %v208, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_casts@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v208, align 4
  %t24 = load i32, ptr %v208, align 4
  %t25 = and i32 %t24, 2147483647
  ret i32 %t25
}

define linkonce_odr dso_local i32 @"??$show@AEAPEADUS1@@@@YAHAEAPEAD$$QEAUS1@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v36 = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  store ptr %a1, ptr %v37, align 8
  ret i32 0
}

$"??$show@AEAPEADUS1@@@@YAHAEAPEAD$$QEAUS1@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$show@AEAPEADUS2@@@@YAHAEAPEAD$$QEAUS2@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v36 = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  store ptr %a1, ptr %v37, align 8
  ret i32 0
}

$"??$show@AEAPEADUS2@@@@YAHAEAPEAD$$QEAUS2@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$show@AEAPEADUS3@@@@YAHAEAPEAD$$QEAUS3@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v36 = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  store ptr %a1, ptr %v37, align 8
  ret i32 0
}

$"??$show@AEAPEADUS3@@@@YAHAEAPEAD$$QEAUS3@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$show@AEAPEADUS4@@@@YAHAEAPEAD$$QEAUS4@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v36 = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  store ptr %a1, ptr %v37, align 8
  ret i32 0
}

$"??$show@AEAPEADUS4@@@@YAHAEAPEAD$$QEAUS4@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$dr@US1@@@@YA_NUS1@@@Z"(i8 %a0) comdat {
L0:
  %v42 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v42, align 1
  ret i1 false
}

$"??$dr@US1@@@@YA_NUS1@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$dr@US2@@@@YA_NUS2@@@Z"(i8 %a0) comdat {
L0:
  %v42 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v42, align 1
  ret i1 false
}

$"??$dr@US2@@@@YA_NUS2@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$dr@US3@@@@YA_NUS3@@@Z"(i8 %a0) comdat {
L0:
  %v42 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v42, align 1
  ret i1 false
}

$"??$dr@US3@@@@YA_NUS3@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$a@US1@@@@YA_NAEAUS1@@@Z"(ptr %a0) comdat {
L0:
  %v47 = alloca ptr, align 8
  store ptr %a0, ptr %v47, align 8
  ret i1 false
}

$"??$a@US1@@@@YA_NAEAUS1@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$a@US2@@@@YA_NAEAUS2@@@Z"(ptr %a0) comdat {
L0:
  %v47 = alloca ptr, align 8
  store ptr %a0, ptr %v47, align 8
  ret i1 false
}

$"??$a@US2@@@@YA_NAEAUS2@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$a@US3@@@@YA_NAEAUS3@@@Z"(ptr %a0) comdat {
L0:
  %v47 = alloca ptr, align 8
  store ptr %a0, ptr %v47, align 8
  ret i1 false
}

$"??$a@US3@@@@YA_NAEAUS3@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$a@US4@@@@YA_NAEAUS4@@@Z"(ptr %a0) comdat {
L0:
  %v47 = alloca ptr, align 8
  store ptr %a0, ptr %v47, align 8
  ret i1 false
}

$"??$a@US4@@@@YA_NAEAUS4@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$c@US1@@@@YA_NAEAUS1@@@Z"(ptr %a0) comdat {
L0:
  %v56 = alloca ptr, align 8
  store ptr %a0, ptr %v56, align 8
  ret i1 false
}

$"??$c@US1@@@@YA_NAEAUS1@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$c@US2@@@@YA_NAEAUS2@@@Z"(ptr %a0) comdat {
L0:
  %v56 = alloca ptr, align 8
  store ptr %a0, ptr %v56, align 8
  ret i1 false
}

$"??$c@US2@@@@YA_NAEAUS2@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$c@US3@@@@YA_NAEAUS3@@@Z"(ptr %a0) comdat {
L0:
  %v56 = alloca ptr, align 8
  store ptr %a0, ptr %v56, align 8
  ret i1 false
}

$"??$c@US3@@@@YA_NAEAUS3@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$c@US4@@@@YA_NAEAUS4@@@Z"(ptr %a0) comdat {
L0:
  %v56 = alloca ptr, align 8
  store ptr %a0, ptr %v56, align 8
  ret i1 false
}

$"??$c@US4@@@@YA_NAEAUS4@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$d@US1@@@@YA_NAEAUS1@@@Z"(ptr %a0) comdat {
L0:
  %v65 = alloca ptr, align 8
  store ptr %a0, ptr %v65, align 8
  ret i1 false
}

$"??$d@US1@@@@YA_NAEAUS1@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$d@US2@@@@YA_NAEAUS2@@@Z"(ptr %a0) comdat {
L0:
  %v65 = alloca ptr, align 8
  store ptr %a0, ptr %v65, align 8
  ret i1 false
}

$"??$d@US2@@@@YA_NAEAUS2@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$d@US3@@@@YA_NAEAUS3@@@Z"(ptr %a0) comdat {
L0:
  %v65 = alloca ptr, align 8
  store ptr %a0, ptr %v65, align 8
  ret i1 false
}

$"??$d@US3@@@@YA_NAEAUS3@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$d@US4@@@@YA_NAEAUS4@@@Z"(ptr %a0) comdat {
L0:
  %v65 = alloca ptr, align 8
  store ptr %a0, ptr %v65, align 8
  ret i1 false
}

$"??$d@US4@@@@YA_NAEAUS4@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$show@AEAPEADUS1@other@@@@YAHAEAPEAD$$QEAUS1@other@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v36 = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  store ptr %a1, ptr %v37, align 8
  ret i32 0
}

$"??$show@AEAPEADUS1@other@@@@YAHAEAPEAD$$QEAUS1@other@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$show@AEAPEADUS2@other@@@@YAHAEAPEAD$$QEAUS2@other@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v36 = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  store ptr %a1, ptr %v37, align 8
  ret i32 0
}

$"??$show@AEAPEADUS2@other@@@@YAHAEAPEAD$$QEAUS2@other@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$show@AEAPEADUS3@other@@@@YAHAEAPEAD$$QEAUS3@other@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v36 = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  store ptr %a1, ptr %v37, align 8
  ret i32 0
}

$"??$show@AEAPEADUS3@other@@@@YAHAEAPEAD$$QEAUS3@other@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$show@AEAPEADUS4@other@@@@YAHAEAPEAD$$QEAUS4@other@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v36 = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  store ptr %a1, ptr %v37, align 8
  ret i32 1
}

$"??$show@AEAPEADUS4@other@@@@YAHAEAPEAD$$QEAUS4@other@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$q@AEBUC0@@UC1@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$q@AEBUC0@@UC1@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$q@UC0@@UH1@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$q@UC0@@UH1@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$q@AEAUC0@@UJ1@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$q@AEAUC0@@UJ1@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$q@UC0@@UE1@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$q@UC0@@UE1@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$q@UH1@@UC0@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$q@UH1@@UC0@@@@YAHXZ" = comdat any

