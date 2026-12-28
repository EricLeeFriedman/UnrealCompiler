target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?named@la1@@3V<lambda_1>@0?A0x74C3D617@1@B" = internal constant [1 x i8] zeroinitializer, align 1

@"?global@la1@@3U?$B@$2V<lambda_178_arg>@?A0x74C3D617@@@@1@A" = dso_local global [1 x i8] zeroinitializer, align 1

@"?g@lb@@3V<lambda_1>@0?A0x74C3D617@1@B" = internal constant [1 x i8] zeroinitializer, align 1

@"?g@lc@@3V<lambda_1>@0?A0x74C3D617@1@B" = internal constant [1 x i8] zeroinitializer, align 1

define dso_local i32 @"?t0@tests@la1@@YAHXZ"() {
L0:
  %v57 = alloca [1 x i8], align 1
  %t0 = call i32 @"?f@?$B@$2V<lambda_8_arg>@?A0x74C3D617@@@@la1@@QEAAHXZ"(ptr %v57)
  ret i32 %t0
}

define dso_local i32 @"?t1@tests@la1@@YAHXZ"() {
L0:
  %v59 = alloca [1 x i8], align 1
  %t0 = call i32 @"?f@?$B@$2V<lambda_268_arg>@?A0x74C3D617@@@@la1@@QEAAHXZ"(ptr %v59)
  ret i32 %t0
}

define dso_local i32 @"?t2@tests@la1@@YAHXZ"() {
L0:
  %v62 = alloca [1 x i8], align 1
  %t0 = call i32 @"?f@?$C@$2V<lambda_293_arg>@?A0x74C3D617@@@@la1@@QEAAHH@Z"(ptr %v62, i32 4)
  ret i32 %t0
}

define dso_local i32 @"?t3@tests@la1@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$call@$2V<lambda_326_arg>@?A0x74C3D617@@@@la1@@YAHH@Z"(i32 4)
  ret i32 %t0
}

define dso_local i32 @"?t4@tests@la1@@YAHXZ"() {
L0:
  %v67 = alloca [1 x i8], align 1
  %t0 = call i32 @"?f@?$C@$2V<lambda_352_arg>@?A0x74C3D617@@@@la1@@QEAAHH@Z"(ptr %v67, i32 4)
  ret i32 %t0
}

define dso_local i32 @"?t5@tests@la1@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$gen@H$2V<lambda_116_arg>@?A0x74C3D617@@@@la1@@YAHH@Z"(i32 4)
  %t1 = call i32 @"??$gen@N$2V<lambda_116_arg>@?A0x74C3D617@@@@la1@@YAHN@Z"(double 0x4004000000000000)
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?t6@tests@la1@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$call@$2V<lambda_1>@named@?A0x74C3D617@la1@@@@la1@@YAHH@Z"(i32 1)
  ret i32 %t0
}

define dso_local i32 @"?t7@tests@la1@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"??$fold@$2V<lambda_422_arg>@?A0x74C3D617@@@@la1@@3HB", align 4
  ret i32 %t0
}

define dso_local i32 @"?t8@tests@la1@@YAHXZ"() {
L0:
  %t0 = call i32 @"?f@?$B@$2V<lambda_178_arg>@?A0x74C3D617@@@@la1@@QEAAHXZ"(ptr @"?global@la1@@3U?$B@$2V<lambda_178_arg>@?A0x74C3D617@@@@1@A")
  ret i32 %t0
}

define dso_local i32 @"?t9@tests@la1@@YAHXZ"() {
L0:
  %v75 = alloca [1 x i8], align 1
  %v76 = alloca [1 x i8], align 1
  %t0 = call i32 @"?h@?$is@U?$C@$2V<lambda_458_arg>@?A0x74C3D617@@@@la1@@@la1@@QEAAHXZ"(ptr %v76)
  %t1 = add nsw i32 5, %t0
  ret i32 %t1
}

define dso_local i32 @"?t10@tests@la1@@YAHXZ"() {
L0:
  %v79 = alloca [1 x i8], align 1
  %v81 = alloca [1 x i8], align 1
  %t0 = zext i1 false to i32
  ret i32 %t0
}

define dso_local i32 @"?t11@tests@la1@@YAHXZ"() {
L0:
  %t0 = call i32 @"?g@?$C@$2V<lambda_559_arg>@?A0x74C3D617@@@@la1@@SAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?t12@tests@la1@@YAHXZ"() {
L0:
  %v87 = alloca [1 x i8], align 1
  %t0 = call i32 @"?f@?$C@$2V<lambda_592_arg>@?A0x74C3D617@@@@la1@@QEAAHH@Z"(ptr %v87, i32 2)
  ret i32 %t0
}

define dso_local i32 @"?t13@tests@la1@@YAHXZ"() {
L0:
  %v99 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$call@$2V<lambda_1>@?1??t13@tests@la1@@YAHXZ@@@la1@@YAHH@Z"(i32 1)
  ret i32 %t0
}

define dso_local i32 @"?t14@tests@la1@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$loc@D@la1@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"??$loc@H@la1@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?t15@tests@la1@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$call@$2V<lambda_1>@m@Sm@la1@@@@la1@@YAHH@Z"(i32 1)
  ret i32 %t0
}

define dso_local i32 @"?fn@la7@@YAHH@Z"(i32 %a0) {
L0:
  %v143 = alloca i32, align 4
  store i32 %a0, ptr %v143, align 4
  %t0 = load i32, ptr %v143, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?t0@tests@la7@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f@D$MH02@la7@@YAHD@Z"(i8 97)
  ret i32 %t0
}

define dso_local i32 @"?t1@tests@la7@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$g@N$M_K07@la7@@YAHN@Z"(double 0x3FF0000000000000)
  ret i32 %t0
}

define dso_local i32 @"?t2@tests@la7@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$h@N$2UC@la7@@H04@@la7@@YAHN@Z"(double 0x3FF0000000000000)
  ret i32 %t0
}

define dso_local i32 @"?t3@tests@la7@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$h2@N$2UC@la7@@H05@@la7@@YAHN@Z"(double 0x3FF0000000000000)
  ret i32 %t0
}

define dso_local i32 @"?t4@tests@la7@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k@N$2UAg@la7@@H00H01@@la7@@YAHN@Z"(double 0x3FF0000000000000)
  ret i32 %t0
}

define dso_local i32 @"?t5@tests@la7@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$m@N$2UAg@la7@@H02H03@@la7@@YAHN@Z"(double 0x3FF0000000000000)
  ret i32 %t0
}

define dso_local i32 @"?t6@tests@la7@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$n@H$MP6AHH@Z1?fn@la7@@YAHH@Z@la7@@YAHH@Z"(i32 1)
  ret i32 %t0
}

define dso_local i32 @"?t7@tests@la7@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$o@H$MPEQAg@la7@@H03@la7@@YAHH@Z"(i32 1)
  ret i32 %t0
}

define dso_local i32 @"?t8@tests@la7@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$q@H$03@la7@@YAHH@Z"(i32 1)
  %t1 = call i32 @"??$q@D$03@la7@@YAHD@Z"(i8 97)
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?t0@tests@lb@@YAHXZ"() {
L0:
  %v220 = alloca [1 x i8], align 1
  %t0 = call i32 @"?f@?$B@$1?__invoke@V<lambda_1207_arg>@?A0x74C3D617@@@@lb@@QEAAHXZ"(ptr %v220)
  ret i32 %t0
}

define dso_local i32 @"?t1@tests@lb@@YAHXZ"() {
L0:
  %v222 = alloca [1 x i8], align 1
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

define dso_local i32 @"?t2@tests@lb@@YAHXZ"() {
L0:
  %v224 = alloca [1 x i8], align 1
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

define dso_local i32 @"?t3@tests@lb@@YAHXZ"() {
L0:
  %v226 = alloca [1 x i8], align 1
  %t0 = call i32 @"?f@?$D@V<lambda_1330_arg_57>@?A0x74C3D617@@@lb@@QEAAHXZ"(ptr %v226)
  ret i32 %t0
}

define dso_local i32 @"?t4@tests@lb@@YAHXZ"() {
L0:
  %v228 = alloca [1 x i8], align 1
  %t0 = call i32 @"?f@?$D2@V<lambda_1360_arg_59>@?A0x74C3D617@@@lb@@QEAAHH@Z"(ptr %v228, i32 6)
  ret i32 %t0
}

define dso_local i32 @"?t5@tests@lb@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$call@$1?__invoke@V<lambda_1554_arg>@?A0x74C3D617@@@@lb@@YAHH@Z"(i32 3)
  ret i32 %t0
}

define dso_local i32 @"?t6@tests@lb@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$callp@$1?__invoke@V<lambda_1581_arg>@?A0x74C3D617@@@@lb@@YAHH@Z"(i32 3)
  ret i32 %t0
}

define dso_local i32 @"?t8@tests@lb@@YAHXZ"() {
L0:
  %t0 = call i32 @"?go@?$P@$1?__invoke@V<lambda_1609_arg>@?A0x74C3D617@@@@lb@@SAHH@Z"(i32 3)
  ret i32 %t0
}

define dso_local i32 @"?t9@tests@lb@@YAHXZ"() {
L0:
  %t0 = call i32 @"?go@?$Q@H@lb@@SAHH@Z"(i32 3)
  %t1 = call i32 @"?go@?$Q@D@lb@@SAHH@Z"(i32 10)
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?t10@tests@lb@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$callp@$1?__invoke@V<lambda_1>@g@?A0x74C3D617@lb@@@@lb@@YAHH@Z"(i32 3)
  ret i32 %t0
}

define dso_local i32 @"?t11@tests@lb@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$callp@$1?__invoke@V<lambda_1>@g@?A0x74C3D617@lb@@@@lb@@YAHH@Z"(i32 3)
  ret i32 %t0
}

define dso_local i32 @"?t13@tests@lb@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$callp@$1?__invoke@V<lambda_1696_arg>@?A0x74C3D617@@@@lb@@YAHH@Z"(i32 3)
  %t1 = call i32 @"??$callp@$1?__invoke@V<lambda_1716_arg>@?A0x74C3D617@@@@lb@@YAHH@Z"(i32 30)
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?t0@tests@lc@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?v@?$C@$2V<lambda_2212_arg>@?A0x74C3D617@@@@lc@@2HB", align 4
  ret i32 %t0
}

define dso_local i32 @"?t1@tests@lc@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?v@?$C@$1?__invoke@V<lambda_2239_arg>@?A0x74C3D617@@@@lc@@2HB", align 4
  ret i32 %t0
}

define dso_local i32 @"?t2@tests@lc@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?v@?$CP@$1?__invoke@V<lambda_2265_arg>@?A0x74C3D617@@@@lc@@2HB", align 4
  ret i32 %t0
}

define dso_local i32 @"?t3@tests@lc@@YAHXZ"() {
L0:
  %v335 = alloca i32, align 4
  %t0 = call i32 @"??$ce@$1?__invoke@V<lambda_2294_arg>@?A0x74C3D617@@@@lc@@YAHH@Z"(i32 5)
  store i32 %t0, ptr %v335, align 4
  %t1 = load i32, ptr %v335, align 4
  ret i32 %t1
}

define dso_local i32 @"?t4@tests@lc@@YAHXZ"() {
L0:
  %t0 = call i32 @"?go@?$Q@H@lc@@SAHH@Z"(i32 3)
  %t1 = call i32 @"?go@?$Q@D@lc@@SAHH@Z"(i32 10)
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?t5@tests@lc@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$qf@F@lc@@YAHH@Z"(i32 3)
  %t1 = call i32 @"??$qf@D@lc@@YAHH@Z"(i32 10)
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?t6@tests@lc@@YAHXZ"() {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define internal i32 @"lambda.5"(ptr %closure, i32 %a0) {
L0:
  %v326 = alloca i32, align 4
  store i32 %a0, ptr %v326, align 4
  %t0 = load i32, ptr %v326, align 4
  %t1 = sub nsw i32 %t0, 1
  ret i32 %t1
}

define internal i32 @"lambda.6"(ptr %closure, i32 %a0) {
L0:
  %v344 = alloca i32, align 4
  store i32 %a0, ptr %v344, align 4
  %t0 = load i32, ptr %v344, align 4
  %t1 = mul nsw i32 %t0, 9
  ret i32 %t1
}

define dso_local i32 @"?t7@tests@lc@@YAHXZ"() {
L0:
  %v343 = alloca [8 x i8], align 8
  %v345 = alloca [8 x i8], align 8
  store ptr @"lambda.5.invoke", ptr %v343, align 8
  store ptr @"lambda.6.invoke", ptr %v345, align 8
  %t0 = load ptr, ptr %v343, align 8
  %t1 = call i32 %t0(i32 4)
  %t2 = load ptr, ptr %v345, align 8
  %t3 = call i32 %t2(i32 2)
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define dso_local i32 @"?t8@tests@lc@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$ap@$1?__invoke@V<lambda_2494_arg>@?A0x74C3D617@@@@lc@@YAHH@Z"(i32 2)
  %t1 = call i32 @"??$ap@$1?__invoke@V<lambda_1>@g@?A0x74C3D617@lc@@@@lc@@YAHH@Z"(i32 8)
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?t9@tests@lc@@YAHXZ"() {
L0:
  %t0 = call i32 @"?lt@?$Set@HV<lambda_2084_arg_128>@?A0x74C3D617@@@lc@@SAHHH@Z"(i32 1, i32 2)
  %t1 = call i32 @"?lt@?$Set@NV<lambda_2084_arg_130>@?A0x74C3D617@@@lc@@SAHNN@Z"(double 0x4004000000000000, double 0x3FF8000000000000)
  %t2 = mul nsw i32 %t1, 2
  %t3 = add nsw i32 %t0, %t2
  %t4 = trunc i32 200 to i8
  %t5 = trunc i32 1 to i8
  %t6 = call i32 @"?lt@?$Set@EV<lambda_2084_arg_132>@?A0x74C3D617@@@lc@@SAHEE@Z"(i8 %t5, i8 %t4)
  %t7 = mul nsw i32 %t6, 4
  %t8 = add nsw i32 %t3, %t7
  ret i32 %t8
}

define dso_local i32 @"?t10@tests@lc@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$pick@HV<lambda_2139_arg_134>@?A0x74C3D617@@@lc@@YAHHH@Z"(i32 1, i32 2)
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"??$pick@NV<lambda_2139_arg_136>@?A0x74C3D617@@@lc@@YAHNN@Z"(double 0x4004000000000000, double 0x3FF8000000000000)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?t11@tests@lc@@YAHXZ"() {
L0:
  %v351 = alloca i32, align 4
  %v352 = alloca i32, align 4
  store i32 0, ptr %v351, align 4
  store i32 0, ptr %v352, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v352, align 4
  %t1 = icmp slt i32 %t0, 4
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load i32, ptr %v352, align 4
  %t3 = call i32 @"??$call@$2V<lambda_2621_arg>@?A0x74C3D617@@@@lc@@YAHH@Z"(i32 %t2)
  %t4 = load i32, ptr %v351, align 4
  %t5 = add nsw i32 %t4, %t3
  store i32 %t5, ptr %v351, align 4
  br label %L3
L3:
  %t6 = load i32, ptr %v352, align 4
  %t7 = add nsw i32 %t6, 1
  store i32 %t7, ptr %v352, align 4
  br label %L1
L4:
  %t8 = load i32, ptr %v351, align 4
  ret i32 %t8
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?t0@tests@la1@@YAHXZ"()
  %t1 = icmp ne i32 %t0, 4
  br i1 %t1, label %L1, label %L2
L1:
  ret i32 1
L2:
  %t2 = call i32 @"?t1@tests@la1@@YAHXZ"()
  %t3 = icmp ne i32 %t2, 5
  br i1 %t3, label %L3, label %L4
L3:
  ret i32 2
L4:
  %t4 = call i32 @"?t2@tests@la1@@YAHXZ"()
  %t5 = icmp ne i32 %t4, 12
  br i1 %t5, label %L5, label %L6
L5:
  ret i32 3
L6:
  %t6 = call i32 @"?t3@tests@la1@@YAHXZ"()
  %t7 = icmp ne i32 %t6, 24
  br i1 %t7, label %L7, label %L8
L7:
  ret i32 4
L8:
  %t8 = call i32 @"?t4@tests@la1@@YAHXZ"()
  %t9 = icmp ne i32 %t8, 1
  br i1 %t9, label %L9, label %L10
L9:
  ret i32 5
L10:
  %t10 = call i32 @"?t5@tests@la1@@YAHXZ"()
  %t11 = icmp ne i32 %t10, 8
  br i1 %t11, label %L11, label %L12
L11:
  ret i32 6
L12:
  %t12 = call i32 @"?t6@tests@la1@@YAHXZ"()
  %t13 = icmp ne i32 %t12, 16
  br i1 %t13, label %L13, label %L14
L13:
  ret i32 7
L14:
  %t14 = call i32 @"?t7@tests@la1@@YAHXZ"()
  %t15 = icmp ne i32 %t14, 9
  br i1 %t15, label %L15, label %L16
L15:
  ret i32 8
L16:
  %t16 = call i32 @"?t8@tests@la1@@YAHXZ"()
  %t17 = icmp ne i32 %t16, 9
  br i1 %t17, label %L17, label %L18
L17:
  ret i32 9
L18:
  %t18 = call i32 @"?t9@tests@la1@@YAHXZ"()
  %t19 = icmp ne i32 %t18, 65
  br i1 %t19, label %L19, label %L20
L19:
  ret i32 10
L20:
  %t20 = call i32 @"?t10@tests@la1@@YAHXZ"()
  %t21 = icmp ne i32 %t20, 0
  br i1 %t21, label %L21, label %L22
L21:
  ret i32 11
L22:
  %t22 = call i32 @"?t11@tests@la1@@YAHXZ"()
  %t23 = icmp ne i32 %t22, 4
  br i1 %t23, label %L23, label %L24
L23:
  ret i32 12
L24:
  %t24 = call i32 @"?t12@tests@la1@@YAHXZ"()
  %t25 = icmp ne i32 %t24, 6
  br i1 %t25, label %L25, label %L26
L25:
  ret i32 13
L26:
  %t26 = call i32 @"?t13@tests@la1@@YAHXZ"()
  %t27 = icmp ne i32 %t26, 18
  br i1 %t27, label %L27, label %L28
L27:
  ret i32 14
L28:
  %t28 = call i32 @"?t14@tests@la1@@YAHXZ"()
  %t29 = icmp ne i32 %t28, 410
  br i1 %t29, label %L29, label %L30
L29:
  ret i32 15
L30:
  %t30 = call i32 @"?t15@tests@la1@@YAHXZ"()
  %t31 = icmp ne i32 %t30, 10
  br i1 %t31, label %L31, label %L32
L31:
  ret i32 16
L32:
  %t32 = call i32 @"?t0@tests@la7@@YAHXZ"()
  %t33 = icmp ne i32 %t32, 43
  br i1 %t33, label %L33, label %L34
L33:
  ret i32 17
L34:
  %t34 = call i32 @"?t1@tests@la7@@YAHXZ"()
  %t35 = icmp ne i32 %t34, 88
  br i1 %t35, label %L35, label %L36
L35:
  ret i32 18
L36:
  %t36 = call i32 @"?t2@tests@la7@@YAHXZ"()
  %t37 = icmp ne i32 %t36, 5
  br i1 %t37, label %L37, label %L38
L37:
  ret i32 19
L38:
  %t38 = call i32 @"?t3@tests@la7@@YAHXZ"()
  %t39 = icmp ne i32 %t38, 6
  br i1 %t39, label %L39, label %L40
L39:
  ret i32 20
L40:
  %t40 = call i32 @"?t4@tests@la7@@YAHXZ"()
  %t41 = icmp ne i32 %t40, 12
  br i1 %t41, label %L41, label %L42
L41:
  ret i32 21
L42:
  %t42 = call i32 @"?t5@tests@la7@@YAHXZ"()
  %t43 = icmp ne i32 %t42, 34
  br i1 %t43, label %L43, label %L44
L43:
  ret i32 22
L44:
  %t44 = call i32 @"?t6@tests@la7@@YAHXZ"()
  %t45 = icmp ne i32 %t44, 2
  br i1 %t45, label %L45, label %L46
L45:
  ret i32 23
L46:
  %t46 = call i32 @"?t7@tests@la7@@YAHXZ"()
  %t47 = icmp ne i32 %t46, 7
  br i1 %t47, label %L47, label %L48
L47:
  ret i32 24
L48:
  %t48 = call i32 @"?t8@tests@la7@@YAHXZ"()
  %t49 = icmp ne i32 %t48, 8
  br i1 %t49, label %L49, label %L50
L49:
  ret i32 25
L50:
  %t50 = call i32 @"?t0@tests@lb@@YAHXZ"()
  %t51 = icmp ne i32 %t50, 4
  br i1 %t51, label %L51, label %L52
L51:
  ret i32 26
L52:
  %t52 = call i32 @"?t1@tests@lb@@YAHXZ"()
  %t53 = icmp ne i32 %t52, 1
  br i1 %t53, label %L53, label %L54
L53:
  ret i32 27
L54:
  %t54 = call i32 @"?t2@tests@lb@@YAHXZ"()
  %t55 = icmp ne i32 %t54, 1
  br i1 %t55, label %L55, label %L56
L55:
  ret i32 28
L56:
  %t56 = call i32 @"?t3@tests@lb@@YAHXZ"()
  %t57 = icmp ne i32 %t56, 1
  br i1 %t57, label %L57, label %L58
L57:
  ret i32 29
L58:
  %t58 = call i32 @"?t4@tests@lb@@YAHXZ"()
  %t59 = icmp ne i32 %t58, 11
  br i1 %t59, label %L59, label %L60
L59:
  ret i32 30
L60:
  %t60 = call i32 @"?t5@tests@lb@@YAHXZ"()
  %t61 = icmp ne i32 %t60, 4
  br i1 %t61, label %L61, label %L62
L61:
  ret i32 31
L62:
  %t62 = call i32 @"?t6@tests@lb@@YAHXZ"()
  %t63 = icmp ne i32 %t62, 5
  br i1 %t63, label %L63, label %L64
L63:
  ret i32 32
L64:
  %t64 = call i32 @"?t8@tests@lb@@YAHXZ"()
  %t65 = icmp ne i32 %t64, 6
  br i1 %t65, label %L65, label %L66
L65:
  ret i32 33
L66:
  %t66 = call i32 @"?t9@tests@lb@@YAHXZ"()
  %t67 = icmp ne i32 %t66, 27
  br i1 %t67, label %L67, label %L68
L67:
  ret i32 34
L68:
  %t68 = call i32 @"?t10@tests@lb@@YAHXZ"()
  %t69 = icmp ne i32 %t68, 2
  br i1 %t69, label %L69, label %L70
L69:
  ret i32 35
L70:
  %t70 = call i32 @"?t11@tests@lb@@YAHXZ"()
  %t71 = icmp ne i32 %t70, 2
  br i1 %t71, label %L71, label %L72
L71:
  ret i32 36
L72:
  %t72 = call i32 @"?t13@tests@lb@@YAHXZ"()
  %t73 = icmp ne i32 %t72, 37
  br i1 %t73, label %L73, label %L74
L73:
  ret i32 37
L74:
  %t74 = call i32 @"?t0@tests@lc@@YAHXZ"()
  %t75 = icmp ne i32 %t74, 4
  br i1 %t75, label %L75, label %L76
L75:
  ret i32 38
L76:
  %t76 = call i32 @"?t1@tests@lc@@YAHXZ"()
  %t77 = icmp ne i32 %t76, 4
  br i1 %t77, label %L77, label %L78
L77:
  ret i32 39
L78:
  %t78 = call i32 @"?t2@tests@lc@@YAHXZ"()
  %t79 = icmp ne i32 %t78, 4
  br i1 %t79, label %L79, label %L80
L79:
  ret i32 40
L80:
  %t80 = call i32 @"?t3@tests@lc@@YAHXZ"()
  %t81 = icmp ne i32 %t80, 12
  br i1 %t81, label %L81, label %L82
L81:
  ret i32 41
L82:
  %t82 = call i32 @"?t4@tests@lc@@YAHXZ"()
  %t83 = icmp ne i32 %t82, 18
  br i1 %t83, label %L83, label %L84
L83:
  ret i32 42
L84:
  %t84 = call i32 @"?t5@tests@lc@@YAHXZ"()
  %t85 = icmp ne i32 %t84, 16
  br i1 %t85, label %L85, label %L86
L85:
  ret i32 43
L86:
  %t86 = call i32 @"?t6@tests@lc@@YAHXZ"()
  %t87 = icmp ne i32 %t86, 3
  br i1 %t87, label %L87, label %L88
L87:
  ret i32 44
L88:
  %t88 = call i32 @"?t7@tests@lc@@YAHXZ"()
  %t89 = icmp ne i32 %t88, 21
  br i1 %t89, label %L89, label %L90
L89:
  ret i32 45
L90:
  %t90 = call i32 @"?t8@tests@lc@@YAHXZ"()
  %t91 = icmp ne i32 %t90, 25
  br i1 %t91, label %L91, label %L92
L91:
  ret i32 46
L92:
  %t92 = call i32 @"?t9@tests@lc@@YAHXZ"()
  %t93 = icmp ne i32 %t92, 5
  br i1 %t93, label %L93, label %L94
L93:
  ret i32 47
L94:
  %t94 = call i32 @"?t10@tests@lc@@YAHXZ"()
  %t95 = icmp ne i32 %t94, 12
  br i1 %t95, label %L95, label %L96
L95:
  ret i32 48
L96:
  %t96 = call i32 @"?t11@tests@lc@@YAHXZ"()
  %t97 = icmp ne i32 %t96, 10
  br i1 %t97, label %L97, label %L98
L97:
  ret i32 49
L98:
  ret i32 0
}

define internal i32 @"lambda.7"(ptr %closure) {
L0:
  ret i32 4
}

define linkonce_odr dso_local i32 @"?f@?$B@$2V<lambda_8_arg>@?A0x74C3D617@@@@la1@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"lambda.7"(ptr @.str.2)
  ret i32 %t0
}

$"?f@?$B@$2V<lambda_8_arg>@?A0x74C3D617@@@@la1@@QEAAHXZ" = comdat any

define internal i32 @"lambda.8"(ptr %closure) {
L0:
  ret i32 5
}

define linkonce_odr dso_local i32 @"?f@?$B@$2V<lambda_268_arg>@?A0x74C3D617@@@@la1@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"lambda.8"(ptr @.str.3)
  ret i32 %t0
}

$"?f@?$B@$2V<lambda_268_arg>@?A0x74C3D617@@@@la1@@QEAAHXZ" = comdat any

define internal i32 @"lambda.9"(ptr %closure, i32 %a0) {
L0:
  %v61 = alloca i32, align 4
  store i32 %a0, ptr %v61, align 4
  %t0 = load i32, ptr %v61, align 4
  %t1 = mul nsw i32 %t0, 3
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"?f@?$C@$2V<lambda_293_arg>@?A0x74C3D617@@@@la1@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v21, align 4
  %t0 = load i32, ptr %v21, align 4
  %t1 = call i32 @"lambda.9"(ptr @.str.4, i32 %t0)
  ret i32 %t1
}

$"?f@?$C@$2V<lambda_293_arg>@?A0x74C3D617@@@@la1@@QEAAHH@Z" = comdat any

define internal i32 @"lambda.10"(ptr %closure, i32 %a0) {
L0:
  %v64 = alloca i32, align 4
  store i32 %a0, ptr %v64, align 4
  %t0 = load i32, ptr %v64, align 4
  %t1 = mul nsw i32 %t0, 3
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"??$call@$2V<lambda_326_arg>@?A0x74C3D617@@@@la1@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v25 = alloca i32, align 4
  store i32 %a0, ptr %v25, align 4
  %t0 = load i32, ptr %v25, align 4
  %t1 = call i32 @"lambda.10"(ptr @.str.5, i32 %t0)
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

$"??$call@$2V<lambda_326_arg>@?A0x74C3D617@@@@la1@@YAHH@Z" = comdat any

define internal i32 @"lambda.11"(ptr %closure, i32 %a0) {
L0:
  %v66 = alloca i32, align 4
  store i32 %a0, ptr %v66, align 4
  %t0 = load i32, ptr %v66, align 4
  %t1 = sub nsw i32 %t0, 3
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"?f@?$C@$2V<lambda_352_arg>@?A0x74C3D617@@@@la1@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v21, align 4
  %t0 = load i32, ptr %v21, align 4
  %t1 = call i32 @"lambda.11"(ptr @.str.6, i32 %t0)
  ret i32 %t1
}

$"?f@?$C@$2V<lambda_352_arg>@?A0x74C3D617@@@@la1@@QEAAHH@Z" = comdat any

define internal i32 @"lambda.13"(ptr %closure, i32 %a0) {
L0:
  %v35 = alloca i32, align 4
  store i32 %a0, ptr %v35, align 4
  %t0 = load i32, ptr %v35, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"??$gen@H$2V<lambda_116_arg>@?A0x74C3D617@@@@la1@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v36 = alloca i32, align 4
  store i32 %a0, ptr %v36, align 4
  %t0 = load i32, ptr %v36, align 4
  %t1 = call i32 @"lambda.13"(ptr @.str.7, i32 %t0)
  ret i32 %t1
}

$"??$gen@H$2V<lambda_116_arg>@?A0x74C3D617@@@@la1@@YAHH@Z" = comdat any

define internal double @"lambda.14"(ptr %closure, double %a0) {
L0:
  %v35 = alloca double, align 8
  store double %a0, ptr %v35, align 8
  %t0 = load double, ptr %v35, align 8
  %t1 = sitofp i32 1 to double
  %t2 = fadd double %t0, %t1
  ret double %t2
}

define linkonce_odr dso_local i32 @"??$gen@N$2V<lambda_116_arg>@?A0x74C3D617@@@@la1@@YAHN@Z"(double %a0) comdat {
L0:
  %v36 = alloca double, align 8
  store double %a0, ptr %v36, align 8
  %t0 = load double, ptr %v36, align 8
  %t1 = call double @"lambda.14"(ptr @.str.8, double %t0)
  %t2 = fptosi double %t1 to i32
  ret i32 %t2
}

$"??$gen@N$2V<lambda_116_arg>@?A0x74C3D617@@@@la1@@YAHN@Z" = comdat any

define internal i32 @"lambda.15"(ptr %closure, i32 %a0) {
L0:
  %v40 = alloca i32, align 4
  store i32 %a0, ptr %v40, align 4
  %t0 = load i32, ptr %v40, align 4
  %t1 = add nsw i32 %t0, 7
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"??$call@$2V<lambda_1>@named@?A0x74C3D617@la1@@@@la1@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v25 = alloca i32, align 4
  store i32 %a0, ptr %v25, align 4
  %t0 = load i32, ptr %v25, align 4
  %t1 = call i32 @"lambda.15"(ptr @.str.9, i32 %t0)
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

$"??$call@$2V<lambda_1>@named@?A0x74C3D617@la1@@@@la1@@YAHH@Z" = comdat any

define internal i32 @"lambda.16"(ptr %closure) {
L0:
  ret i32 9
}

define linkonce_odr dso_local i32 @"?f@?$B@$2V<lambda_178_arg>@?A0x74C3D617@@@@la1@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"lambda.16"(ptr @.str.10)
  ret i32 %t0
}

$"?f@?$B@$2V<lambda_178_arg>@?A0x74C3D617@@@@la1@@QEAAHXZ" = comdat any

define internal i32 @"lambda.17"(ptr %closure, i32 %a0) {
L0:
  %v74 = alloca i32, align 4
  store i32 %a0, ptr %v74, align 4
  %t0 = load i32, ptr %v74, align 4
  %t1 = mul nsw i32 %t0, 3
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"?h@?$is@U?$C@$2V<lambda_458_arg>@?A0x74C3D617@@@@la1@@@la1@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"lambda.17"(ptr @.str.11, i32 20)
  ret i32 %t0
}

$"?h@?$is@U?$C@$2V<lambda_458_arg>@?A0x74C3D617@@@@la1@@@la1@@QEAAHXZ" = comdat any

define internal i32 @"lambda.18"(ptr %closure, i32 %a0) {
L0:
  %v83 = alloca i32, align 4
  store i32 %a0, ptr %v83, align 4
  %t0 = load i32, ptr %v83, align 4
  %t1 = mul nsw i32 %t0, 3
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"?g@?$C@$2V<lambda_559_arg>@?A0x74C3D617@@@@la1@@SAHXZ"() comdat {
L0:
  %t0 = call i32 @"lambda.18"(ptr @.str.12, i32 1)
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"?g@?$C@$2V<lambda_559_arg>@?A0x74C3D617@@@@la1@@SAHXZ" = comdat any

define internal i32 @"lambda.19"(ptr %closure, i32 %a0) {
L0:
  %v86 = alloca i32, align 4
  store i32 %a0, ptr %v86, align 4
  %t0 = load i32, ptr %v86, align 4
  %t1 = load i32, ptr @"static.85.1", align 4
  %t2 = mul nsw i32 %t0, %t1
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"?f@?$C@$2V<lambda_592_arg>@?A0x74C3D617@@@@la1@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v21, align 4
  %t0 = load i32, ptr %v21, align 4
  %t1 = call i32 @"lambda.19"(ptr @.str.13, i32 %t0)
  ret i32 %t1
}

$"?f@?$C@$2V<lambda_592_arg>@?A0x74C3D617@@@@la1@@QEAAHH@Z" = comdat any

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v100 = alloca i32, align 4
  store i32 %a0, ptr %v100, align 4
  %t0 = load i32, ptr %v100, align 4
  %t1 = add nsw i32 %t0, 8
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"??$call@$2V<lambda_1>@?1??t13@tests@la1@@YAHXZ@@@la1@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v25 = alloca i32, align 4
  store i32 %a0, ptr %v25, align 4
  %t0 = load i32, ptr %v25, align 4
  %t1 = call i32 @"lambda.1"(ptr @.str.14, i32 %t0)
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

$"??$call@$2V<lambda_1>@?1??t13@tests@la1@@YAHXZ@@@la1@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$loc@D@la1@@YAHXZ"() comdat {
L0:
  %v91 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$call@$2V<lambda_1>@?1???$loc@D@la1@@YAHXZ@@@la1@@YAHH@Z"(i32 1)
  ret i32 %t0
}

$"??$loc@D@la1@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$loc@H@la1@@YAHXZ"() comdat {
L0:
  %v91 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$call@$2V<lambda_1>@?1???$loc@H@la1@@YAHXZ@@@la1@@YAHH@Z"(i32 1)
  ret i32 %t0
}

$"??$loc@H@la1@@YAHXZ" = comdat any

define internal i32 @"lambda.22"(ptr %closure, i32 %a0) {
L0:
  %v96 = alloca i32, align 4
  store i32 %a0, ptr %v96, align 4
  %t0 = load i32, ptr %v96, align 4
  %t1 = mul nsw i32 %t0, 5
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"??$call@$2V<lambda_1>@m@Sm@la1@@@@la1@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v25 = alloca i32, align 4
  store i32 %a0, ptr %v25, align 4
  %t0 = load i32, ptr %v25, align 4
  %t1 = call i32 @"lambda.22"(ptr @.str.15, i32 %t0)
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

$"??$call@$2V<lambda_1>@m@Sm@la1@@@@la1@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@D$MH02@la7@@YAHD@Z"(i8 %a0) comdat {
L0:
  %v115 = alloca i8, align 1
  store i8 %a0, ptr %v115, align 1
  %t0 = trunc i64 4 to i32
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 3, %t1
  ret i32 %t2
}

$"??$f@D$MH02@la7@@YAHD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@N$M_K07@la7@@YAHN@Z"(double %a0) comdat {
L0:
  %v120 = alloca double, align 8
  store double %a0, ptr %v120, align 8
  %t0 = trunc i64 8 to i32
  %t1 = mul nsw i32 %t0, 10
  %t2 = sext i32 %t1 to i64
  %t3 = add i64 8, %t2
  %t4 = trunc i64 %t3 to i32
  ret i32 %t4
}

$"??$g@N$M_K07@la7@@YAHN@Z" = comdat any

define linkonce_odr dso_local i32 @"??$h@N$2UC@la7@@H04@@la7@@YAHN@Z"(double %a0) comdat {
L0:
  %v125 = alloca double, align 8
  store double %a0, ptr %v125, align 8
  %t0 = load i32, ptr @.str.16, align 4
  ret i32 %t0
}

$"??$h@N$2UC@la7@@H04@@la7@@YAHN@Z" = comdat any

define linkonce_odr dso_local i32 @"??$h2@N$2UC@la7@@H05@@la7@@YAHN@Z"(double %a0) comdat {
L0:
  %v130 = alloca double, align 8
  store double %a0, ptr %v130, align 8
  %t0 = load i32, ptr @.str.17, align 4
  ret i32 %t0
}

$"??$h2@N$2UC@la7@@H05@@la7@@YAHN@Z" = comdat any

define linkonce_odr dso_local i32 @"??$k@N$2UAg@la7@@H00H01@@la7@@YAHN@Z"(double %a0) comdat {
L0:
  %v135 = alloca double, align 8
  store double %a0, ptr %v135, align 8
  %t0 = load i32, ptr @.str.18, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = getelementptr inbounds i8, ptr @.str.19, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"??$k@N$2UAg@la7@@H00H01@@la7@@YAHN@Z" = comdat any

define linkonce_odr dso_local i32 @"??$m@N$2UAg@la7@@H02H03@@la7@@YAHN@Z"(double %a0) comdat {
L0:
  %v140 = alloca double, align 8
  store double %a0, ptr %v140, align 8
  %t0 = load i32, ptr @.str.20, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = getelementptr inbounds i8, ptr @.str.21, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"??$m@N$2UAg@la7@@H02H03@@la7@@YAHN@Z" = comdat any

define linkonce_odr dso_local i32 @"??$n@H$MP6AHH@Z1?fn@la7@@YAHH@Z@la7@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v147 = alloca i32, align 4
  store i32 %a0, ptr %v147, align 4
  %t0 = load i32, ptr %v147, align 4
  %t1 = call i32 @"?fn@la7@@YAHH@Z"(i32 %t0)
  ret i32 %t1
}

$"??$n@H$MP6AHH@Z1?fn@la7@@YAHH@Z@la7@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$o@H$MPEQAg@la7@@H03@la7@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v152 = alloca i32, align 4
  %v155 = alloca [8 x i8], align 4
  store i32 %a0, ptr %v152, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v155, i8 0, i64 8, i1 false)
  store i32 1, ptr %v155, align 4
  %t0 = getelementptr inbounds i8, ptr %v155, i64 4
  store i32 7, ptr %t0, align 4
  %t1 = sext i32 4 to i64
  %t2 = getelementptr inbounds i8, ptr %v155, i64 %t1
  %t3 = load i32, ptr %t2, align 4
  ret i32 %t3
}

$"??$o@H$MPEQAg@la7@@H03@la7@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$q@H$03@la7@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v158 = alloca i32, align 4
  store i32 %a0, ptr %v158, align 4
  ret i32 4
}

$"??$q@H$03@la7@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$q@D$03@la7@@YAHD@Z"(i8 %a0) comdat {
L0:
  %v158 = alloca i8, align 1
  store i8 %a0, ptr %v158, align 1
  %t0 = sext i8 4 to i32
  ret i32 %t0
}

$"??$q@D$03@la7@@YAHD@Z" = comdat any

define internal i32 @"lambda.23"(ptr %closure) {
L0:
  ret i32 4
}

define linkonce_odr dso_local i32 @"?f@?$B@$1?__invoke@V<lambda_1207_arg>@?A0x74C3D617@@@@lb@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"lambda.23.invoke"()
  ret i32 %t0
}

$"?f@?$B@$1?__invoke@V<lambda_1207_arg>@?A0x74C3D617@@@@lb@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$D@V<lambda_1330_arg_57>@?A0x74C3D617@@@lb@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"?f@?$D@V<lambda_1330_arg_57>@?A0x74C3D617@@@lb@@QEAAHXZ" = comdat any

define internal i32 @"lambda.24"(ptr %closure, i32 %a0) {
L0:
  %v203 = alloca i32, align 4
  store i32 %a0, ptr %v203, align 4
  %t0 = load i32, ptr %v203, align 4
  %t1 = add nsw i32 %t0, 5
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"?f@?$D2@V<lambda_1360_arg_59>@?A0x74C3D617@@@lb@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v207 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v207, align 4
  %t0 = load i32, ptr %v207, align 4
  %t1 = call i32 @"lambda.24"(ptr %m0, i32 %t0)
  ret i32 %t1
}

$"?f@?$D2@V<lambda_1360_arg_59>@?A0x74C3D617@@@lb@@QEAAHH@Z" = comdat any

define internal i32 @"lambda.25"(ptr %closure, i32 %a0) {
L0:
  %v230 = alloca i32, align 4
  store i32 %a0, ptr %v230, align 4
  %t0 = load i32, ptr %v230, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"??$call@$1?__invoke@V<lambda_1554_arg>@?A0x74C3D617@@@@lb@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v178 = alloca i32, align 4
  store i32 %a0, ptr %v178, align 4
  %t0 = load i32, ptr %v178, align 4
  %t1 = call i32 @"lambda.25.invoke"(i32 %t0)
  ret i32 %t1
}

$"??$call@$1?__invoke@V<lambda_1554_arg>@?A0x74C3D617@@@@lb@@YAHH@Z" = comdat any

define internal i32 @"lambda.26"(ptr %closure, i32 %a0) {
L0:
  %v232 = alloca i32, align 4
  store i32 %a0, ptr %v232, align 4
  %t0 = load i32, ptr %v232, align 4
  %t1 = add nsw i32 %t0, 2
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"??$callp@$1?__invoke@V<lambda_1581_arg>@?A0x74C3D617@@@@lb@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v183 = alloca i32, align 4
  store i32 %a0, ptr %v183, align 4
  %t0 = load i32, ptr %v183, align 4
  %t1 = call i32 @"lambda.26.invoke"(i32 %t0)
  ret i32 %t1
}

$"??$callp@$1?__invoke@V<lambda_1581_arg>@?A0x74C3D617@@@@lb@@YAHH@Z" = comdat any

define internal i32 @"lambda.27"(ptr %closure, i32 %a0) {
L0:
  %v234 = alloca i32, align 4
  store i32 %a0, ptr %v234, align 4
  %t0 = load i32, ptr %v234, align 4
  %t1 = add nsw i32 %t0, 2
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"?go@?$P@$1?__invoke@V<lambda_1609_arg>@?A0x74C3D617@@@@lb@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v191 = alloca i32, align 4
  store i32 %a0, ptr %v191, align 4
  %t0 = load i32, ptr %v191, align 4
  %t1 = call i32 @"lambda.27.invoke"(i32 %t0)
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

$"?go@?$P@$1?__invoke@V<lambda_1609_arg>@?A0x74C3D617@@@@lb@@SAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?go@?$Q@H@lb@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v213 = alloca i32, align 4
  store i32 %a0, ptr %v213, align 4
  %t0 = load i32, ptr %v213, align 4
  %t1 = call i32 @"??$callp@$1?__invoke@V<lambda_1415_arg>@?A0x74C3D617@@@@lb@@YAHH@Z"(i32 %t0)
  ret i32 %t1
}

$"?go@?$Q@H@lb@@SAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?go@?$Q@D@lb@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v213 = alloca i32, align 4
  store i32 %a0, ptr %v213, align 4
  %t0 = load i32, ptr %v213, align 4
  %t1 = call i32 @"??$callp@$1?__invoke@V<lambda_1415_arg>@?A0x74C3D617@@@@lb@@YAHH@Z"(i32 %t0)
  ret i32 %t1
}

$"?go@?$Q@D@lb@@SAHH@Z" = comdat any

define internal i32 @"lambda.28"(ptr %closure, i32 %a0) {
L0:
  %v217 = alloca i32, align 4
  store i32 %a0, ptr %v217, align 4
  %t0 = load i32, ptr %v217, align 4
  %t1 = sub nsw i32 %t0, 1
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"??$callp@$1?__invoke@V<lambda_1>@g@?A0x74C3D617@lb@@@@lb@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v183 = alloca i32, align 4
  store i32 %a0, ptr %v183, align 4
  %t0 = load i32, ptr %v183, align 4
  %t1 = call i32 @"lambda.28.invoke"(i32 %t0)
  ret i32 %t1
}

$"??$callp@$1?__invoke@V<lambda_1>@g@?A0x74C3D617@lb@@@@lb@@YAHH@Z" = comdat any

define internal i32 @"lambda.29"(ptr %closure, i32 %a0) {
L0:
  %v239 = alloca i32, align 4
  store i32 %a0, ptr %v239, align 4
  %t0 = load i32, ptr %v239, align 4
  %t1 = add nsw i32 %t0, 2
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"??$callp@$1?__invoke@V<lambda_1696_arg>@?A0x74C3D617@@@@lb@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v183 = alloca i32, align 4
  store i32 %a0, ptr %v183, align 4
  %t0 = load i32, ptr %v183, align 4
  %t1 = call i32 @"lambda.29.invoke"(i32 %t0)
  ret i32 %t1
}

$"??$callp@$1?__invoke@V<lambda_1696_arg>@?A0x74C3D617@@@@lb@@YAHH@Z" = comdat any

define internal i32 @"lambda.30"(ptr %closure, i32 %a0) {
L0:
  %v240 = alloca i32, align 4
  store i32 %a0, ptr %v240, align 4
  %t0 = load i32, ptr %v240, align 4
  %t1 = add nsw i32 %t0, 2
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"??$callp@$1?__invoke@V<lambda_1716_arg>@?A0x74C3D617@@@@lb@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v183 = alloca i32, align 4
  store i32 %a0, ptr %v183, align 4
  %t0 = load i32, ptr %v183, align 4
  %t1 = call i32 @"lambda.30.invoke"(i32 %t0)
  ret i32 %t1
}

$"??$callp@$1?__invoke@V<lambda_1716_arg>@?A0x74C3D617@@@@lb@@YAHH@Z" = comdat any

define internal i32 @"lambda.31"(ptr %closure, i32 %a0) {
L0:
  %v336 = alloca i32, align 4
  store i32 %a0, ptr %v336, align 4
  %t0 = load i32, ptr %v336, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"??$ce@$1?__invoke@V<lambda_2294_arg>@?A0x74C3D617@@@@lc@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v255 = alloca i32, align 4
  store i32 %a0, ptr %v255, align 4
  %t0 = load i32, ptr %v255, align 4
  %t1 = call i32 @"lambda.31.invoke"(i32 %t0)
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

$"??$ce@$1?__invoke@V<lambda_2294_arg>@?A0x74C3D617@@@@lc@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?go@?$Q@H@lc@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v266 = alloca i32, align 4
  store i32 %a0, ptr %v266, align 4
  %t0 = load i32, ptr %v266, align 4
  %t1 = call i32 @"??$call@$2V<lambda_1852_arg_86>@?A0x74C3D617@@@@lc@@YAHH@Z"(i32 %t0)
  ret i32 %t1
}

$"?go@?$Q@H@lc@@SAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?go@?$Q@D@lc@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v266 = alloca i32, align 4
  store i32 %a0, ptr %v266, align 4
  %t0 = load i32, ptr %v266, align 4
  %t1 = call i32 @"??$call@$2V<lambda_1852_arg_87>@?A0x74C3D617@@@@lc@@YAHH@Z"(i32 %t0)
  ret i32 %t1
}

$"?go@?$Q@D@lc@@SAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$qf@F@lc@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v270 = alloca i32, align 4
  store i32 %a0, ptr %v270, align 4
  %t0 = load i32, ptr %v270, align 4
  %t1 = call i32 @"??$call@$1?__invoke@V<lambda_1898_arg_88>@?A0x74C3D617@@@@lc@@YAHH@Z"(i32 %t0)
  ret i32 %t1
}

$"??$qf@F@lc@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$qf@D@lc@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v270 = alloca i32, align 4
  store i32 %a0, ptr %v270, align 4
  %t0 = load i32, ptr %v270, align 4
  %t1 = call i32 @"??$call@$1?__invoke@V<lambda_1898_arg_89>@?A0x74C3D617@@@@lc@@YAHH@Z"(i32 %t0)
  ret i32 %t1
}

$"??$qf@D@lc@@YAHH@Z" = comdat any

define internal i32 @"lambda.32"(ptr %closure, i32 %a0) {
L0:
  %v347 = alloca i32, align 4
  store i32 %a0, ptr %v347, align 4
  %t0 = load i32, ptr %v347, align 4
  %t1 = mul nsw i32 %t0, 9
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"??$ap@$1?__invoke@V<lambda_2494_arg>@?A0x74C3D617@@@@lc@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v304 = alloca i32, align 4
  store i32 %a0, ptr %v304, align 4
  %t0 = load i32, ptr %v304, align 4
  %t1 = call i32 @"lambda.32.invoke"(i32 %t0)
  ret i32 %t1
}

$"??$ap@$1?__invoke@V<lambda_2494_arg>@?A0x74C3D617@@@@lc@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ap@$1?__invoke@V<lambda_1>@g@?A0x74C3D617@lc@@@@lc@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v304 = alloca i32, align 4
  store i32 %a0, ptr %v304, align 4
  %t0 = load i32, ptr %v304, align 4
  %t1 = call i32 @"lambda.5.invoke"(i32 %t0)
  ret i32 %t1
}

$"??$ap@$1?__invoke@V<lambda_1>@g@?A0x74C3D617@lc@@@@lc@@YAHH@Z" = comdat any

define internal zeroext i1 @"lambda.33"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v309 = alloca i32, align 4
  %v310 = alloca i32, align 4
  store i32 %a0, ptr %v309, align 4
  store i32 %a1, ptr %v310, align 4
  %t0 = load i32, ptr %v309, align 4
  %t1 = load i32, ptr %v310, align 4
  %t2 = icmp slt i32 %t0, %t1
  ret i1 %t2
}

define linkonce_odr dso_local i32 @"?lt@?$Set@HV<lambda_2084_arg_128>@?A0x74C3D617@@@lc@@SAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v314 = alloca i32, align 4
  %v315 = alloca i32, align 4
  store i32 %a0, ptr %v314, align 4
  store i32 %a1, ptr %v315, align 4
  %t0 = load i32, ptr %v315, align 4
  %t1 = load i32, ptr %v314, align 4
  %t2 = call zeroext i1 @"lambda.33"(ptr %m0, i32 %t1, i32 %t0)
  %t3 = zext i1 %t2 to i32
  ret i32 %t3
}

$"?lt@?$Set@HV<lambda_2084_arg_128>@?A0x74C3D617@@@lc@@SAHHH@Z" = comdat any

define internal zeroext i1 @"lambda.34"(ptr %closure, double %a0, double %a1) {
L0:
  %v309 = alloca double, align 8
  %v310 = alloca double, align 8
  store double %a0, ptr %v309, align 8
  store double %a1, ptr %v310, align 8
  %t0 = load double, ptr %v309, align 8
  %t1 = load double, ptr %v310, align 8
  %t2 = fcmp olt double %t0, %t1
  ret i1 %t2
}

define linkonce_odr dso_local i32 @"?lt@?$Set@NV<lambda_2084_arg_130>@?A0x74C3D617@@@lc@@SAHNN@Z"(double %a0, double %a1) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v314 = alloca double, align 8
  %v315 = alloca double, align 8
  store double %a0, ptr %v314, align 8
  store double %a1, ptr %v315, align 8
  %t0 = load double, ptr %v315, align 8
  %t1 = load double, ptr %v314, align 8
  %t2 = call zeroext i1 @"lambda.34"(ptr %m0, double %t1, double %t0)
  %t3 = zext i1 %t2 to i32
  ret i32 %t3
}

$"?lt@?$Set@NV<lambda_2084_arg_130>@?A0x74C3D617@@@lc@@SAHNN@Z" = comdat any

define internal zeroext i1 @"lambda.35"(ptr %closure, i8 %a0, i8 %a1) {
L0:
  %v309 = alloca i8, align 1
  %v310 = alloca i8, align 1
  store i8 %a0, ptr %v309, align 1
  store i8 %a1, ptr %v310, align 1
  %t0 = load i8, ptr %v309, align 1
  %t1 = load i8, ptr %v310, align 1
  %t2 = zext i8 %t0 to i32
  %t3 = zext i8 %t1 to i32
  %t4 = icmp slt i32 %t2, %t3
  ret i1 %t4
}

define linkonce_odr dso_local i32 @"?lt@?$Set@EV<lambda_2084_arg_132>@?A0x74C3D617@@@lc@@SAHEE@Z"(i8 %a0, i8 %a1) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v314 = alloca i8, align 1
  %v315 = alloca i8, align 1
  store i8 %a0, ptr %v314, align 1
  store i8 %a1, ptr %v315, align 1
  %t0 = load i8, ptr %v315, align 1
  %t1 = load i8, ptr %v314, align 1
  %t2 = call zeroext i1 @"lambda.35"(ptr %m0, i8 %t1, i8 %t0)
  %t3 = zext i1 %t2 to i32
  ret i32 %t3
}

$"?lt@?$Set@EV<lambda_2084_arg_132>@?A0x74C3D617@@@lc@@SAHEE@Z" = comdat any

define internal zeroext i1 @"lambda.36"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v319 = alloca i32, align 4
  %v320 = alloca i32, align 4
  store i32 %a0, ptr %v319, align 4
  store i32 %a1, ptr %v320, align 4
  %t0 = load i32, ptr %v319, align 4
  %t1 = load i32, ptr %v320, align 4
  %t2 = icmp slt i32 %t0, %t1
  ret i1 %t2
}

define linkonce_odr dso_local i32 @"??$pick@HV<lambda_2139_arg_134>@?A0x74C3D617@@@lc@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v321 = alloca i32, align 4
  %v322 = alloca i32, align 4
  store i32 %a0, ptr %v321, align 4
  store i32 %a1, ptr %v322, align 4
  %t0 = load i32, ptr %v322, align 4
  %t1 = load i32, ptr %v321, align 4
  %t2 = call zeroext i1 @"lambda.36"(ptr %m0, i32 %t1, i32 %t0)
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t3
}

$"??$pick@HV<lambda_2139_arg_134>@?A0x74C3D617@@@lc@@YAHHH@Z" = comdat any

define internal zeroext i1 @"lambda.37"(ptr %closure, double %a0, double %a1) {
L0:
  %v319 = alloca double, align 8
  %v320 = alloca double, align 8
  store double %a0, ptr %v319, align 8
  store double %a1, ptr %v320, align 8
  %t0 = load double, ptr %v319, align 8
  %t1 = load double, ptr %v320, align 8
  %t2 = fcmp olt double %t0, %t1
  ret i1 %t2
}

define linkonce_odr dso_local i32 @"??$pick@NV<lambda_2139_arg_136>@?A0x74C3D617@@@lc@@YAHNN@Z"(double %a0, double %a1) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v321 = alloca double, align 8
  %v322 = alloca double, align 8
  store double %a0, ptr %v321, align 8
  store double %a1, ptr %v322, align 8
  %t0 = load double, ptr %v322, align 8
  %t1 = load double, ptr %v321, align 8
  %t2 = call zeroext i1 @"lambda.37"(ptr %m0, double %t1, double %t0)
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t3
}

$"??$pick@NV<lambda_2139_arg_136>@?A0x74C3D617@@@lc@@YAHNN@Z" = comdat any

define internal i32 @"lambda.38"(ptr %closure, i32 %a0) {
L0:
  %v353 = alloca i32, align 4
  store i32 %a0, ptr %v353, align 4
  %t0 = load i32, ptr %v353, align 4
  %t1 = load i32, ptr @"static.354.2", align 4
  %t2 = add nsw i32 %t1, %t0
  store i32 %t2, ptr @"static.354.2", align 4
  %t3 = load i32, ptr @"static.354.2", align 4
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"??$call@$2V<lambda_2621_arg>@?A0x74C3D617@@@@lc@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v259 = alloca i32, align 4
  store i32 %a0, ptr %v259, align 4
  %t0 = load i32, ptr %v259, align 4
  %t1 = call i32 @"lambda.38"(ptr @.str.22, i32 %t0)
  ret i32 %t1
}

$"??$call@$2V<lambda_2621_arg>@?A0x74C3D617@@@@lc@@YAHH@Z" = comdat any

define internal i32 @"lambda.20"(ptr %closure, i32 %a0) {
L0:
  %v92 = alloca i32, align 4
  store i32 %a0, ptr %v92, align 4
  %t0 = load i32, ptr %v92, align 4
  %t1 = trunc i64 1 to i32
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"??$call@$2V<lambda_1>@?1???$loc@D@la1@@YAHXZ@@@la1@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v25 = alloca i32, align 4
  store i32 %a0, ptr %v25, align 4
  %t0 = load i32, ptr %v25, align 4
  %t1 = call i32 @"lambda.20"(ptr @.str.23, i32 %t0)
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

$"??$call@$2V<lambda_1>@?1???$loc@D@la1@@YAHXZ@@@la1@@YAHH@Z" = comdat any

define internal i32 @"lambda.21"(ptr %closure, i32 %a0) {
L0:
  %v92 = alloca i32, align 4
  store i32 %a0, ptr %v92, align 4
  %t0 = load i32, ptr %v92, align 4
  %t1 = trunc i64 4 to i32
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"??$call@$2V<lambda_1>@?1???$loc@H@la1@@YAHXZ@@@la1@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v25 = alloca i32, align 4
  store i32 %a0, ptr %v25, align 4
  %t0 = load i32, ptr %v25, align 4
  %t1 = call i32 @"lambda.21"(ptr @.str.24, i32 %t0)
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

$"??$call@$2V<lambda_1>@?1???$loc@H@la1@@YAHXZ@@@la1@@YAHH@Z" = comdat any

define internal i32 @"lambda.39"(ptr %closure, i32 %a0) {
L0:
  %v215 = alloca i32, align 4
  store i32 %a0, ptr %v215, align 4
  %t0 = load i32, ptr %v215, align 4
  %t1 = add nsw i32 %t0, 7
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"??$callp@$1?__invoke@V<lambda_1415_arg>@?A0x74C3D617@@@@lb@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v183 = alloca i32, align 4
  store i32 %a0, ptr %v183, align 4
  %t0 = load i32, ptr %v183, align 4
  %t1 = call i32 @"lambda.39.invoke"(i32 %t0)
  ret i32 %t1
}

$"??$callp@$1?__invoke@V<lambda_1415_arg>@?A0x74C3D617@@@@lb@@YAHH@Z" = comdat any

define internal i32 @"lambda.40"(ptr %closure, i32 %a0) {
L0:
  %v268 = alloca i32, align 4
  store i32 %a0, ptr %v268, align 4
  %t0 = trunc i64 4 to i32
  %t1 = load i32, ptr %v268, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"??$call@$2V<lambda_1852_arg_86>@?A0x74C3D617@@@@lc@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v259 = alloca i32, align 4
  store i32 %a0, ptr %v259, align 4
  %t0 = load i32, ptr %v259, align 4
  %t1 = call i32 @"lambda.40"(ptr @.str.25, i32 %t0)
  ret i32 %t1
}

$"??$call@$2V<lambda_1852_arg_86>@?A0x74C3D617@@@@lc@@YAHH@Z" = comdat any

define internal i32 @"lambda.41"(ptr %closure, i8 %a0) {
L0:
  %v268 = alloca i8, align 1
  store i8 %a0, ptr %v268, align 1
  %t0 = trunc i64 1 to i32
  %t1 = load i8, ptr %v268, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"??$call@$2V<lambda_1852_arg_87>@?A0x74C3D617@@@@lc@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v259 = alloca i32, align 4
  store i32 %a0, ptr %v259, align 4
  %t0 = load i32, ptr %v259, align 4
  %t1 = trunc i32 %t0 to i8
  %t2 = call i32 @"lambda.41"(ptr @.str.26, i8 %t1)
  ret i32 %t2
}

$"??$call@$2V<lambda_1852_arg_87>@?A0x74C3D617@@@@lc@@YAHH@Z" = comdat any

define internal i32 @"lambda.42"(ptr %closure, i16 %a0) {
L0:
  %v273 = alloca i16, align 2
  store i16 %a0, ptr %v273, align 2
  %t0 = trunc i64 2 to i32
  %t1 = load i16, ptr %v273, align 2
  %t2 = sext i16 %t1 to i32
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"??$call@$1?__invoke@V<lambda_1898_arg_88>@?A0x74C3D617@@@@lc@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v259 = alloca i32, align 4
  store i32 %a0, ptr %v259, align 4
  %t0 = load i32, ptr %v259, align 4
  %t1 = trunc i32 %t0 to i16
  %t2 = call i32 @"lambda.42.invoke"(i16 %t1)
  ret i32 %t2
}

$"??$call@$1?__invoke@V<lambda_1898_arg_88>@?A0x74C3D617@@@@lc@@YAHH@Z" = comdat any

define internal i32 @"lambda.43"(ptr %closure, i8 %a0) {
L0:
  %v273 = alloca i8, align 1
  store i8 %a0, ptr %v273, align 1
  %t0 = trunc i64 1 to i32
  %t1 = load i8, ptr %v273, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"??$call@$1?__invoke@V<lambda_1898_arg_89>@?A0x74C3D617@@@@lc@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v259 = alloca i32, align 4
  store i32 %a0, ptr %v259, align 4
  %t0 = load i32, ptr %v259, align 4
  %t1 = trunc i32 %t0 to i8
  %t2 = call i32 @"lambda.43.invoke"(i8 %t1)
  ret i32 %t2
}

$"??$call@$1?__invoke@V<lambda_1898_arg_89>@?A0x74C3D617@@@@lc@@YAHH@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"??__E?$fold@$2V<lambda_422_arg>@?A0x74C3D617@@@@la1@@3HB@@YAXXZ"()
  ret void
}

@llvm.global_ctors = appending global [4 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__E?v@?$C@$2V<lambda_2212_arg>@?A0x74C3D617@@@@lc@@2HB@@YAXXZ", ptr @"?v@?$C@$2V<lambda_2212_arg>@?A0x74C3D617@@@@lc@@2HB" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?v@?$C@$1?__invoke@V<lambda_2239_arg>@?A0x74C3D617@@@@lc@@2HB@@YAXXZ", ptr @"?v@?$C@$1?__invoke@V<lambda_2239_arg>@?A0x74C3D617@@@@lc@@2HB" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?v@?$CP@$1?__invoke@V<lambda_2265_arg>@?A0x74C3D617@@@@lc@@2HB@@YAXXZ", ptr @"?v@?$CP@$1?__invoke@V<lambda_2265_arg>@?A0x74C3D617@@@@lc@@2HB" }, { i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@llvm.used = appending global [3 x ptr] [ptr @"?v@?$C@$2V<lambda_2212_arg>@?A0x74C3D617@@@@lc@@2HB", ptr @"?v@?$C@$1?__invoke@V<lambda_2239_arg>@?A0x74C3D617@@@@lc@@2HB", ptr @"?v@?$CP@$1?__invoke@V<lambda_2265_arg>@?A0x74C3D617@@@@lc@@2HB"], section "llvm.metadata"

@.str.0 = private unnamed_addr constant [1 x i8] c"\00", align 1

@.str.1 = private unnamed_addr constant [1 x i8] c"\00", align 1

@.str.2 = private unnamed_addr constant [1 x i8] c"\00", align 1

@.str.3 = private unnamed_addr constant [1 x i8] c"\00", align 1

@.str.4 = private unnamed_addr constant [1 x i8] c"\00", align 1

@.str.5 = private unnamed_addr constant [1 x i8] c"\00", align 1

@.str.6 = private unnamed_addr constant [1 x i8] c"\00", align 1

@.str.7 = private unnamed_addr constant [1 x i8] c"\00", align 1

@.str.8 = private unnamed_addr constant [1 x i8] c"\00", align 1

@.str.9 = private unnamed_addr constant [1 x i8] c"\00", align 1

@.str.10 = private unnamed_addr constant [1 x i8] c"\00", align 1

@.str.11 = private unnamed_addr constant [1 x i8] c"\00", align 1

@.str.12 = private unnamed_addr constant [1 x i8] c"\00", align 1

@.str.13 = private unnamed_addr constant [1 x i8] c"\00", align 1

@.str.14 = private unnamed_addr constant [1 x i8] c"\00", align 1

@.str.15 = private unnamed_addr constant [1 x i8] c"\00", align 1

@.str.16 = private unnamed_addr constant [4 x i8] c"\05\00\00\00", align 4

@.str.17 = private unnamed_addr constant [4 x i8] c"\06\00\00\00", align 4

@.str.18 = private unnamed_addr constant [8 x i8] c"\01\00\00\00\02\00\00\00", align 4

@.str.19 = private unnamed_addr constant [8 x i8] c"\01\00\00\00\02\00\00\00", align 4

@.str.20 = private unnamed_addr constant [8 x i8] c"\03\00\00\00\04\00\00\00", align 4

@.str.21 = private unnamed_addr constant [8 x i8] c"\03\00\00\00\04\00\00\00", align 4

@.str.22 = private unnamed_addr constant [1 x i8] c"\00", align 1

@.str.23 = private unnamed_addr constant [1 x i8] c"\00", align 1

@.str.24 = private unnamed_addr constant [1 x i8] c"\00", align 1

@.str.25 = private unnamed_addr constant [1 x i8] c"\00", align 1

@.str.26 = private unnamed_addr constant [1 x i8] c"\00", align 1

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v71 = alloca i32, align 4
  store i32 %a0, ptr %v71, align 4
  %t0 = load i32, ptr %v71, align 4
  %t1 = load i32, ptr %v71, align 4
  %t2 = mul nsw i32 %t0, %t1
  ret i32 %t2
}

define internal void @"??__E?$fold@$2V<lambda_422_arg>@?A0x74C3D617@@@@la1@@3HB@@YAXXZ"() {
L0:
  %t0 = call i32 @"lambda.0"(ptr @.str.0, i32 3)
  store i32 %t0, ptr @"??$fold@$2V<lambda_422_arg>@?A0x74C3D617@@@@la1@@3HB", align 4
  ret void
}

@"??$fold@$2V<lambda_422_arg>@?A0x74C3D617@@@@la1@@3HB" = internal global [4 x i8] zeroinitializer, align 4

@"static.85.0" = internal global i32 3, align 4

define internal i32 @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %v329 = alloca i32, align 4
  store i32 %a0, ptr %v329, align 4
  %t0 = load i32, ptr %v329, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define linkonce_odr dso_local void @"??__E?v@?$C@$2V<lambda_2212_arg>@?A0x74C3D617@@@@lc@@2HB@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"lambda.2"(ptr @.str.1, i32 3)
  store i32 %t0, ptr @"?v@?$C@$2V<lambda_2212_arg>@?A0x74C3D617@@@@lc@@2HB", align 4
  ret void
}

$"??__E?v@?$C@$2V<lambda_2212_arg>@?A0x74C3D617@@@@lc@@2HB@@YAXXZ" = comdat any

$"?v@?$C@$2V<lambda_2212_arg>@?A0x74C3D617@@@@lc@@2HB" = comdat any

@"?v@?$C@$2V<lambda_2212_arg>@?A0x74C3D617@@@@lc@@2HB" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

define internal i32 @"lambda.3.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.3"(ptr null, i32 %a0)
  ret i32 %r
}

define internal i32 @"lambda.3"(ptr %closure, i32 %a0) {
L0:
  %v331 = alloca i32, align 4
  store i32 %a0, ptr %v331, align 4
  %t0 = load i32, ptr %v331, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define linkonce_odr dso_local void @"??__E?v@?$C@$1?__invoke@V<lambda_2239_arg>@?A0x74C3D617@@@@lc@@2HB@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"lambda.3.invoke"(i32 3)
  store i32 %t0, ptr @"?v@?$C@$1?__invoke@V<lambda_2239_arg>@?A0x74C3D617@@@@lc@@2HB", align 4
  ret void
}

$"??__E?v@?$C@$1?__invoke@V<lambda_2239_arg>@?A0x74C3D617@@@@lc@@2HB@@YAXXZ" = comdat any

$"?v@?$C@$1?__invoke@V<lambda_2239_arg>@?A0x74C3D617@@@@lc@@2HB" = comdat any

@"?v@?$C@$1?__invoke@V<lambda_2239_arg>@?A0x74C3D617@@@@lc@@2HB" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

define internal i32 @"lambda.4.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.4"(ptr null, i32 %a0)
  ret i32 %r
}

define internal i32 @"lambda.4"(ptr %closure, i32 %a0) {
L0:
  %v333 = alloca i32, align 4
  store i32 %a0, ptr %v333, align 4
  %t0 = load i32, ptr %v333, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define linkonce_odr dso_local void @"??__E?v@?$CP@$1?__invoke@V<lambda_2265_arg>@?A0x74C3D617@@@@lc@@2HB@@YAXXZ"() comdat {
L0:
  %t0 = call i32 @"lambda.4.invoke"(i32 3)
  store i32 %t0, ptr @"?v@?$CP@$1?__invoke@V<lambda_2265_arg>@?A0x74C3D617@@@@lc@@2HB", align 4
  ret void
}

$"??__E?v@?$CP@$1?__invoke@V<lambda_2265_arg>@?A0x74C3D617@@@@lc@@2HB@@YAXXZ" = comdat any

$"?v@?$CP@$1?__invoke@V<lambda_2265_arg>@?A0x74C3D617@@@@lc@@2HB" = comdat any

@"?v@?$CP@$1?__invoke@V<lambda_2265_arg>@?A0x74C3D617@@@@lc@@2HB" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

define internal i32 @"lambda.5.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.5"(ptr null, i32 %a0)
  ret i32 %r
}

define internal i32 @"lambda.6.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.6"(ptr null, i32 %a0)
  ret i32 %r
}

@"static.85.1" = internal global i32 3, align 4

define internal i32 @"lambda.23.invoke"() {
L0:
  %r = call i32 @"lambda.23"(ptr null)
  ret i32 %r
}

define internal i32 @"lambda.25.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.25"(ptr null, i32 %a0)
  ret i32 %r
}

define internal i32 @"lambda.26.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.26"(ptr null, i32 %a0)
  ret i32 %r
}

define internal i32 @"lambda.27.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.27"(ptr null, i32 %a0)
  ret i32 %r
}

define internal i32 @"lambda.28.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.28"(ptr null, i32 %a0)
  ret i32 %r
}

define internal i32 @"lambda.29.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.29"(ptr null, i32 %a0)
  ret i32 %r
}

define internal i32 @"lambda.30.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.30"(ptr null, i32 %a0)
  ret i32 %r
}

define internal i32 @"lambda.31.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.31"(ptr null, i32 %a0)
  ret i32 %r
}

define internal i32 @"lambda.32.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.32"(ptr null, i32 %a0)
  ret i32 %r
}

@"static.354.2" = internal global i32 0, align 4

define internal i32 @"lambda.39.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.39"(ptr null, i32 %a0)
  ret i32 %r
}

define internal i32 @"lambda.42.invoke"(i16 %a0) {
L0:
  %r = call i32 @"lambda.42"(ptr null, i16 %a0)
  ret i32 %r
}

define internal i32 @"lambda.43.invoke"(i8 %a0) {
L0:
  %r = call i32 @"lambda.43"(ptr null, i8 %a0)
  ret i32 %r
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

