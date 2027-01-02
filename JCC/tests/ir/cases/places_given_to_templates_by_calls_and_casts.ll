target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?shared@S@@2HA" = dso_local global i32 9, align 4

@"?s@@3US@@A" = dso_local global [8 x i8] c"\03\00\00\00\04\00\00\00", align 4

@"?arr@@3PAHA" = dso_local global [4 x i32] [i32 10, i32 20, i32 30, i32 40], align 16

@"?one@@3HA" = dso_local global i32 7, align 4

@"?levels@@3U?$Level@$02@@A" = dso_local global [16 x i8] c"d\00\00\00\01\00\00\00\02\00\00\00\03\00\00\00", align 4

@"?two@@3UTwo@@A" = dso_local global [16 x i8] c"\01\00\00\00\02\00\00\00\05\00\00\00\06\00\00\00", align 4

define dso_local i32 @"?given@@YAHU?$Pointed@$C1?arr@@3PAHA02@@@@Z"(i8 %a0) {
L0:
  %v72 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v72, align 1
  ret i32 1
}

define dso_local i32 @"?given@@YAHU?$Pointed@$C1?arr@@3PAHA00@@@@Z"(i8 %a0) {
L0:
  %v74 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v74, align 1
  ret i32 2
}

define dso_local i32 @"?given@@YAHU?$Referred@$C1?arr@@3PAHA01@@@@Z"(i8 %a0) {
L0:
  %v76 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v76, align 1
  ret i32 3
}

define dso_local i32 @"?given@@YAHU?$Referred@$61?s@@3US@@An@@@@@Z"(i8 %a0) {
L0:
  %v78 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v78, align 1
  ret i32 4
}

define dso_local i32 @"?given@@YAHU?$OfS@$1?s@@3US@@A@@@Z"(i8 %a0) {
L0:
  %v80 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v80, align 1
  ret i32 5
}

define dso_local i32 @"?given@@YAHU?$OfS@$61?two@@3UTwo@@AS@@@@@Z"(i8 %a0) {
L0:
  %v82 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v82, align 1
  ret i32 6
}

define dso_local i32 @"?given@@YAHU?$Pointed@$6661?levels@@3U?$Level@$02@@A?$Level@$01@@?$Level@$00@@at@@@@@Z"(i8 %a0) {
L0:
  %v84 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v84, align 1
  ret i32 7
}

define dso_local i32 @"?given@@YAHU?$Pointed@$C661?two@@3UTwo@@A?$Held@H@@w@@00@@@@Z"(i8 %a0) {
L0:
  %v86 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v86, align 1
  ret i32 8
}

define dso_local i32 @"?given@@YAHU?$Referred@$1?shared@S@@2HA@@@Z"(i8 %a0) {
L0:
  %v88 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v88, align 1
  ret i32 9
}

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  call void @"?set@?$Pointed@$C1?arr@@3PAHA02@@@SAXH@Z"(i32 41)
  %t0 = sext i32 3 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"?arr@@3PAHA", i64 %t1
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 100
  %t5 = load i8, ptr %m0, align 1
  %t6 = call i32 @"?given@@YAHU?$Pointed@$C1?arr@@3PAHA02@@@@Z"(i8 %t5)
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t4, %t7
  %t9 = call i32 @"?get@?$Pointed@$C1?arr@@3PAHA01@@@SAHXZ"()
  %t10 = add nsw i32 %t8, %t9
  ret i32 %t10
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  call void @"?set@?$Referred@$C1?arr@@3PAHA01@@@SAXH@Z"(i32 31)
  %t0 = sext i32 2 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"?arr@@3PAHA", i64 %t1
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = load i8, ptr %m0, align 1
  %t6 = call i32 @"?given@@YAHU?$Referred@$C1?arr@@3PAHA01@@@@Z"(i8 %t5)
  %t7 = add nsw i32 %t4, %t6
  %t8 = load i8, ptr %m1, align 1
  %t9 = call i32 @"?given@@YAHU?$Pointed@$C1?arr@@3PAHA00@@@@Z"(i8 %t8)
  %t10 = add nsw i32 %t7, %t9
  ret i32 %t10
}

define dso_local i32 @"?c_3@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"?get@?$Referred@$61?s@@3US@@An@@@@SAHXZ"()
  %t1 = mul nsw i32 %t0, 100
  %t2 = load i8, ptr %m0, align 1
  %t3 = call i32 @"?given@@YAHU?$Referred@$61?s@@3US@@An@@@@@Z"(i8 %t2)
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t1, %t4
  %t6 = call i32 @"?get@?$Referred@$1?one@@3HA@@SAHXZ"()
  %t7 = add nsw i32 %t5, %t6
  %t8 = call i32 @"?get@?$Pointed@$1?one@@3HA@@SAHXZ"()
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

define dso_local i32 @"?c_4@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"?get@?$OfS@$1?s@@3US@@A@@SAHXZ"()
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i8, ptr %m0, align 1
  %t3 = call i32 @"?given@@YAHU?$OfS@$1?s@@3US@@A@@@Z"(i8 %t2)
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define dso_local i32 @"?c_5@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"?get@?$OfS@$61?two@@3UTwo@@AS@@@@SAHXZ"()
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i8, ptr %m0, align 1
  %t3 = call i32 @"?given@@YAHU?$OfS@$61?two@@3UTwo@@AS@@@@@Z"(i8 %t2)
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define dso_local i32 @"?c_6@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"?get@?$Pointed@$6661?levels@@3U?$Level@$02@@A?$Level@$01@@?$Level@$00@@at@@@@SAHXZ"()
  %t1 = mul nsw i32 %t0, 100
  %t2 = load i8, ptr %m0, align 1
  %t3 = call i32 @"?given@@YAHU?$Pointed@$6661?levels@@3U?$Level@$02@@A?$Level@$01@@?$Level@$00@@at@@@@@Z"(i8 %t2)
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t1, %t4
  %t6 = call i32 @"?get@?$Pointed@$66661?levels@@3U?$Level@$02@@A?$Level@$01@@?$Level@$00@@?$Level@$0A@@@at@@@@SAHXZ"()
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

define dso_local i32 @"?c_7@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"?get@?$Pointed@$C661?two@@3UTwo@@A?$Held@H@@w@@00@@@SAHXZ"()
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i8, ptr %m0, align 1
  %t3 = call i32 @"?given@@YAHU?$Pointed@$C661?two@@3UTwo@@A?$Held@H@@w@@00@@@@Z"(i8 %t2)
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define dso_local i32 @"?c_8@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  call void @"?set@?$Referred@$1?shared@S@@2HA@@SAXH@Z"(i32 8)
  %t0 = load i32, ptr @"?shared@S@@2HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i8, ptr %m0, align 1
  %t3 = call i32 @"?given@@YAHU?$Referred@$1?shared@S@@2HA@@@Z"(i8 %t2)
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define dso_local i32 @"?c_9@@YAHXZ"() {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 1000
  %t2 = zext i1 true to i32
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 true to i32
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 false to i32
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

define dso_local i32 @"?c_10@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$any@$MAEAHC1?arr@@3PAHA00@@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"??$any@$1?s@@3US@@A@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"??$any@$MAEAY01H661?two@@3UTwo@@A?$Held@H@@w@@@@YAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v101 = alloca i32, align 4
  store i32 0, ptr %v101, align 4
  %t0 = load i32, ptr %v101, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_1@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v101, align 4
  %t4 = load i32, ptr %v101, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_2@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v101, align 4
  %t8 = load i32, ptr %v101, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_3@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v101, align 4
  %t12 = load i32, ptr %v101, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_4@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v101, align 4
  %t16 = load i32, ptr %v101, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_5@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v101, align 4
  %t20 = load i32, ptr %v101, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_6@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v101, align 4
  %t24 = load i32, ptr %v101, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_7@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v101, align 4
  %t28 = load i32, ptr %v101, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?c_8@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v101, align 4
  %t32 = load i32, ptr %v101, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?c_9@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v101, align 4
  %t36 = load i32, ptr %v101, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?c_10@@YAHXZ"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v101, align 4
  %t40 = load i32, ptr %v101, align 4
  %t41 = and i32 %t40, 2147483647
  ret i32 %t41
}

define linkonce_odr dso_local void @"?set@?$Pointed@$C1?arr@@3PAHA02@@@SAXH@Z"(i32 %a0) comdat {
L0:
  %v49 = alloca i32, align 4
  store i32 %a0, ptr %v49, align 4
  %t0 = load i32, ptr %v49, align 4
  %t1 = getelementptr inbounds i8, ptr @"?arr@@3PAHA", i64 12
  store i32 %t0, ptr %t1, align 4
  ret void
}

$"?set@?$Pointed@$C1?arr@@3PAHA02@@@SAXH@Z" = comdat any

define linkonce_odr dso_local i32 @"?get@?$Pointed@$C1?arr@@3PAHA01@@@SAHXZ"() comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?arr@@3PAHA", i64 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?get@?$Pointed@$C1?arr@@3PAHA01@@@SAHXZ" = comdat any

define linkonce_odr dso_local void @"?set@?$Referred@$C1?arr@@3PAHA01@@@SAXH@Z"(i32 %a0) comdat {
L0:
  %v56 = alloca i32, align 4
  store i32 %a0, ptr %v56, align 4
  %t0 = load i32, ptr %v56, align 4
  %t1 = getelementptr inbounds i8, ptr @"?arr@@3PAHA", i64 8
  store i32 %t0, ptr %t1, align 4
  ret void
}

$"?set@?$Referred@$C1?arr@@3PAHA01@@@SAXH@Z" = comdat any

define linkonce_odr dso_local i32 @"?get@?$Referred@$61?s@@3US@@An@@@@SAHXZ"() comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?s@@3US@@A", i64 4
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?get@?$Referred@$61?s@@3US@@An@@@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?get@?$Referred@$1?one@@3HA@@SAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?one@@3HA", align 4
  ret i32 %t0
}

$"?get@?$Referred@$1?one@@3HA@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?get@?$Pointed@$1?one@@3HA@@SAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?one@@3HA", align 4
  ret i32 %t0
}

$"?get@?$Pointed@$1?one@@3HA@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?get@?$OfS@$1?s@@3US@@A@@SAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?s@@3US@@A", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = getelementptr inbounds i8, ptr @"?s@@3US@@A", i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"?get@?$OfS@$1?s@@3US@@A@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?get@?$OfS@$61?two@@3UTwo@@AS@@@@SAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?two@@3UTwo@@A", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = getelementptr inbounds i8, ptr @"?two@@3UTwo@@A", i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"?get@?$OfS@$61?two@@3UTwo@@AS@@@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?get@?$Pointed@$6661?levels@@3U?$Level@$02@@A?$Level@$01@@?$Level@$00@@at@@@@SAHXZ"() comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?levels@@3U?$Level@$02@@A", i64 4
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?get@?$Pointed@$6661?levels@@3U?$Level@$02@@A?$Level@$01@@?$Level@$00@@at@@@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?get@?$Pointed@$66661?levels@@3U?$Level@$02@@A?$Level@$01@@?$Level@$00@@?$Level@$0A@@@at@@@@SAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?levels@@3U?$Level@$02@@A", align 4
  ret i32 %t0
}

$"?get@?$Pointed@$66661?levels@@3U?$Level@$02@@A?$Level@$01@@?$Level@$00@@?$Level@$0A@@@at@@@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?get@?$Pointed@$C661?two@@3UTwo@@A?$Held@H@@w@@00@@@SAHXZ"() comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?two@@3UTwo@@A", i64 12
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?get@?$Pointed@$C661?two@@3UTwo@@A?$Held@H@@w@@00@@@SAHXZ" = comdat any

define linkonce_odr dso_local void @"?set@?$Referred@$1?shared@S@@2HA@@SAXH@Z"(i32 %a0) comdat {
L0:
  %v56 = alloca i32, align 4
  store i32 %a0, ptr %v56, align 4
  %t0 = load i32, ptr %v56, align 4
  store i32 %t0, ptr @"?shared@S@@2HA", align 4
  ret void
}

$"?set@?$Referred@$1?shared@S@@2HA@@SAXH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$any@$MAEAHC1?arr@@3PAHA00@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 4 to i32
  ret i32 %t0
}

$"??$any@$MAEAHC1?arr@@3PAHA00@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$any@$1?s@@3US@@A@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 8 to i32
  ret i32 %t0
}

$"??$any@$1?s@@3US@@A@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$any@$MAEAY01H661?two@@3UTwo@@A?$Held@H@@w@@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 8 to i32
  ret i32 %t0
}

$"??$any@$MAEAY01H661?two@@3UTwo@@A?$Held@H@@w@@@@YAHXZ" = comdat any

