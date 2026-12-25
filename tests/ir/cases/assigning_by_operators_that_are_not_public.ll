target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@part1@@YAHXZ"() {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define dso_local i32 @"?run@part2@@YAHXZ"() {
L0:
  %t0 = call zeroext i1 @"?f@U@part2@@SA_NXZ"()
  %t1 = zext i1 %t0 to i32
  %t2 = mul nsw i32 2, %t1
  %t3 = zext i1 false to i32
  %t4 = add nsw i32 %t3, %t2
  ret i32 %t4
}

define dso_local i32 @"?run@part3@@YAHXZ"() {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define dso_local i32 @"?run@part4@@YAHXZ"() {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 false to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 false to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 false to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 true to i32
  %t20 = mul nsw i32 128, %t19
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 true to i32
  %t23 = mul nsw i32 256, %t22
  %t24 = add nsw i32 %t21, %t23
  %t25 = zext i1 false to i32
  %t26 = mul nsw i32 512, %t25
  %t27 = add nsw i32 %t24, %t26
  %t28 = zext i1 false to i32
  %t29 = mul nsw i32 1024, %t28
  %t30 = add nsw i32 %t27, %t29
  %t31 = zext i1 true to i32
  %t32 = mul nsw i32 2048, %t31
  %t33 = add nsw i32 %t30, %t32
  %t34 = zext i1 false to i32
  %t35 = mul nsw i32 4096, %t34
  %t36 = add nsw i32 %t33, %t35
  ret i32 %t36
}

define dso_local ptr @"??4P@part5@@AEAAAEAV01@H@Z"(ptr %this, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v104 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v104, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

define dso_local i32 @"?run@part5@@YAHXZ"() {
L0:
  %v126 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$in@H@P@part5@@SAHAEAV01@H@Z"(ptr %v126, i32 1)
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = call i32 @"??$in@H@F@part5@@SAHAEAVP@1@H@Z"(ptr %v126, i32 1)
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$in@H@G@part5@@SAHAEAVP@1@H@Z"(ptr %v126, i32 1)
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"??$in@PEBD@P@part5@@SAHAEAV01@PEBD@Z"(ptr %v126, ptr @.str.0)
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"??$fr@H@part5@@YAHH@Z"(i32 1)
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  ret i32 %t15
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v128 = alloca i32, align 4
  store i32 0, ptr %v128, align 4
  %t0 = load i32, ptr %v128, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?run@part1@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v128, align 4
  %t4 = load i32, ptr %v128, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?run@part2@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v128, align 4
  %t8 = load i32, ptr %v128, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?run@part3@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v128, align 4
  %t12 = load i32, ptr %v128, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?run@part4@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v128, align 4
  %t16 = load i32, ptr %v128, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?run@part5@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v128, align 4
  %t20 = load i32, ptr %v128, align 4
  ret i32 %t20
}

define linkonce_odr dso_local zeroext i1 @"?f@U@part2@@SA_NXZ"() comdat {
L0:
  ret i1 false
}

$"?f@U@part2@@SA_NXZ" = comdat any

define linkonce_odr dso_local i32 @"??$in@H@P@part5@@SAHAEAV01@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v100 = alloca ptr, align 8
  %v101 = alloca i32, align 4
  store ptr %a0, ptr %v100, align 8
  store i32 %a1, ptr %v101, align 4
  ret i32 1
}

$"??$in@H@P@part5@@SAHAEAV01@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$in@H@F@part5@@SAHAEAVP@1@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v109 = alloca ptr, align 8
  %v110 = alloca i32, align 4
  store ptr %a0, ptr %v109, align 8
  store i32 %a1, ptr %v110, align 4
  ret i32 1
}

$"??$in@H@F@part5@@SAHAEAVP@1@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$in@H@G@part5@@SAHAEAVP@1@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v116 = alloca ptr, align 8
  %v117 = alloca i32, align 4
  store ptr %a0, ptr %v116, align 8
  store i32 %a1, ptr %v117, align 4
  ret i32 0
}

$"??$in@H@G@part5@@SAHAEAVP@1@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$in@PEBD@P@part5@@SAHAEAV01@PEBD@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v100 = alloca ptr, align 8
  %v101 = alloca ptr, align 8
  store ptr %a0, ptr %v100, align 8
  store ptr %a1, ptr %v101, align 8
  ret i32 0
}

$"??$in@PEBD@P@part5@@SAHAEAV01@PEBD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$fr@H@part5@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v121 = alloca i32, align 4
  %v124 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v121, align 4
  %t0 = load i32, ptr %v121, align 4
  %t1 = call ptr @"??4P@part5@@AEAAAEAV01@H@Z"(ptr %v124, i32 %t0)
  ret i32 1
L1:
  ret i32 0
}

$"??$fr@H@part5@@YAHH@Z" = comdat any

@.str.0 = private unnamed_addr constant [1 x i8] c"\00", align 1

