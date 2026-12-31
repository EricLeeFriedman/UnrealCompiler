target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?said@n0@@3IA" = internal global i32 0, align 4

@"?said@n1@@3IA" = internal global i32 0, align 4

@"?said@n2@@3IA" = internal global i32 0, align 4

@"?said@n3@@3IA" = internal global i32 0, align 4

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v395 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v395, align 8
  %t0 = load ptr, ptr %v395, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal void @"global.init.0"() {
L0:
  %m0 = alloca [4 x i8], align 4
  store i32 1, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 @"?l@n3@@3V<lambda_1>@0?A0x74C3D617@1@A", ptr align 1 %m0, i64 4, i1 false)
  ret void
}

@"?l@n3@@3V<lambda_1>@0?A0x74C3D617@1@A" = internal global [4 x i8] zeroinitializer, align 4

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %v397 = alloca ptr, align 8
  %v398 = alloca ptr, align 8
  %v399 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v397, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v398, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 16
  store ptr %c2, ptr %v399, align 8
  %t0 = load ptr, ptr %v397, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal void @"global.init.1"() {
L0:
  %m0 = alloca [24 x i8], align 8
  store i32 3, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store double 0x3FF0000000000000, ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 16
  store i32 4, ptr %t1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 @"?l2@n3@@3V<lambda_1>@0?A0x74C3D617@1@A", ptr align 1 %m0, i64 24, i1 false)
  ret void
}

@"?l2@n3@@3V<lambda_1>@0?A0x74C3D617@1@A" = internal global [24 x i8] zeroinitializer, align 8

@"?said@n4@@3IA" = internal global i32 0, align 4

define dso_local i32 @"?run@n0@@YAHXZ"() {
L0:
  call void @"??$ps@UA@n0@@UA2@2@UA3@2@UA4@2@UA5@2@UA6@2@UT1@2@UT2@2@UT3@2@UT4@2@UT5@2@UT6@2@UT7@2@UT8@2@UT9@2@@n0@@YAXXZ"()
  %t0 = call i32 @"??$printf@$$V@n0@@YAHPEBD@Z"(ptr @.str.0)
  call void @"??$ps@UU1@n0@@UU2@2@UU4@2@UU5@2@UU6@2@UU7@2@UU8@2@UU9@2@@n0@@YAXXZ"()
  %t1 = call i32 @"??$printf@$$V@n0@@YAHPEBD@Z"(ptr @.str.0)
  call void @"??$ps@TV1@n0@@UV2@2@UV3@2@UV4@2@UV5@2@UV6@2@UV8@2@UV9@2@U?$W@UA@n0@@@2@U?$W@H@2@U?$W@PEAUA@n0@@@2@U?$W@UT1@n0@@@2@@n0@@YAXXZ"()
  ret i32 0
}

define dso_local i32 @"?run@n1@@YAHXZ"() {
L0:
  call void @"??$ps@UA@n1@@UD@2@UE@2@UF@2@UG@2@UH@2@UI@2@TU@2@UJ@2@TK@2@UK2@2@HPEAH@n1@@YAXXZ"()
  %t0 = call i32 @"??$printf@_N_N_N_N@n1@@YAHPEBD_N111@Z"(ptr @.str.1, i1 zeroext true, i1 zeroext true, i1 zeroext false, i1 zeroext false)
  ret i32 0
}

define dso_local i32 @"?run@n2@@YAHXZ"() {
L0:
  call void @"??$ps@UA@n2@@UP2@2@UQ@2@UP3@2@UM@2@UP4@2@UP5@2@UP6@2@UP8@2@UA9@2@UP9@2@UN@2@UNN@2@HPEAH$$BY02H$$BY0A@H$$BY01U12@$$BY01U62@@n2@@YAXXZ"()
  ret i32 0
}

define dso_local i32 @"?run@n3@@YAHXZ"() {
L0:
  call void @"??$ps@UA@n3@@UD@2@UB9@2@UB8@2@UB7@2@UB6@2@UB5@2@UB4@2@UB3@2@UB2@2@UC1@2@UC2@2@UC3@2@UC4@2@UC5@2@TC6@2@UC7@2@UC8@2@UC9@2@@n3@@YAXXZ"()
  call void @"??$ps@V<lambda_1>@l@?A0x74C3D617@n3@@V1l2@?A0x74C3D617@3@HPEAH$$TUD1@3@UD2@3@UD3@3@UD4@3@UD5@3@@n3@@YAXXZ"()
  %t0 = call i32 @"??$printf@_N_N_N_N_N@n3@@YAHPEBD_N1111@Z"(ptr @.str.2, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext false)
  ret i32 0
}

define dso_local i32 @"?run@n4@@YAHXZ"() {
L0:
  call void @"??$ps@VA@n4@@VB@2@VC@2@VD@2@UE@2@UF@2@UG@2@UH@2@@n4@@YAXXZ"()
  ret i32 0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v495 = alloca i32, align 4
  store i32 7, ptr %v495, align 4
  %t0 = load i32, ptr %v495, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?run@n0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v495, align 4
  %t4 = load i32, ptr %v495, align 4
  %t5 = mul i32 %t4, 31
  %t6 = load i32, ptr @"?said@n0@@3IA", align 4
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v495, align 4
  %t8 = load i32, ptr %v495, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?run@n1@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v495, align 4
  %t12 = load i32, ptr %v495, align 4
  %t13 = mul i32 %t12, 31
  %t14 = load i32, ptr @"?said@n1@@3IA", align 4
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v495, align 4
  %t16 = load i32, ptr %v495, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?run@n2@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v495, align 4
  %t20 = load i32, ptr %v495, align 4
  %t21 = mul i32 %t20, 31
  %t22 = load i32, ptr @"?said@n2@@3IA", align 4
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v495, align 4
  %t24 = load i32, ptr %v495, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?run@n3@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v495, align 4
  %t28 = load i32, ptr %v495, align 4
  %t29 = mul i32 %t28, 31
  %t30 = load i32, ptr @"?said@n3@@3IA", align 4
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v495, align 4
  %t32 = load i32, ptr %v495, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?run@n4@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v495, align 4
  %t36 = load i32, ptr %v495, align 4
  %t37 = mul i32 %t36, 31
  %t38 = load i32, ptr @"?said@n4@@3IA", align 4
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v495, align 4
  %t40 = load i32, ptr %v495, align 4
  ret i32 %t40
}

define linkonce_odr dso_local void @"??$ps@UA@n0@@UA2@2@UA3@2@UA4@2@UA5@2@UA6@2@UT1@2@UT2@2@UT3@2@UT4@2@UT5@2@UT6@2@UT7@2@UT8@2@UT9@2@@n0@@YAXXZ"() comdat {
L0:
  call void @"??$p@UA@n0@@@n0@@YAXXZ"()
  call void @"??$p@UA2@n0@@@n0@@YAXXZ"()
  call void @"??$p@UA3@n0@@@n0@@YAXXZ"()
  call void @"??$p@UA4@n0@@@n0@@YAXXZ"()
  call void @"??$p@UA5@n0@@@n0@@YAXXZ"()
  call void @"??$p@UA6@n0@@@n0@@YAXXZ"()
  call void @"??$p@UT1@n0@@@n0@@YAXXZ"()
  call void @"??$p@UT2@n0@@@n0@@YAXXZ"()
  call void @"??$p@UT3@n0@@@n0@@YAXXZ"()
  call void @"??$p@UT4@n0@@@n0@@YAXXZ"()
  call void @"??$p@UT5@n0@@@n0@@YAXXZ"()
  call void @"??$p@UT6@n0@@@n0@@YAXXZ"()
  call void @"??$p@UT7@n0@@@n0@@YAXXZ"()
  call void @"??$p@UT8@n0@@@n0@@YAXXZ"()
  call void @"??$p@UT9@n0@@@n0@@YAXXZ"()
  ret void
}

$"??$ps@UA@n0@@UA2@2@UA3@2@UA4@2@UA5@2@UA6@2@UT1@2@UT2@2@UT3@2@UT4@2@UT5@2@UT6@2@UT7@2@UT8@2@UT9@2@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local i32 @"??$printf@$$V@n0@@YAHPEBD@Z"(ptr %a0) comdat {
L0:
  %v18 = alloca ptr, align 8
  store ptr %a0, ptr %v18, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %v18, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v18, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v18, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n0@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  ret i32 0
}

$"??$printf@$$V@n0@@YAHPEBD@Z" = comdat any

define linkonce_odr dso_local void @"??$ps@UU1@n0@@UU2@2@UU4@2@UU5@2@UU6@2@UU7@2@UU8@2@UU9@2@@n0@@YAXXZ"() comdat {
L0:
  call void @"??$p@UU1@n0@@@n0@@YAXXZ"()
  call void @"??$p@UU2@n0@@@n0@@YAXXZ"()
  call void @"??$p@UU4@n0@@@n0@@YAXXZ"()
  call void @"??$p@UU5@n0@@@n0@@YAXXZ"()
  call void @"??$p@UU6@n0@@@n0@@YAXXZ"()
  call void @"??$p@UU7@n0@@@n0@@YAXXZ"()
  call void @"??$p@UU8@n0@@@n0@@YAXXZ"()
  call void @"??$p@UU9@n0@@@n0@@YAXXZ"()
  ret void
}

$"??$ps@UU1@n0@@UU2@2@UU4@2@UU5@2@UU6@2@UU7@2@UU8@2@UU9@2@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$ps@TV1@n0@@UV2@2@UV3@2@UV4@2@UV5@2@UV6@2@UV8@2@UV9@2@U?$W@UA@n0@@@2@U?$W@H@2@U?$W@PEAUA@n0@@@2@U?$W@UT1@n0@@@2@@n0@@YAXXZ"() comdat {
L0:
  call void @"??$p@TV1@n0@@@n0@@YAXXZ"()
  call void @"??$p@UV2@n0@@@n0@@YAXXZ"()
  call void @"??$p@UV3@n0@@@n0@@YAXXZ"()
  call void @"??$p@UV4@n0@@@n0@@YAXXZ"()
  call void @"??$p@UV5@n0@@@n0@@YAXXZ"()
  call void @"??$p@UV6@n0@@@n0@@YAXXZ"()
  call void @"??$p@UV8@n0@@@n0@@YAXXZ"()
  call void @"??$p@UV9@n0@@@n0@@YAXXZ"()
  call void @"??$p@U?$W@UA@n0@@@n0@@@n0@@YAXXZ"()
  call void @"??$p@U?$W@H@n0@@@n0@@YAXXZ"()
  call void @"??$p@U?$W@PEAUA@n0@@@n0@@@n0@@YAXXZ"()
  call void @"??$p@U?$W@UT1@n0@@@n0@@@n0@@YAXXZ"()
  ret void
}

$"??$ps@TV1@n0@@UV2@2@UV3@2@UV4@2@UV5@2@UV6@2@UV8@2@UV9@2@U?$W@UA@n0@@@2@U?$W@H@2@U?$W@PEAUA@n0@@@2@U?$W@UT1@n0@@@2@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$ps@UA@n1@@UD@2@UE@2@UF@2@UG@2@UH@2@UI@2@TU@2@UJ@2@TK@2@UK2@2@HPEAH@n1@@YAXXZ"() comdat {
L0:
  call void @"??$p@UA@n1@@@n1@@YAXXZ"()
  call void @"??$p@UD@n1@@@n1@@YAXXZ"()
  call void @"??$p@UE@n1@@@n1@@YAXXZ"()
  call void @"??$p@UF@n1@@@n1@@YAXXZ"()
  call void @"??$p@UG@n1@@@n1@@YAXXZ"()
  call void @"??$p@UH@n1@@@n1@@YAXXZ"()
  call void @"??$p@UI@n1@@@n1@@YAXXZ"()
  call void @"??$p@TU@n1@@@n1@@YAXXZ"()
  call void @"??$p@UJ@n1@@@n1@@YAXXZ"()
  call void @"??$p@TK@n1@@@n1@@YAXXZ"()
  call void @"??$p@UK2@n1@@@n1@@YAXXZ"()
  call void @"??$p@H@n1@@YAXXZ"()
  call void @"??$p@PEAH@n1@@YAXXZ"()
  ret void
}

$"??$ps@UA@n1@@UD@2@UE@2@UF@2@UG@2@UH@2@UI@2@TU@2@UJ@2@TK@2@UK2@2@HPEAH@n1@@YAXXZ" = comdat any

define linkonce_odr dso_local i32 @"??$printf@_N_N_N_N@n1@@YAHPEBD_N111@Z"(ptr %a0, i1 zeroext %a1, i1 zeroext %a2, i1 zeroext %a3, i1 zeroext %a4) comdat {
L0:
  %v179 = alloca ptr, align 8
  %v497 = alloca i8, align 1
  %v498 = alloca i8, align 1
  %v499 = alloca i8, align 1
  %v500 = alloca i8, align 1
  store ptr %a0, ptr %v179, align 8
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v497, align 1
  %t1 = zext i1 %a2 to i8
  store i8 %t1, ptr %v498, align 1
  %t2 = zext i1 %a3 to i8
  store i8 %t2, ptr %v499, align 1
  %t3 = zext i1 %a4 to i8
  store i8 %t3, ptr %v500, align 1
  br label %L1
L1:
  %t4 = load ptr, ptr %v179, align 8
  %t5 = load i8, ptr %t4, align 1
  %t6 = sext i8 %t5 to i32
  %t7 = icmp ne i32 %t6, 0
  br i1 %t7, label %L2, label %L3
L2:
  %t8 = load ptr, ptr %v179, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 1
  store ptr %t9, ptr %v179, align 8
  %t10 = load i8, ptr %t8, align 1
  %t11 = sext i8 %t10 to i32
  call void @"?say@n1@@YAXH@Z"(i32 %t11)
  br label %L1
L3:
  %t12 = load i8, ptr %v497, align 1
  %t13 = trunc i8 %t12 to i1
  %t14 = zext i1 %t13 to i32
  call void @"?say@n1@@YAXH@Z"(i32 %t14)
  %t15 = load i8, ptr %v498, align 1
  %t16 = trunc i8 %t15 to i1
  %t17 = zext i1 %t16 to i32
  call void @"?say@n1@@YAXH@Z"(i32 %t17)
  %t18 = load i8, ptr %v499, align 1
  %t19 = trunc i8 %t18 to i1
  %t20 = zext i1 %t19 to i32
  call void @"?say@n1@@YAXH@Z"(i32 %t20)
  %t21 = load i8, ptr %v500, align 1
  %t22 = trunc i8 %t21 to i1
  %t23 = zext i1 %t22 to i32
  call void @"?say@n1@@YAXH@Z"(i32 %t23)
  ret i32 0
}

$"??$printf@_N_N_N_N@n1@@YAHPEBD_N111@Z" = comdat any

define linkonce_odr dso_local void @"??$ps@UA@n2@@UP2@2@UQ@2@UP3@2@UM@2@UP4@2@UP5@2@UP6@2@UP8@2@UA9@2@UP9@2@UN@2@UNN@2@HPEAH$$BY02H$$BY0A@H$$BY01U12@$$BY01U62@@n2@@YAXXZ"() comdat {
L0:
  call void @"??$p@UA@n2@@@n2@@YAXXZ"()
  call void @"??$p@UP2@n2@@@n2@@YAXXZ"()
  call void @"??$p@UQ@n2@@@n2@@YAXXZ"()
  call void @"??$p@UP3@n2@@@n2@@YAXXZ"()
  call void @"??$p@UM@n2@@@n2@@YAXXZ"()
  call void @"??$p@UP4@n2@@@n2@@YAXXZ"()
  call void @"??$p@UP5@n2@@@n2@@YAXXZ"()
  call void @"??$p@UP6@n2@@@n2@@YAXXZ"()
  call void @"??$p@UP8@n2@@@n2@@YAXXZ"()
  call void @"??$p@UA9@n2@@@n2@@YAXXZ"()
  call void @"??$p@UP9@n2@@@n2@@YAXXZ"()
  call void @"??$p@UN@n2@@@n2@@YAXXZ"()
  call void @"??$p@UNN@n2@@@n2@@YAXXZ"()
  call void @"??$p@H@n2@@YAXXZ"()
  call void @"??$p@PEAH@n2@@YAXXZ"()
  call void @"??$p@$$BY02H@n2@@YAXXZ"()
  call void @"??$p@$$BY0A@H@n2@@YAXXZ"()
  call void @"??$p@$$BY01UA@n2@@@n2@@YAXXZ"()
  call void @"??$p@$$BY01UM@n2@@@n2@@YAXXZ"()
  ret void
}

$"??$ps@UA@n2@@UP2@2@UQ@2@UP3@2@UM@2@UP4@2@UP5@2@UP6@2@UP8@2@UA9@2@UP9@2@UN@2@UNN@2@HPEAH$$BY02H$$BY0A@H$$BY01U12@$$BY01U62@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$ps@UA@n3@@UD@2@UB9@2@UB8@2@UB7@2@UB6@2@UB5@2@UB4@2@UB3@2@UB2@2@UC1@2@UC2@2@UC3@2@UC4@2@UC5@2@TC6@2@UC7@2@UC8@2@UC9@2@@n3@@YAXXZ"() comdat {
L0:
  call void @"??$p@UA@n3@@@n3@@YAXXZ"()
  call void @"??$p@UD@n3@@@n3@@YAXXZ"()
  call void @"??$p@UB9@n3@@@n3@@YAXXZ"()
  call void @"??$p@UB8@n3@@@n3@@YAXXZ"()
  call void @"??$p@UB7@n3@@@n3@@YAXXZ"()
  call void @"??$p@UB6@n3@@@n3@@YAXXZ"()
  call void @"??$p@UB5@n3@@@n3@@YAXXZ"()
  call void @"??$p@UB4@n3@@@n3@@YAXXZ"()
  call void @"??$p@UB3@n3@@@n3@@YAXXZ"()
  call void @"??$p@UB2@n3@@@n3@@YAXXZ"()
  call void @"??$p@UC1@n3@@@n3@@YAXXZ"()
  call void @"??$p@UC2@n3@@@n3@@YAXXZ"()
  call void @"??$p@UC3@n3@@@n3@@YAXXZ"()
  call void @"??$p@UC4@n3@@@n3@@YAXXZ"()
  call void @"??$p@UC5@n3@@@n3@@YAXXZ"()
  call void @"??$p@TC6@n3@@@n3@@YAXXZ"()
  call void @"??$p@UC7@n3@@@n3@@YAXXZ"()
  call void @"??$p@UC8@n3@@@n3@@YAXXZ"()
  call void @"??$p@UC9@n3@@@n3@@YAXXZ"()
  ret void
}

$"??$ps@UA@n3@@UD@2@UB9@2@UB8@2@UB7@2@UB6@2@UB5@2@UB4@2@UB3@2@UB2@2@UC1@2@UC2@2@UC3@2@UC4@2@UC5@2@TC6@2@UC7@2@UC8@2@UC9@2@@n3@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$ps@V<lambda_1>@l@?A0x74C3D617@n3@@V1l2@?A0x74C3D617@3@HPEAH$$TUD1@3@UD2@3@UD3@3@UD4@3@UD5@3@@n3@@YAXXZ"() comdat {
L0:
  call void @"??$p@V<lambda_1>@l@?A0x74C3D617@n3@@@n3@@YAXXZ"()
  call void @"??$p@V<lambda_1>@l2@?A0x74C3D617@n3@@@n3@@YAXXZ"()
  call void @"??$p@H@n3@@YAXXZ"()
  call void @"??$p@PEAH@n3@@YAXXZ"()
  call void @"??$p@$$T@n3@@YAXXZ"()
  call void @"??$p@UD1@n3@@@n3@@YAXXZ"()
  call void @"??$p@UD2@n3@@@n3@@YAXXZ"()
  call void @"??$p@UD3@n3@@@n3@@YAXXZ"()
  call void @"??$p@UD4@n3@@@n3@@YAXXZ"()
  call void @"??$p@UD5@n3@@@n3@@YAXXZ"()
  ret void
}

$"??$ps@V<lambda_1>@l@?A0x74C3D617@n3@@V1l2@?A0x74C3D617@3@HPEAH$$TUD1@3@UD2@3@UD3@3@UD4@3@UD5@3@@n3@@YAXXZ" = comdat any

define linkonce_odr dso_local i32 @"??$printf@_N_N_N_N_N@n3@@YAHPEBD_N1111@Z"(ptr %a0, i1 zeroext %a1, i1 zeroext %a2, i1 zeroext %a3, i1 zeroext %a4, i1 zeroext %a5) comdat {
L0:
  %v315 = alloca ptr, align 8
  %v497 = alloca i8, align 1
  %v498 = alloca i8, align 1
  %v499 = alloca i8, align 1
  %v500 = alloca i8, align 1
  %v501 = alloca i8, align 1
  store ptr %a0, ptr %v315, align 8
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v497, align 1
  %t1 = zext i1 %a2 to i8
  store i8 %t1, ptr %v498, align 1
  %t2 = zext i1 %a3 to i8
  store i8 %t2, ptr %v499, align 1
  %t3 = zext i1 %a4 to i8
  store i8 %t3, ptr %v500, align 1
  %t4 = zext i1 %a5 to i8
  store i8 %t4, ptr %v501, align 1
  br label %L1
L1:
  %t5 = load ptr, ptr %v315, align 8
  %t6 = load i8, ptr %t5, align 1
  %t7 = sext i8 %t6 to i32
  %t8 = icmp ne i32 %t7, 0
  br i1 %t8, label %L2, label %L3
L2:
  %t9 = load ptr, ptr %v315, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 1
  store ptr %t10, ptr %v315, align 8
  %t11 = load i8, ptr %t9, align 1
  %t12 = sext i8 %t11 to i32
  call void @"?say@n3@@YAXH@Z"(i32 %t12)
  br label %L1
L3:
  %t13 = load i8, ptr %v497, align 1
  %t14 = trunc i8 %t13 to i1
  %t15 = zext i1 %t14 to i32
  call void @"?say@n3@@YAXH@Z"(i32 %t15)
  %t16 = load i8, ptr %v498, align 1
  %t17 = trunc i8 %t16 to i1
  %t18 = zext i1 %t17 to i32
  call void @"?say@n3@@YAXH@Z"(i32 %t18)
  %t19 = load i8, ptr %v499, align 1
  %t20 = trunc i8 %t19 to i1
  %t21 = zext i1 %t20 to i32
  call void @"?say@n3@@YAXH@Z"(i32 %t21)
  %t22 = load i8, ptr %v500, align 1
  %t23 = trunc i8 %t22 to i1
  %t24 = zext i1 %t23 to i32
  call void @"?say@n3@@YAXH@Z"(i32 %t24)
  %t25 = load i8, ptr %v501, align 1
  %t26 = trunc i8 %t25 to i1
  %t27 = zext i1 %t26 to i32
  call void @"?say@n3@@YAXH@Z"(i32 %t27)
  ret i32 0
}

$"??$printf@_N_N_N_N_N@n3@@YAHPEBD_N1111@Z" = comdat any

define linkonce_odr dso_local void @"??$ps@VA@n4@@VB@2@VC@2@VD@2@UE@2@UF@2@UG@2@UH@2@@n4@@YAXXZ"() comdat {
L0:
  call void @"??$p@VA@n4@@@n4@@YAXXZ"()
  call void @"??$p@VB@n4@@@n4@@YAXXZ"()
  call void @"??$p@VC@n4@@@n4@@YAXXZ"()
  call void @"??$p@VD@n4@@@n4@@YAXXZ"()
  call void @"??$p@UE@n4@@@n4@@YAXXZ"()
  call void @"??$p@UF@n4@@@n4@@YAXXZ"()
  call void @"??$p@UG@n4@@@n4@@YAXXZ"()
  call void @"??$p@UH@n4@@@n4@@YAXXZ"()
  ret void
}

$"??$ps@VA@n4@@VB@2@VC@2@VD@2@UE@2@UF@2@UG@2@UH@2@@n4@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UA@n0@@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N@n0@@YAHPEBD_N11111@Z"(ptr @.str.3, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UA@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UA2@n0@@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N@n0@@YAHPEBD_N11111@Z"(ptr @.str.3, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext false, i1 zeroext false, i1 zeroext true)
  ret void
}

$"??$p@UA2@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UA3@n0@@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N@n0@@YAHPEBD_N11111@Z"(ptr @.str.3, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UA3@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UA4@n0@@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N@n0@@YAHPEBD_N11111@Z"(ptr @.str.3, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UA4@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UA5@n0@@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N@n0@@YAHPEBD_N11111@Z"(ptr @.str.3, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UA5@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UA6@n0@@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N@n0@@YAHPEBD_N11111@Z"(ptr @.str.3, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UA6@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UT1@n0@@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N@n0@@YAHPEBD_N11111@Z"(ptr @.str.3, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UT1@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UT2@n0@@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N@n0@@YAHPEBD_N11111@Z"(ptr @.str.3, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UT2@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UT3@n0@@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N@n0@@YAHPEBD_N11111@Z"(ptr @.str.3, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UT3@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UT4@n0@@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N@n0@@YAHPEBD_N11111@Z"(ptr @.str.3, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UT4@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UT5@n0@@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N@n0@@YAHPEBD_N11111@Z"(ptr @.str.3, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UT5@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UT6@n0@@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N@n0@@YAHPEBD_N11111@Z"(ptr @.str.3, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UT6@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UT7@n0@@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N@n0@@YAHPEBD_N11111@Z"(ptr @.str.3, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UT7@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UT8@n0@@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N@n0@@YAHPEBD_N11111@Z"(ptr @.str.3, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UT8@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UT9@n0@@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N@n0@@YAHPEBD_N11111@Z"(ptr @.str.3, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UT9@n0@@@n0@@YAXXZ" = comdat any

define internal void @"?say@n0@@YAXH@Z"(i32 %a0) {
L0:
  %v15 = alloca i32, align 4
  store i32 %a0, ptr %v15, align 4
  %t0 = load i32, ptr @"?said@n0@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v15, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n0@@3IA", align 4
  ret void
}

define linkonce_odr dso_local void @"??$p@UU1@n0@@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N@n0@@YAHPEBD_N11111@Z"(ptr @.str.3, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext false, i1 zeroext false, i1 zeroext true)
  ret void
}

$"??$p@UU1@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UU2@n0@@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N@n0@@YAHPEBD_N11111@Z"(ptr @.str.3, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UU2@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UU4@n0@@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N@n0@@YAHPEBD_N11111@Z"(ptr @.str.3, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UU4@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UU5@n0@@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N@n0@@YAHPEBD_N11111@Z"(ptr @.str.3, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UU5@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UU6@n0@@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N@n0@@YAHPEBD_N11111@Z"(ptr @.str.3, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UU6@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UU7@n0@@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N@n0@@YAHPEBD_N11111@Z"(ptr @.str.3, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UU7@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UU8@n0@@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N@n0@@YAHPEBD_N11111@Z"(ptr @.str.3, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UU8@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UU9@n0@@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N@n0@@YAHPEBD_N11111@Z"(ptr @.str.3, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UU9@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@TV1@n0@@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N@n0@@YAHPEBD_N11111@Z"(ptr @.str.3, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@TV1@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UV2@n0@@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N@n0@@YAHPEBD_N11111@Z"(ptr @.str.3, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UV2@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UV3@n0@@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N@n0@@YAHPEBD_N11111@Z"(ptr @.str.3, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UV3@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UV4@n0@@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N@n0@@YAHPEBD_N11111@Z"(ptr @.str.3, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UV4@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UV5@n0@@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N@n0@@YAHPEBD_N11111@Z"(ptr @.str.3, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UV5@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UV6@n0@@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N@n0@@YAHPEBD_N11111@Z"(ptr @.str.3, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UV6@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UV8@n0@@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N@n0@@YAHPEBD_N11111@Z"(ptr @.str.3, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UV8@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UV9@n0@@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N@n0@@YAHPEBD_N11111@Z"(ptr @.str.3, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UV9@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@U?$W@UA@n0@@@n0@@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N@n0@@YAHPEBD_N11111@Z"(ptr @.str.3, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@U?$W@UA@n0@@@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@U?$W@H@n0@@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N@n0@@YAHPEBD_N11111@Z"(ptr @.str.3, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@U?$W@H@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@U?$W@PEAUA@n0@@@n0@@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N@n0@@YAHPEBD_N11111@Z"(ptr @.str.3, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@U?$W@PEAUA@n0@@@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@U?$W@UT1@n0@@@n0@@@n0@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N@n0@@YAHPEBD_N11111@Z"(ptr @.str.3, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@U?$W@UT1@n0@@@n0@@@n0@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UA@n1@@@n1@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N@n1@@YAHPEBD_N11111111@Z"(ptr @.str.4, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UA@n1@@@n1@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UD@n1@@@n1@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N@n1@@YAHPEBD_N11111111@Z"(ptr @.str.4, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UD@n1@@@n1@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UE@n1@@@n1@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N@n1@@YAHPEBD_N11111111@Z"(ptr @.str.4, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext true, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UE@n1@@@n1@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UF@n1@@@n1@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N@n1@@YAHPEBD_N11111111@Z"(ptr @.str.4, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UF@n1@@@n1@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UG@n1@@@n1@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N@n1@@YAHPEBD_N11111111@Z"(ptr @.str.4, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UG@n1@@@n1@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UH@n1@@@n1@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N@n1@@YAHPEBD_N11111111@Z"(ptr @.str.4, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UH@n1@@@n1@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UI@n1@@@n1@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N@n1@@YAHPEBD_N11111111@Z"(ptr @.str.4, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UI@n1@@@n1@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@TU@n1@@@n1@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N@n1@@YAHPEBD_N11111111@Z"(ptr @.str.4, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@TU@n1@@@n1@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UJ@n1@@@n1@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N@n1@@YAHPEBD_N11111111@Z"(ptr @.str.4, i1 zeroext false, i1 zeroext true, i1 zeroext true, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UJ@n1@@@n1@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@TK@n1@@@n1@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N@n1@@YAHPEBD_N11111111@Z"(ptr @.str.4, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@TK@n1@@@n1@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UK2@n1@@@n1@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N@n1@@YAHPEBD_N11111111@Z"(ptr @.str.4, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UK2@n1@@@n1@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@H@n1@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N@n1@@YAHPEBD_N11111111@Z"(ptr @.str.4, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@H@n1@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@PEAH@n1@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N@n1@@YAHPEBD_N11111111@Z"(ptr @.str.4, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@PEAH@n1@@YAXXZ" = comdat any

define internal void @"?say@n1@@YAXH@Z"(i32 %a0) {
L0:
  %v176 = alloca i32, align 4
  store i32 %a0, ptr %v176, align 4
  %t0 = load i32, ptr @"?said@n1@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v176, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n1@@3IA", align 4
  ret void
}

define linkonce_odr dso_local void @"??$p@UA@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N@n2@@YAHPEBD_N11111111@Z"(ptr @.str.4, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext true)
  ret void
}

$"??$p@UA@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UP2@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N@n2@@YAHPEBD_N11111111@Z"(ptr @.str.4, i1 zeroext true, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext true)
  ret void
}

$"??$p@UP2@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UQ@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N@n2@@YAHPEBD_N11111111@Z"(ptr @.str.4, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UQ@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UP3@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N@n2@@YAHPEBD_N11111111@Z"(ptr @.str.4, i1 zeroext false, i1 zeroext true, i1 zeroext true, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UP3@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UM@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N@n2@@YAHPEBD_N11111111@Z"(ptr @.str.4, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UM@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UP4@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N@n2@@YAHPEBD_N11111111@Z"(ptr @.str.4, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UP4@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UP5@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N@n2@@YAHPEBD_N11111111@Z"(ptr @.str.4, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UP5@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UP6@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N@n2@@YAHPEBD_N11111111@Z"(ptr @.str.4, i1 zeroext true, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext true)
  ret void
}

$"??$p@UP6@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UP8@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N@n2@@YAHPEBD_N11111111@Z"(ptr @.str.4, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext false, i1 zeroext true)
  ret void
}

$"??$p@UP8@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UA9@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N@n2@@YAHPEBD_N11111111@Z"(ptr @.str.4, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UA9@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UP9@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N@n2@@YAHPEBD_N11111111@Z"(ptr @.str.4, i1 zeroext false, i1 zeroext true, i1 zeroext true, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UP9@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UN@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N@n2@@YAHPEBD_N11111111@Z"(ptr @.str.4, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UN@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UNN@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N@n2@@YAHPEBD_N11111111@Z"(ptr @.str.4, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UNN@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@H@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N@n2@@YAHPEBD_N11111111@Z"(ptr @.str.4, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext true)
  ret void
}

$"??$p@H@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@PEAH@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N@n2@@YAHPEBD_N11111111@Z"(ptr @.str.4, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@PEAH@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@$$BY02H@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N@n2@@YAHPEBD_N11111111@Z"(ptr @.str.4, i1 zeroext true, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext false, i1 zeroext false, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@$$BY02H@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@$$BY0A@H@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N@n2@@YAHPEBD_N11111111@Z"(ptr @.str.4, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@$$BY0A@H@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@$$BY01UA@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N@n2@@YAHPEBD_N11111111@Z"(ptr @.str.4, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@$$BY01UA@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@$$BY01UM@n2@@@n2@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N_N_N_N_N_N@n2@@YAHPEBD_N11111111@Z"(ptr @.str.4, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@$$BY01UM@n2@@@n2@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UA@n3@@@n3@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N@n3@@YAHPEBD_N1@Z"(ptr @.str.5, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UA@n3@@@n3@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UD@n3@@@n3@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N@n3@@YAHPEBD_N1@Z"(ptr @.str.5, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UD@n3@@@n3@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UB9@n3@@@n3@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N@n3@@YAHPEBD_N1@Z"(ptr @.str.5, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UB9@n3@@@n3@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UB8@n3@@@n3@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N@n3@@YAHPEBD_N1@Z"(ptr @.str.5, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UB8@n3@@@n3@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UB7@n3@@@n3@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N@n3@@YAHPEBD_N1@Z"(ptr @.str.5, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UB7@n3@@@n3@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UB6@n3@@@n3@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N@n3@@YAHPEBD_N1@Z"(ptr @.str.5, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UB6@n3@@@n3@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UB5@n3@@@n3@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N@n3@@YAHPEBD_N1@Z"(ptr @.str.5, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UB5@n3@@@n3@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UB4@n3@@@n3@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N@n3@@YAHPEBD_N1@Z"(ptr @.str.5, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UB4@n3@@@n3@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UB3@n3@@@n3@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N@n3@@YAHPEBD_N1@Z"(ptr @.str.5, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UB3@n3@@@n3@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UB2@n3@@@n3@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N@n3@@YAHPEBD_N1@Z"(ptr @.str.5, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UB2@n3@@@n3@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UC1@n3@@@n3@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N@n3@@YAHPEBD_N1@Z"(ptr @.str.5, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UC1@n3@@@n3@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UC2@n3@@@n3@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N@n3@@YAHPEBD_N1@Z"(ptr @.str.5, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UC2@n3@@@n3@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UC3@n3@@@n3@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N@n3@@YAHPEBD_N1@Z"(ptr @.str.5, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UC3@n3@@@n3@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UC4@n3@@@n3@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N@n3@@YAHPEBD_N1@Z"(ptr @.str.5, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UC4@n3@@@n3@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UC5@n3@@@n3@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N@n3@@YAHPEBD_N1@Z"(ptr @.str.5, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UC5@n3@@@n3@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@TC6@n3@@@n3@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N@n3@@YAHPEBD_N1@Z"(ptr @.str.5, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@TC6@n3@@@n3@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UC7@n3@@@n3@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N@n3@@YAHPEBD_N1@Z"(ptr @.str.5, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UC7@n3@@@n3@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UC8@n3@@@n3@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N@n3@@YAHPEBD_N1@Z"(ptr @.str.5, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UC8@n3@@@n3@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UC9@n3@@@n3@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N@n3@@YAHPEBD_N1@Z"(ptr @.str.5, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UC9@n3@@@n3@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@V<lambda_1>@l@?A0x74C3D617@n3@@@n3@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N@n3@@YAHPEBD_N1@Z"(ptr @.str.5, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@V<lambda_1>@l@?A0x74C3D617@n3@@@n3@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@V<lambda_1>@l2@?A0x74C3D617@n3@@@n3@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N@n3@@YAHPEBD_N1@Z"(ptr @.str.5, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@V<lambda_1>@l2@?A0x74C3D617@n3@@@n3@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@H@n3@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N@n3@@YAHPEBD_N1@Z"(ptr @.str.5, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@H@n3@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@PEAH@n3@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N@n3@@YAHPEBD_N1@Z"(ptr @.str.5, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@PEAH@n3@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@$$T@n3@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N@n3@@YAHPEBD_N1@Z"(ptr @.str.5, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@$$T@n3@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UD1@n3@@@n3@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N@n3@@YAHPEBD_N1@Z"(ptr @.str.5, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UD1@n3@@@n3@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UD2@n3@@@n3@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N@n3@@YAHPEBD_N1@Z"(ptr @.str.5, i1 zeroext false, i1 zeroext false)
  ret void
}

$"??$p@UD2@n3@@@n3@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UD3@n3@@@n3@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N@n3@@YAHPEBD_N1@Z"(ptr @.str.5, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UD3@n3@@@n3@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UD4@n3@@@n3@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N@n3@@YAHPEBD_N1@Z"(ptr @.str.5, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UD4@n3@@@n3@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UD5@n3@@@n3@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N@n3@@YAHPEBD_N1@Z"(ptr @.str.5, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UD5@n3@@@n3@@YAXXZ" = comdat any

define internal void @"?say@n3@@YAXH@Z"(i32 %a0) {
L0:
  %v312 = alloca i32, align 4
  store i32 %a0, ptr %v312, align 4
  %t0 = load i32, ptr @"?said@n3@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v312, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n3@@3IA", align 4
  ret void
}

define linkonce_odr dso_local void @"??$p@VA@n4@@@n4@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n4@@YAHPEBD_N111@Z"(ptr @.str.6, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext true)
  ret void
}

$"??$p@VA@n4@@@n4@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@VB@n4@@@n4@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n4@@YAHPEBD_N111@Z"(ptr @.str.6, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@VB@n4@@@n4@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@VC@n4@@@n4@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n4@@YAHPEBD_N111@Z"(ptr @.str.6, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext true)
  ret void
}

$"??$p@VC@n4@@@n4@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@VD@n4@@@n4@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n4@@YAHPEBD_N111@Z"(ptr @.str.6, i1 zeroext true, i1 zeroext false, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@VD@n4@@@n4@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UE@n4@@@n4@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n4@@YAHPEBD_N111@Z"(ptr @.str.6, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UE@n4@@@n4@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UF@n4@@@n4@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n4@@YAHPEBD_N111@Z"(ptr @.str.6, i1 zeroext false, i1 zeroext false, i1 zeroext false, i1 zeroext true)
  ret void
}

$"??$p@UF@n4@@@n4@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UG@n4@@@n4@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n4@@YAHPEBD_N111@Z"(ptr @.str.6, i1 zeroext true, i1 zeroext true, i1 zeroext false, i1 zeroext true)
  ret void
}

$"??$p@UG@n4@@@n4@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$p@UH@n4@@@n4@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"??$printf@_N_N_N_N@n4@@YAHPEBD_N111@Z"(ptr @.str.6, i1 zeroext true, i1 zeroext true, i1 zeroext true, i1 zeroext true)
  ret void
}

$"??$p@UH@n4@@@n4@@YAXXZ" = comdat any

define linkonce_odr dso_local i32 @"??$printf@_N_N_N_N_N_N@n0@@YAHPEBD_N11111@Z"(ptr %a0, i1 zeroext %a1, i1 zeroext %a2, i1 zeroext %a3, i1 zeroext %a4, i1 zeroext %a5, i1 zeroext %a6) comdat {
L0:
  %v18 = alloca ptr, align 8
  %v497 = alloca i8, align 1
  %v498 = alloca i8, align 1
  %v499 = alloca i8, align 1
  %v500 = alloca i8, align 1
  %v501 = alloca i8, align 1
  %v502 = alloca i8, align 1
  store ptr %a0, ptr %v18, align 8
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v497, align 1
  %t1 = zext i1 %a2 to i8
  store i8 %t1, ptr %v498, align 1
  %t2 = zext i1 %a3 to i8
  store i8 %t2, ptr %v499, align 1
  %t3 = zext i1 %a4 to i8
  store i8 %t3, ptr %v500, align 1
  %t4 = zext i1 %a5 to i8
  store i8 %t4, ptr %v501, align 1
  %t5 = zext i1 %a6 to i8
  store i8 %t5, ptr %v502, align 1
  br label %L1
L1:
  %t6 = load ptr, ptr %v18, align 8
  %t7 = load i8, ptr %t6, align 1
  %t8 = sext i8 %t7 to i32
  %t9 = icmp ne i32 %t8, 0
  br i1 %t9, label %L2, label %L3
L2:
  %t10 = load ptr, ptr %v18, align 8
  %t11 = getelementptr inbounds i8, ptr %t10, i64 1
  store ptr %t11, ptr %v18, align 8
  %t12 = load i8, ptr %t10, align 1
  %t13 = sext i8 %t12 to i32
  call void @"?say@n0@@YAXH@Z"(i32 %t13)
  br label %L1
L3:
  %t14 = load i8, ptr %v497, align 1
  %t15 = trunc i8 %t14 to i1
  %t16 = zext i1 %t15 to i32
  call void @"?say@n0@@YAXH@Z"(i32 %t16)
  %t17 = load i8, ptr %v498, align 1
  %t18 = trunc i8 %t17 to i1
  %t19 = zext i1 %t18 to i32
  call void @"?say@n0@@YAXH@Z"(i32 %t19)
  %t20 = load i8, ptr %v499, align 1
  %t21 = trunc i8 %t20 to i1
  %t22 = zext i1 %t21 to i32
  call void @"?say@n0@@YAXH@Z"(i32 %t22)
  %t23 = load i8, ptr %v500, align 1
  %t24 = trunc i8 %t23 to i1
  %t25 = zext i1 %t24 to i32
  call void @"?say@n0@@YAXH@Z"(i32 %t25)
  %t26 = load i8, ptr %v501, align 1
  %t27 = trunc i8 %t26 to i1
  %t28 = zext i1 %t27 to i32
  call void @"?say@n0@@YAXH@Z"(i32 %t28)
  %t29 = load i8, ptr %v502, align 1
  %t30 = trunc i8 %t29 to i1
  %t31 = zext i1 %t30 to i32
  call void @"?say@n0@@YAXH@Z"(i32 %t31)
  ret i32 0
}

$"??$printf@_N_N_N_N_N_N@n0@@YAHPEBD_N11111@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@_N_N_N_N_N_N_N_N_N@n1@@YAHPEBD_N11111111@Z"(ptr %a0, i1 zeroext %a1, i1 zeroext %a2, i1 zeroext %a3, i1 zeroext %a4, i1 zeroext %a5, i1 zeroext %a6, i1 zeroext %a7, i1 zeroext %a8, i1 zeroext %a9) comdat {
L0:
  %v179 = alloca ptr, align 8
  %v497 = alloca i8, align 1
  %v498 = alloca i8, align 1
  %v499 = alloca i8, align 1
  %v500 = alloca i8, align 1
  %v501 = alloca i8, align 1
  %v502 = alloca i8, align 1
  %v503 = alloca i8, align 1
  %v504 = alloca i8, align 1
  %v505 = alloca i8, align 1
  store ptr %a0, ptr %v179, align 8
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v497, align 1
  %t1 = zext i1 %a2 to i8
  store i8 %t1, ptr %v498, align 1
  %t2 = zext i1 %a3 to i8
  store i8 %t2, ptr %v499, align 1
  %t3 = zext i1 %a4 to i8
  store i8 %t3, ptr %v500, align 1
  %t4 = zext i1 %a5 to i8
  store i8 %t4, ptr %v501, align 1
  %t5 = zext i1 %a6 to i8
  store i8 %t5, ptr %v502, align 1
  %t6 = zext i1 %a7 to i8
  store i8 %t6, ptr %v503, align 1
  %t7 = zext i1 %a8 to i8
  store i8 %t7, ptr %v504, align 1
  %t8 = zext i1 %a9 to i8
  store i8 %t8, ptr %v505, align 1
  br label %L1
L1:
  %t9 = load ptr, ptr %v179, align 8
  %t10 = load i8, ptr %t9, align 1
  %t11 = sext i8 %t10 to i32
  %t12 = icmp ne i32 %t11, 0
  br i1 %t12, label %L2, label %L3
L2:
  %t13 = load ptr, ptr %v179, align 8
  %t14 = getelementptr inbounds i8, ptr %t13, i64 1
  store ptr %t14, ptr %v179, align 8
  %t15 = load i8, ptr %t13, align 1
  %t16 = sext i8 %t15 to i32
  call void @"?say@n1@@YAXH@Z"(i32 %t16)
  br label %L1
L3:
  %t17 = load i8, ptr %v497, align 1
  %t18 = trunc i8 %t17 to i1
  %t19 = zext i1 %t18 to i32
  call void @"?say@n1@@YAXH@Z"(i32 %t19)
  %t20 = load i8, ptr %v498, align 1
  %t21 = trunc i8 %t20 to i1
  %t22 = zext i1 %t21 to i32
  call void @"?say@n1@@YAXH@Z"(i32 %t22)
  %t23 = load i8, ptr %v499, align 1
  %t24 = trunc i8 %t23 to i1
  %t25 = zext i1 %t24 to i32
  call void @"?say@n1@@YAXH@Z"(i32 %t25)
  %t26 = load i8, ptr %v500, align 1
  %t27 = trunc i8 %t26 to i1
  %t28 = zext i1 %t27 to i32
  call void @"?say@n1@@YAXH@Z"(i32 %t28)
  %t29 = load i8, ptr %v501, align 1
  %t30 = trunc i8 %t29 to i1
  %t31 = zext i1 %t30 to i32
  call void @"?say@n1@@YAXH@Z"(i32 %t31)
  %t32 = load i8, ptr %v502, align 1
  %t33 = trunc i8 %t32 to i1
  %t34 = zext i1 %t33 to i32
  call void @"?say@n1@@YAXH@Z"(i32 %t34)
  %t35 = load i8, ptr %v503, align 1
  %t36 = trunc i8 %t35 to i1
  %t37 = zext i1 %t36 to i32
  call void @"?say@n1@@YAXH@Z"(i32 %t37)
  %t38 = load i8, ptr %v504, align 1
  %t39 = trunc i8 %t38 to i1
  %t40 = zext i1 %t39 to i32
  call void @"?say@n1@@YAXH@Z"(i32 %t40)
  %t41 = load i8, ptr %v505, align 1
  %t42 = trunc i8 %t41 to i1
  %t43 = zext i1 %t42 to i32
  call void @"?say@n1@@YAXH@Z"(i32 %t43)
  ret i32 0
}

$"??$printf@_N_N_N_N_N_N_N_N_N@n1@@YAHPEBD_N11111111@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@_N_N_N_N_N_N_N_N_N@n2@@YAHPEBD_N11111111@Z"(ptr %a0, i1 zeroext %a1, i1 zeroext %a2, i1 zeroext %a3, i1 zeroext %a4, i1 zeroext %a5, i1 zeroext %a6, i1 zeroext %a7, i1 zeroext %a8, i1 zeroext %a9) comdat {
L0:
  %v232 = alloca ptr, align 8
  %v497 = alloca i8, align 1
  %v498 = alloca i8, align 1
  %v499 = alloca i8, align 1
  %v500 = alloca i8, align 1
  %v501 = alloca i8, align 1
  %v502 = alloca i8, align 1
  %v503 = alloca i8, align 1
  %v504 = alloca i8, align 1
  %v505 = alloca i8, align 1
  store ptr %a0, ptr %v232, align 8
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v497, align 1
  %t1 = zext i1 %a2 to i8
  store i8 %t1, ptr %v498, align 1
  %t2 = zext i1 %a3 to i8
  store i8 %t2, ptr %v499, align 1
  %t3 = zext i1 %a4 to i8
  store i8 %t3, ptr %v500, align 1
  %t4 = zext i1 %a5 to i8
  store i8 %t4, ptr %v501, align 1
  %t5 = zext i1 %a6 to i8
  store i8 %t5, ptr %v502, align 1
  %t6 = zext i1 %a7 to i8
  store i8 %t6, ptr %v503, align 1
  %t7 = zext i1 %a8 to i8
  store i8 %t7, ptr %v504, align 1
  %t8 = zext i1 %a9 to i8
  store i8 %t8, ptr %v505, align 1
  br label %L1
L1:
  %t9 = load ptr, ptr %v232, align 8
  %t10 = load i8, ptr %t9, align 1
  %t11 = sext i8 %t10 to i32
  %t12 = icmp ne i32 %t11, 0
  br i1 %t12, label %L2, label %L3
L2:
  %t13 = load ptr, ptr %v232, align 8
  %t14 = getelementptr inbounds i8, ptr %t13, i64 1
  store ptr %t14, ptr %v232, align 8
  %t15 = load i8, ptr %t13, align 1
  %t16 = sext i8 %t15 to i32
  call void @"?say@n2@@YAXH@Z"(i32 %t16)
  br label %L1
L3:
  %t17 = load i8, ptr %v497, align 1
  %t18 = trunc i8 %t17 to i1
  %t19 = zext i1 %t18 to i32
  call void @"?say@n2@@YAXH@Z"(i32 %t19)
  %t20 = load i8, ptr %v498, align 1
  %t21 = trunc i8 %t20 to i1
  %t22 = zext i1 %t21 to i32
  call void @"?say@n2@@YAXH@Z"(i32 %t22)
  %t23 = load i8, ptr %v499, align 1
  %t24 = trunc i8 %t23 to i1
  %t25 = zext i1 %t24 to i32
  call void @"?say@n2@@YAXH@Z"(i32 %t25)
  %t26 = load i8, ptr %v500, align 1
  %t27 = trunc i8 %t26 to i1
  %t28 = zext i1 %t27 to i32
  call void @"?say@n2@@YAXH@Z"(i32 %t28)
  %t29 = load i8, ptr %v501, align 1
  %t30 = trunc i8 %t29 to i1
  %t31 = zext i1 %t30 to i32
  call void @"?say@n2@@YAXH@Z"(i32 %t31)
  %t32 = load i8, ptr %v502, align 1
  %t33 = trunc i8 %t32 to i1
  %t34 = zext i1 %t33 to i32
  call void @"?say@n2@@YAXH@Z"(i32 %t34)
  %t35 = load i8, ptr %v503, align 1
  %t36 = trunc i8 %t35 to i1
  %t37 = zext i1 %t36 to i32
  call void @"?say@n2@@YAXH@Z"(i32 %t37)
  %t38 = load i8, ptr %v504, align 1
  %t39 = trunc i8 %t38 to i1
  %t40 = zext i1 %t39 to i32
  call void @"?say@n2@@YAXH@Z"(i32 %t40)
  %t41 = load i8, ptr %v505, align 1
  %t42 = trunc i8 %t41 to i1
  %t43 = zext i1 %t42 to i32
  call void @"?say@n2@@YAXH@Z"(i32 %t43)
  ret i32 0
}

$"??$printf@_N_N_N_N_N_N_N_N_N@n2@@YAHPEBD_N11111111@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@_N_N@n3@@YAHPEBD_N1@Z"(ptr %a0, i1 zeroext %a1, i1 zeroext %a2) comdat {
L0:
  %v315 = alloca ptr, align 8
  %v497 = alloca i8, align 1
  %v498 = alloca i8, align 1
  store ptr %a0, ptr %v315, align 8
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v497, align 1
  %t1 = zext i1 %a2 to i8
  store i8 %t1, ptr %v498, align 1
  br label %L1
L1:
  %t2 = load ptr, ptr %v315, align 8
  %t3 = load i8, ptr %t2, align 1
  %t4 = sext i8 %t3 to i32
  %t5 = icmp ne i32 %t4, 0
  br i1 %t5, label %L2, label %L3
L2:
  %t6 = load ptr, ptr %v315, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 1
  store ptr %t7, ptr %v315, align 8
  %t8 = load i8, ptr %t6, align 1
  %t9 = sext i8 %t8 to i32
  call void @"?say@n3@@YAXH@Z"(i32 %t9)
  br label %L1
L3:
  %t10 = load i8, ptr %v497, align 1
  %t11 = trunc i8 %t10 to i1
  %t12 = zext i1 %t11 to i32
  call void @"?say@n3@@YAXH@Z"(i32 %t12)
  %t13 = load i8, ptr %v498, align 1
  %t14 = trunc i8 %t13 to i1
  %t15 = zext i1 %t14 to i32
  call void @"?say@n3@@YAXH@Z"(i32 %t15)
  ret i32 0
}

$"??$printf@_N_N@n3@@YAHPEBD_N1@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@_N_N_N_N@n4@@YAHPEBD_N111@Z"(ptr %a0, i1 zeroext %a1, i1 zeroext %a2, i1 zeroext %a3, i1 zeroext %a4) comdat {
L0:
  %v438 = alloca ptr, align 8
  %v497 = alloca i8, align 1
  %v498 = alloca i8, align 1
  %v499 = alloca i8, align 1
  %v500 = alloca i8, align 1
  store ptr %a0, ptr %v438, align 8
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v497, align 1
  %t1 = zext i1 %a2 to i8
  store i8 %t1, ptr %v498, align 1
  %t2 = zext i1 %a3 to i8
  store i8 %t2, ptr %v499, align 1
  %t3 = zext i1 %a4 to i8
  store i8 %t3, ptr %v500, align 1
  br label %L1
L1:
  %t4 = load ptr, ptr %v438, align 8
  %t5 = load i8, ptr %t4, align 1
  %t6 = sext i8 %t5 to i32
  %t7 = icmp ne i32 %t6, 0
  br i1 %t7, label %L2, label %L3
L2:
  %t8 = load ptr, ptr %v438, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 1
  store ptr %t9, ptr %v438, align 8
  %t10 = load i8, ptr %t8, align 1
  %t11 = sext i8 %t10 to i32
  call void @"?say@n4@@YAXH@Z"(i32 %t11)
  br label %L1
L3:
  %t12 = load i8, ptr %v497, align 1
  %t13 = trunc i8 %t12 to i1
  %t14 = zext i1 %t13 to i32
  call void @"?say@n4@@YAXH@Z"(i32 %t14)
  %t15 = load i8, ptr %v498, align 1
  %t16 = trunc i8 %t15 to i1
  %t17 = zext i1 %t16 to i32
  call void @"?say@n4@@YAXH@Z"(i32 %t17)
  %t18 = load i8, ptr %v499, align 1
  %t19 = trunc i8 %t18 to i1
  %t20 = zext i1 %t19 to i32
  call void @"?say@n4@@YAXH@Z"(i32 %t20)
  %t21 = load i8, ptr %v500, align 1
  %t22 = trunc i8 %t21 to i1
  %t23 = zext i1 %t22 to i32
  call void @"?say@n4@@YAXH@Z"(i32 %t23)
  ret i32 0
}

$"??$printf@_N_N_N_N@n4@@YAHPEBD_N111@Z" = comdat any

define internal void @"?say@n2@@YAXH@Z"(i32 %a0) {
L0:
  %v229 = alloca i32, align 4
  store i32 %a0, ptr %v229, align 4
  %t0 = load i32, ptr @"?said@n2@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v229, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n2@@3IA", align 4
  ret void
}

define internal void @"?say@n4@@YAXH@Z"(i32 %a0) {
L0:
  %v435 = alloca i32, align 4
  store i32 %a0, ptr %v435, align 4
  %t0 = load i32, ptr @"?said@n4@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v435, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n4@@3IA", align 4
  ret void
}

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@.str.0 = private unnamed_addr constant [2 x i8] c"\0A\00", align 1

@.str.1 = private unnamed_addr constant [9 x i8] c"%d%d%d%d\00", align 1

@.str.2 = private unnamed_addr constant [11 x i8] c"%d%d%d%d%d\00", align 1

@.str.3 = private unnamed_addr constant [14 x i8] c"%d%d%d%d%d%d \00", align 1

@.str.4 = private unnamed_addr constant [20 x i8] c"%d%d%d%d%d%d%d%d%d \00", align 1

@.str.5 = private unnamed_addr constant [6 x i8] c"%d%d \00", align 1

@.str.6 = private unnamed_addr constant [10 x i8] c"%d%d%d%d \00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

