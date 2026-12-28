target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?answers@@3IA" = internal global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  call void @"?part0@@YAXXZ"()
  call void @"?part1@@YAXXZ"()
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  ret i32 %t0
}

define internal void @"?part0@@YAXXZ"() {
L0:
  %t0 = call i32 @"??$cc@$$A6AXXZ$$A6AXXZ@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t0)
  %t1 = call i32 @"??$cc@$$A6AXXZA6AXXZ@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t1)
  %t2 = call i32 @"??$cc@$$A6AXXZP6AXXZ@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t2)
  %t3 = call i32 @"??$cc@A6AXXZA6AXXZ@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t3)
  %t4 = call i32 @"??$cc@A6AXXZP6AXXZ@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t4)
  %t5 = call i32 @"??$cc@$$T$$T@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t5)
  %t6 = call i32 @"??$cc@$$TPEAH@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t6)
  %t7 = call i32 @"??$cc@$$BY02H$$BY02H@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t7)
  %t8 = call i32 @"??$cc@$$BY02HPEAH@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t8)
  %t9 = call i32 @"??$cc@$$BY02HAEAY02H@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t9)
  %t10 = call i32 @"??$cc@AEAY02HAEAY02H@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t10)
  %t11 = call i32 @"??$cc@$$BY02H$$QEAY02H@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t11)
  %t12 = call i32 @"??$cc@HX@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t12)
  %t13 = call i32 @"??$cc@XX@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t13)
  %t14 = call i32 @"??$cc@XH@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t14)
  %t15 = call i32 @"??$cc@UNC@@AEAU1@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t15)
  %t16 = call i32 @"??$cc@AEAUNC@@AEAU1@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t16)
  %t17 = call i32 @"??$cc@UNC@@AEBU1@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t17)
  %t18 = call i32 @"??$cc@AEBHU?$ET@H@@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t18)
  %t19 = call i32 @"??$cc@HU?$ET@H@@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t19)
  %t20 = call i32 @"??$cc@HUIT@@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t20)
  %t21 = call i32 @"??$cc@UFC@@H@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t21)
  %t22 = call i32 @"??$cc@UEC@@H@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t22)
  %t23 = call i32 @"??$cc@W4Eu@@H@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t23)
  %t24 = call i32 @"??$cc@PEAUSD@@PEAUS@@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t24)
  %t25 = call i32 @"??$cc@US@@USD@@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t25)
  %t26 = call i32 @"??$cc@USD@@US@@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t26)
  %t27 = call i32 @"??$cc@AEBUS@@AEAU1@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t27)
  %t28 = call i32 @"??$cc@PEQS@@HPEQSD@@H@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t28)
  %t29 = call i32 @"??$cc@PEAUIn@@PEAX@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t29)
  %t30 = call i32 @"??$cc@UEm@@U1@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t30)
  %t31 = call i32 @"??$cc@VPDt@@V1@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t31)
  %t32 = call i32 @"??$cc@HVPDt@@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t32)
  %t33 = call i32 @"??$cc@NM@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t33)
  %t34 = call i32 @"??$cc@PEAH_N@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t34)
  %t35 = call i32 @"??$dd@H@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t35)
  %t36 = call i32 @"??$dd@PEAH@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t36)
  %t37 = call i32 @"??$dd@UEm@@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t37)
  %t38 = call i32 @"??$dd@VPDt@@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t38)
  %t39 = call i32 @"??$dd@USc@@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t39)
  ret void
}

define internal void @"?part1@@YAXXZ"() {
L0:
  %t0 = call i32 @"??$dd@USi@@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t0)
  %t1 = call i32 @"??$dd@UUd@@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t1)
  %t2 = call i32 @"??$dd@UEd@@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t2)
  %t3 = call i32 @"??$dd@UEdv@@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t3)
  %t4 = call i32 @"??$dd@UDcr@@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t4)
  %t5 = call i32 @"??$dd@UMv@@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t5)
  %t6 = call i32 @"??$dd@UAb@@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t6)
  %t7 = call i32 @"??$dd@UVt@@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t7)
  %t8 = call i32 @"??$dd@UBc@@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t8)
  %t9 = call i32 @"??$dd@W4Es@@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t9)
  %t10 = call i32 @"??$dd@W4Eu@@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t10)
  %t11 = call i32 @"??$dd@PEQS@@H@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t11)
  %t12 = call i32 @"??$dd@$$T@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t12)
  %t13 = call i32 @"??$im@P8S@@EAAHXZ$$V@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t13)
  %t14 = call i32 @"??$im@P8S@@EAAHH@ZH@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t14)
  %t15 = call i32 @"??$im@P8S@@EAAHH@Z$$V@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t15)
  %t16 = call i32 @"??$im@P8S@@EBAHN@ZH@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t16)
  %t17 = call i32 @"??$im@P8S@@EGAAHXZ$$V@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t17)
  %t18 = call i32 @"??$im@P8S@@EGBAHXZ$$V@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t18)
  %t19 = call i32 @"??$im@P8S@@EGCAHXZ$$V@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t19)
  %t20 = call i32 @"??$im@P8S@@EHAAHXZ$$V@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t20)
  %t21 = call i32 @"??$im@P8S@@EHBAHXZ$$V@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t21)
  %t22 = zext i1 true to i32
  call void @"?told@@YAXH@Z"(i32 %t22)
  %t23 = zext i1 false to i32
  call void @"?told@@YAXH@Z"(i32 %t23)
  %t24 = zext i1 false to i32
  call void @"?told@@YAXH@Z"(i32 %t24)
  %t25 = zext i1 true to i32
  call void @"?told@@YAXH@Z"(i32 %t25)
  %t26 = zext i1 false to i32
  call void @"?told@@YAXH@Z"(i32 %t26)
  %t27 = zext i1 false to i32
  call void @"?told@@YAXH@Z"(i32 %t27)
  %t28 = zext i1 true to i32
  call void @"?told@@YAXH@Z"(i32 %t28)
  %t29 = zext i1 false to i32
  call void @"?told@@YAXH@Z"(i32 %t29)
  %t30 = zext i1 false to i32
  call void @"?told@@YAXH@Z"(i32 %t30)
  %t31 = zext i1 false to i32
  call void @"?told@@YAXH@Z"(i32 %t31)
  ret void
}

define linkonce_odr dso_local i32 @"??$cc@$$A6AXXZ$$A6AXXZ@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 8
  %t2 = zext i1 false to i32
  %t3 = mul nsw i32 %t2, 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 false to i32
  %t6 = mul nsw i32 %t5, 2
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 false to i32
  %t9 = add nsw i32 %t7, %t8
  %t10 = zext i1 false to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 false to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

$"??$cc@$$A6AXXZ$$A6AXXZ@@YAHXZ" = comdat any

define internal void @"?told@@YAXH@Z"(i32 %a0) {
L0:
  %v181 = alloca i32, align 4
  store i32 %a0, ptr %v181, align 4
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v181, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?answers@@3IA", align 4
  ret void
}

define linkonce_odr dso_local i32 @"??$cc@$$A6AXXZA6AXXZ@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 8
  %t2 = zext i1 true to i32
  %t3 = mul nsw i32 %t2, 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 true to i32
  %t6 = mul nsw i32 %t5, 2
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 true to i32
  %t9 = add nsw i32 %t7, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

$"??$cc@$$A6AXXZA6AXXZ@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cc@$$A6AXXZP6AXXZ@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 8
  %t2 = zext i1 true to i32
  %t3 = mul nsw i32 %t2, 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 true to i32
  %t6 = mul nsw i32 %t5, 2
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 true to i32
  %t9 = add nsw i32 %t7, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

$"??$cc@$$A6AXXZP6AXXZ@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cc@A6AXXZA6AXXZ@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 8
  %t2 = zext i1 true to i32
  %t3 = mul nsw i32 %t2, 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 true to i32
  %t6 = mul nsw i32 %t5, 2
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 true to i32
  %t9 = add nsw i32 %t7, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

$"??$cc@A6AXXZA6AXXZ@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cc@A6AXXZP6AXXZ@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 8
  %t2 = zext i1 true to i32
  %t3 = mul nsw i32 %t2, 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 true to i32
  %t6 = mul nsw i32 %t5, 2
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 true to i32
  %t9 = add nsw i32 %t7, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

$"??$cc@A6AXXZP6AXXZ@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cc@$$T$$T@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 8
  %t2 = zext i1 true to i32
  %t3 = mul nsw i32 %t2, 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 true to i32
  %t6 = mul nsw i32 %t5, 2
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 true to i32
  %t9 = add nsw i32 %t7, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

$"??$cc@$$T$$T@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cc@$$TPEAH@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 8
  %t2 = zext i1 true to i32
  %t3 = mul nsw i32 %t2, 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 true to i32
  %t6 = mul nsw i32 %t5, 2
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 true to i32
  %t9 = add nsw i32 %t7, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

$"??$cc@$$TPEAH@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cc@$$BY02H$$BY02H@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 8
  %t2 = zext i1 false to i32
  %t3 = mul nsw i32 %t2, 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 false to i32
  %t6 = mul nsw i32 %t5, 2
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 false to i32
  %t9 = add nsw i32 %t7, %t8
  %t10 = zext i1 false to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 false to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

$"??$cc@$$BY02H$$BY02H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cc@$$BY02HPEAH@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 8
  %t2 = zext i1 false to i32
  %t3 = mul nsw i32 %t2, 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 true to i32
  %t6 = mul nsw i32 %t5, 2
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 false to i32
  %t9 = add nsw i32 %t7, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

$"??$cc@$$BY02HPEAH@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cc@$$BY02HAEAY02H@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 8
  %t2 = zext i1 false to i32
  %t3 = mul nsw i32 %t2, 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 false to i32
  %t6 = mul nsw i32 %t5, 2
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 false to i32
  %t9 = add nsw i32 %t7, %t8
  %t10 = zext i1 false to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 false to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

$"??$cc@$$BY02HAEAY02H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cc@AEAY02HAEAY02H@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 8
  %t2 = zext i1 true to i32
  %t3 = mul nsw i32 %t2, 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 true to i32
  %t6 = mul nsw i32 %t5, 2
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 true to i32
  %t9 = add nsw i32 %t7, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

$"??$cc@AEAY02HAEAY02H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cc@$$BY02H$$QEAY02H@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 8
  %t2 = zext i1 false to i32
  %t3 = mul nsw i32 %t2, 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 true to i32
  %t6 = mul nsw i32 %t5, 2
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 false to i32
  %t9 = add nsw i32 %t7, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

$"??$cc@$$BY02H$$QEAY02H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cc@HX@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 8
  %t2 = zext i1 false to i32
  %t3 = mul nsw i32 %t2, 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 false to i32
  %t6 = mul nsw i32 %t5, 2
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 false to i32
  %t9 = add nsw i32 %t7, %t8
  %t10 = zext i1 false to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

$"??$cc@HX@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cc@XX@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 8
  %t2 = zext i1 false to i32
  %t3 = mul nsw i32 %t2, 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 false to i32
  %t6 = mul nsw i32 %t5, 2
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 false to i32
  %t9 = add nsw i32 %t7, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 false to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

$"??$cc@XX@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cc@XH@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 8
  %t2 = zext i1 false to i32
  %t3 = mul nsw i32 %t2, 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 false to i32
  %t6 = mul nsw i32 %t5, 2
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 false to i32
  %t9 = add nsw i32 %t7, %t8
  %t10 = zext i1 false to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 false to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

$"??$cc@XH@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cc@UNC@@AEAU1@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 8
  %t2 = zext i1 false to i32
  %t3 = mul nsw i32 %t2, 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 false to i32
  %t6 = mul nsw i32 %t5, 2
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 false to i32
  %t9 = add nsw i32 %t7, %t8
  %t10 = zext i1 false to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 false to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

$"??$cc@UNC@@AEAU1@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cc@AEAUNC@@AEAU1@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 8
  %t2 = zext i1 true to i32
  %t3 = mul nsw i32 %t2, 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 true to i32
  %t6 = mul nsw i32 %t5, 2
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 true to i32
  %t9 = add nsw i32 %t7, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

$"??$cc@AEAUNC@@AEAU1@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cc@UNC@@AEBU1@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 8
  %t2 = zext i1 true to i32
  %t3 = mul nsw i32 %t2, 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 true to i32
  %t6 = mul nsw i32 %t5, 2
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 true to i32
  %t9 = add nsw i32 %t7, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

$"??$cc@UNC@@AEBU1@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cc@AEBHU?$ET@H@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 8
  %t2 = zext i1 false to i32
  %t3 = mul nsw i32 %t2, 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 false to i32
  %t6 = mul nsw i32 %t5, 2
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 false to i32
  %t9 = add nsw i32 %t7, %t8
  %t10 = zext i1 false to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

$"??$cc@AEBHU?$ET@H@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cc@HU?$ET@H@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 8
  %t2 = zext i1 false to i32
  %t3 = mul nsw i32 %t2, 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 false to i32
  %t6 = mul nsw i32 %t5, 2
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 false to i32
  %t9 = add nsw i32 %t7, %t8
  %t10 = zext i1 false to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

$"??$cc@HU?$ET@H@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cc@HUIT@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 8
  %t2 = zext i1 true to i32
  %t3 = mul nsw i32 %t2, 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 true to i32
  %t6 = mul nsw i32 %t5, 2
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 true to i32
  %t9 = add nsw i32 %t7, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

$"??$cc@HUIT@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cc@UFC@@H@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 8
  %t2 = zext i1 false to i32
  %t3 = mul nsw i32 %t2, 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 true to i32
  %t6 = mul nsw i32 %t5, 2
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 false to i32
  %t9 = add nsw i32 %t7, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

$"??$cc@UFC@@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cc@UEC@@H@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 8
  %t2 = zext i1 false to i32
  %t3 = mul nsw i32 %t2, 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 false to i32
  %t6 = mul nsw i32 %t5, 2
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 false to i32
  %t9 = add nsw i32 %t7, %t8
  %t10 = zext i1 false to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

$"??$cc@UEC@@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cc@W4Eu@@H@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 8
  %t2 = zext i1 true to i32
  %t3 = mul nsw i32 %t2, 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 true to i32
  %t6 = mul nsw i32 %t5, 2
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 true to i32
  %t9 = add nsw i32 %t7, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

$"??$cc@W4Eu@@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cc@PEAUSD@@PEAUS@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 8
  %t2 = zext i1 true to i32
  %t3 = mul nsw i32 %t2, 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 true to i32
  %t6 = mul nsw i32 %t5, 2
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 true to i32
  %t9 = add nsw i32 %t7, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

$"??$cc@PEAUSD@@PEAUS@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cc@US@@USD@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 8
  %t2 = zext i1 false to i32
  %t3 = mul nsw i32 %t2, 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 false to i32
  %t6 = mul nsw i32 %t5, 2
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 false to i32
  %t9 = add nsw i32 %t7, %t8
  %t10 = zext i1 false to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

$"??$cc@US@@USD@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cc@USD@@US@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 8
  %t2 = zext i1 true to i32
  %t3 = mul nsw i32 %t2, 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 true to i32
  %t6 = mul nsw i32 %t5, 2
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 true to i32
  %t9 = add nsw i32 %t7, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

$"??$cc@USD@@US@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cc@AEBUS@@AEAU1@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 8
  %t2 = zext i1 false to i32
  %t3 = mul nsw i32 %t2, 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 false to i32
  %t6 = mul nsw i32 %t5, 2
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 false to i32
  %t9 = add nsw i32 %t7, %t8
  %t10 = zext i1 false to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 false to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

$"??$cc@AEBUS@@AEAU1@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cc@PEQS@@HPEQSD@@H@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 8
  %t2 = zext i1 true to i32
  %t3 = mul nsw i32 %t2, 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 true to i32
  %t6 = mul nsw i32 %t5, 2
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 true to i32
  %t9 = add nsw i32 %t7, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

$"??$cc@PEQS@@HPEQSD@@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cc@PEAUIn@@PEAX@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 8
  %t2 = zext i1 true to i32
  %t3 = mul nsw i32 %t2, 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 true to i32
  %t6 = mul nsw i32 %t5, 2
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 true to i32
  %t9 = add nsw i32 %t7, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

$"??$cc@PEAUIn@@PEAX@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cc@UEm@@U1@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 8
  %t2 = zext i1 true to i32
  %t3 = mul nsw i32 %t2, 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 true to i32
  %t6 = mul nsw i32 %t5, 2
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 true to i32
  %t9 = add nsw i32 %t7, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

$"??$cc@UEm@@U1@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cc@VPDt@@V1@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 8
  %t2 = zext i1 false to i32
  %t3 = mul nsw i32 %t2, 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 false to i32
  %t6 = mul nsw i32 %t5, 2
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 false to i32
  %t9 = add nsw i32 %t7, %t8
  %t10 = zext i1 false to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 false to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

$"??$cc@VPDt@@V1@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cc@HVPDt@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 8
  %t2 = zext i1 false to i32
  %t3 = mul nsw i32 %t2, 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 false to i32
  %t6 = mul nsw i32 %t5, 2
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 false to i32
  %t9 = add nsw i32 %t7, %t8
  %t10 = zext i1 false to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 false to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

$"??$cc@HVPDt@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cc@NM@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 8
  %t2 = zext i1 true to i32
  %t3 = mul nsw i32 %t2, 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 true to i32
  %t6 = mul nsw i32 %t5, 2
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 true to i32
  %t9 = add nsw i32 %t7, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

$"??$cc@NM@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cc@PEAH_N@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 8
  %t2 = zext i1 true to i32
  %t3 = mul nsw i32 %t2, 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 true to i32
  %t6 = mul nsw i32 %t5, 2
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 true to i32
  %t9 = add nsw i32 %t7, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

$"??$cc@PEAH_N@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$dd@H@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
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
  %t25 = zext i1 true to i32
  %t26 = mul nsw i32 512, %t25
  %t27 = add nsw i32 %t24, %t26
  %t28 = zext i1 false to i32
  %t29 = mul nsw i32 1024, %t28
  %t30 = add nsw i32 %t27, %t29
  ret i32 %t30
}

$"??$dd@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$dd@PEAH@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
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
  %t25 = zext i1 true to i32
  %t26 = mul nsw i32 512, %t25
  %t27 = add nsw i32 %t24, %t26
  %t28 = zext i1 false to i32
  %t29 = mul nsw i32 1024, %t28
  %t30 = add nsw i32 %t27, %t29
  ret i32 %t30
}

$"??$dd@PEAH@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$dd@UEm@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 true to i32
  %t20 = mul nsw i32 128, %t19
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 true to i32
  %t23 = mul nsw i32 256, %t22
  %t24 = add nsw i32 %t21, %t23
  %t25 = zext i1 true to i32
  %t26 = mul nsw i32 512, %t25
  %t27 = add nsw i32 %t24, %t26
  %t28 = zext i1 true to i32
  %t29 = mul nsw i32 1024, %t28
  %t30 = add nsw i32 %t27, %t29
  ret i32 %t30
}

$"??$dd@UEm@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$dd@VPDt@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 false to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 false to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 true to i32
  %t20 = mul nsw i32 128, %t19
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 false to i32
  %t23 = mul nsw i32 256, %t22
  %t24 = add nsw i32 %t21, %t23
  %t25 = zext i1 true to i32
  %t26 = mul nsw i32 512, %t25
  %t27 = add nsw i32 %t24, %t26
  %t28 = zext i1 true to i32
  %t29 = mul nsw i32 1024, %t28
  %t30 = add nsw i32 %t27, %t29
  ret i32 %t30
}

$"??$dd@VPDt@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$dd@USc@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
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
  %t25 = zext i1 true to i32
  %t26 = mul nsw i32 512, %t25
  %t27 = add nsw i32 %t24, %t26
  %t28 = zext i1 false to i32
  %t29 = mul nsw i32 1024, %t28
  %t30 = add nsw i32 %t27, %t29
  ret i32 %t30
}

$"??$dd@USc@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$dd@USi@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 true to i32
  %t20 = mul nsw i32 128, %t19
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 true to i32
  %t23 = mul nsw i32 256, %t22
  %t24 = add nsw i32 %t21, %t23
  %t25 = zext i1 true to i32
  %t26 = mul nsw i32 512, %t25
  %t27 = add nsw i32 %t24, %t26
  %t28 = zext i1 true to i32
  %t29 = mul nsw i32 1024, %t28
  %t30 = add nsw i32 %t27, %t29
  ret i32 %t30
}

$"??$dd@USi@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$dd@UUd@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 true to i32
  %t20 = mul nsw i32 128, %t19
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 true to i32
  %t23 = mul nsw i32 256, %t22
  %t24 = add nsw i32 %t21, %t23
  %t25 = zext i1 true to i32
  %t26 = mul nsw i32 512, %t25
  %t27 = add nsw i32 %t24, %t26
  %t28 = zext i1 true to i32
  %t29 = mul nsw i32 1024, %t28
  %t30 = add nsw i32 %t27, %t29
  ret i32 %t30
}

$"??$dd@UUd@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$dd@UEd@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 true to i32
  %t20 = mul nsw i32 128, %t19
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 true to i32
  %t23 = mul nsw i32 256, %t22
  %t24 = add nsw i32 %t21, %t23
  %t25 = zext i1 true to i32
  %t26 = mul nsw i32 512, %t25
  %t27 = add nsw i32 %t24, %t26
  %t28 = zext i1 true to i32
  %t29 = mul nsw i32 1024, %t28
  %t30 = add nsw i32 %t27, %t29
  ret i32 %t30
}

$"??$dd@UEd@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$dd@UEdv@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 true to i32
  %t20 = mul nsw i32 128, %t19
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 true to i32
  %t23 = mul nsw i32 256, %t22
  %t24 = add nsw i32 %t21, %t23
  %t25 = zext i1 true to i32
  %t26 = mul nsw i32 512, %t25
  %t27 = add nsw i32 %t24, %t26
  %t28 = zext i1 true to i32
  %t29 = mul nsw i32 1024, %t28
  %t30 = add nsw i32 %t27, %t29
  ret i32 %t30
}

$"??$dd@UEdv@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$dd@UDcr@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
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
  %t19 = zext i1 false to i32
  %t20 = mul nsw i32 128, %t19
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 false to i32
  %t23 = mul nsw i32 256, %t22
  %t24 = add nsw i32 %t21, %t23
  %t25 = zext i1 false to i32
  %t26 = mul nsw i32 512, %t25
  %t27 = add nsw i32 %t24, %t26
  %t28 = zext i1 false to i32
  %t29 = mul nsw i32 1024, %t28
  %t30 = add nsw i32 %t27, %t29
  ret i32 %t30
}

$"??$dd@UDcr@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$dd@UMv@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 true to i32
  %t20 = mul nsw i32 128, %t19
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 true to i32
  %t23 = mul nsw i32 256, %t22
  %t24 = add nsw i32 %t21, %t23
  %t25 = zext i1 true to i32
  %t26 = mul nsw i32 512, %t25
  %t27 = add nsw i32 %t24, %t26
  %t28 = zext i1 true to i32
  %t29 = mul nsw i32 1024, %t28
  %t30 = add nsw i32 %t27, %t29
  ret i32 %t30
}

$"??$dd@UMv@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$dd@UAb@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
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
  %t19 = zext i1 false to i32
  %t20 = mul nsw i32 128, %t19
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 false to i32
  %t23 = mul nsw i32 256, %t22
  %t24 = add nsw i32 %t21, %t23
  %t25 = zext i1 false to i32
  %t26 = mul nsw i32 512, %t25
  %t27 = add nsw i32 %t24, %t26
  %t28 = zext i1 false to i32
  %t29 = mul nsw i32 1024, %t28
  %t30 = add nsw i32 %t27, %t29
  ret i32 %t30
}

$"??$dd@UAb@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$dd@UVt@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 true to i32
  %t20 = mul nsw i32 128, %t19
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 true to i32
  %t23 = mul nsw i32 256, %t22
  %t24 = add nsw i32 %t21, %t23
  %t25 = zext i1 true to i32
  %t26 = mul nsw i32 512, %t25
  %t27 = add nsw i32 %t24, %t26
  %t28 = zext i1 true to i32
  %t29 = mul nsw i32 1024, %t28
  %t30 = add nsw i32 %t27, %t29
  ret i32 %t30
}

$"??$dd@UVt@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$dd@UBc@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 true to i32
  %t20 = mul nsw i32 128, %t19
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 true to i32
  %t23 = mul nsw i32 256, %t22
  %t24 = add nsw i32 %t21, %t23
  %t25 = zext i1 true to i32
  %t26 = mul nsw i32 512, %t25
  %t27 = add nsw i32 %t24, %t26
  %t28 = zext i1 true to i32
  %t29 = mul nsw i32 1024, %t28
  %t30 = add nsw i32 %t27, %t29
  ret i32 %t30
}

$"??$dd@UBc@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$dd@W4Es@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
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
  %t25 = zext i1 true to i32
  %t26 = mul nsw i32 512, %t25
  %t27 = add nsw i32 %t24, %t26
  %t28 = zext i1 false to i32
  %t29 = mul nsw i32 1024, %t28
  %t30 = add nsw i32 %t27, %t29
  ret i32 %t30
}

$"??$dd@W4Es@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$dd@W4Eu@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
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
  %t25 = zext i1 true to i32
  %t26 = mul nsw i32 512, %t25
  %t27 = add nsw i32 %t24, %t26
  %t28 = zext i1 false to i32
  %t29 = mul nsw i32 1024, %t28
  %t30 = add nsw i32 %t27, %t29
  ret i32 %t30
}

$"??$dd@W4Eu@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$dd@PEQS@@H@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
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
  %t25 = zext i1 true to i32
  %t26 = mul nsw i32 512, %t25
  %t27 = add nsw i32 %t24, %t26
  %t28 = zext i1 false to i32
  %t29 = mul nsw i32 1024, %t28
  %t30 = add nsw i32 %t27, %t29
  ret i32 %t30
}

$"??$dd@PEQS@@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$dd@$$T@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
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
  %t25 = zext i1 true to i32
  %t26 = mul nsw i32 512, %t25
  %t27 = add nsw i32 %t24, %t26
  %t28 = zext i1 false to i32
  %t29 = mul nsw i32 1024, %t28
  %t30 = add nsw i32 %t27, %t29
  ret i32 %t30
}

$"??$dd@$$T@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$im@P8S@@EAAHXZ$$V@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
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
  %t25 = zext i1 true to i32
  %t26 = mul nsw i32 512, %t25
  %t27 = add nsw i32 %t24, %t26
  %t28 = zext i1 false to i32
  %t29 = mul nsw i32 1024, %t28
  %t30 = add nsw i32 %t27, %t29
  %t31 = zext i1 false to i32
  %t32 = mul nsw i32 2048, %t31
  %t33 = add nsw i32 %t30, %t32
  %t34 = zext i1 false to i32
  %t35 = mul nsw i32 4096, %t34
  %t36 = add nsw i32 %t33, %t35
  %t37 = zext i1 true to i32
  %t38 = mul nsw i32 8192, %t37
  %t39 = add nsw i32 %t36, %t38
  %t40 = zext i1 false to i32
  %t41 = mul nsw i32 16384, %t40
  %t42 = add nsw i32 %t39, %t41
  %t43 = zext i1 false to i32
  %t44 = mul nsw i32 32768, %t43
  %t45 = add nsw i32 %t42, %t44
  %t46 = zext i1 false to i32
  %t47 = mul nsw i32 65536, %t46
  %t48 = add nsw i32 %t45, %t47
  %t49 = zext i1 false to i32
  %t50 = mul nsw i32 131072, %t49
  %t51 = add nsw i32 %t48, %t50
  ret i32 %t51
}

$"??$im@P8S@@EAAHXZ$$V@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$im@P8S@@EAAHH@ZH@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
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
  %t25 = zext i1 true to i32
  %t26 = mul nsw i32 512, %t25
  %t27 = add nsw i32 %t24, %t26
  %t28 = zext i1 false to i32
  %t29 = mul nsw i32 1024, %t28
  %t30 = add nsw i32 %t27, %t29
  %t31 = zext i1 false to i32
  %t32 = mul nsw i32 2048, %t31
  %t33 = add nsw i32 %t30, %t32
  %t34 = zext i1 false to i32
  %t35 = mul nsw i32 4096, %t34
  %t36 = add nsw i32 %t33, %t35
  %t37 = zext i1 true to i32
  %t38 = mul nsw i32 8192, %t37
  %t39 = add nsw i32 %t36, %t38
  %t40 = zext i1 false to i32
  %t41 = mul nsw i32 16384, %t40
  %t42 = add nsw i32 %t39, %t41
  %t43 = zext i1 false to i32
  %t44 = mul nsw i32 32768, %t43
  %t45 = add nsw i32 %t42, %t44
  %t46 = zext i1 false to i32
  %t47 = mul nsw i32 65536, %t46
  %t48 = add nsw i32 %t45, %t47
  %t49 = zext i1 false to i32
  %t50 = mul nsw i32 131072, %t49
  %t51 = add nsw i32 %t48, %t50
  ret i32 %t51
}

$"??$im@P8S@@EAAHH@ZH@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$im@P8S@@EAAHH@Z$$V@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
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
  %t19 = zext i1 false to i32
  %t20 = mul nsw i32 128, %t19
  %t21 = add nsw i32 %t18, %t20
  %t22 = zext i1 false to i32
  %t23 = mul nsw i32 256, %t22
  %t24 = add nsw i32 %t21, %t23
  %t25 = zext i1 false to i32
  %t26 = mul nsw i32 512, %t25
  %t27 = add nsw i32 %t24, %t26
  %t28 = zext i1 false to i32
  %t29 = mul nsw i32 1024, %t28
  %t30 = add nsw i32 %t27, %t29
  %t31 = zext i1 false to i32
  %t32 = mul nsw i32 2048, %t31
  %t33 = add nsw i32 %t30, %t32
  %t34 = zext i1 false to i32
  %t35 = mul nsw i32 4096, %t34
  %t36 = add nsw i32 %t33, %t35
  %t37 = zext i1 false to i32
  %t38 = mul nsw i32 8192, %t37
  %t39 = add nsw i32 %t36, %t38
  %t40 = zext i1 false to i32
  %t41 = mul nsw i32 16384, %t40
  %t42 = add nsw i32 %t39, %t41
  %t43 = zext i1 false to i32
  %t44 = mul nsw i32 32768, %t43
  %t45 = add nsw i32 %t42, %t44
  %t46 = zext i1 false to i32
  %t47 = mul nsw i32 65536, %t46
  %t48 = add nsw i32 %t45, %t47
  %t49 = zext i1 false to i32
  %t50 = mul nsw i32 131072, %t49
  %t51 = add nsw i32 %t48, %t50
  ret i32 %t51
}

$"??$im@P8S@@EAAHH@Z$$V@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$im@P8S@@EBAHN@ZH@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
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
  %t25 = zext i1 true to i32
  %t26 = mul nsw i32 512, %t25
  %t27 = add nsw i32 %t24, %t26
  %t28 = zext i1 false to i32
  %t29 = mul nsw i32 1024, %t28
  %t30 = add nsw i32 %t27, %t29
  %t31 = zext i1 false to i32
  %t32 = mul nsw i32 2048, %t31
  %t33 = add nsw i32 %t30, %t32
  %t34 = zext i1 false to i32
  %t35 = mul nsw i32 4096, %t34
  %t36 = add nsw i32 %t33, %t35
  %t37 = zext i1 true to i32
  %t38 = mul nsw i32 8192, %t37
  %t39 = add nsw i32 %t36, %t38
  %t40 = zext i1 false to i32
  %t41 = mul nsw i32 16384, %t40
  %t42 = add nsw i32 %t39, %t41
  %t43 = zext i1 true to i32
  %t44 = mul nsw i32 32768, %t43
  %t45 = add nsw i32 %t42, %t44
  %t46 = zext i1 false to i32
  %t47 = mul nsw i32 65536, %t46
  %t48 = add nsw i32 %t45, %t47
  %t49 = zext i1 false to i32
  %t50 = mul nsw i32 131072, %t49
  %t51 = add nsw i32 %t48, %t50
  ret i32 %t51
}

$"??$im@P8S@@EBAHN@ZH@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$im@P8S@@EGAAHXZ$$V@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 false to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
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
  %t22 = zext i1 false to i32
  %t23 = mul nsw i32 256, %t22
  %t24 = add nsw i32 %t21, %t23
  %t25 = zext i1 true to i32
  %t26 = mul nsw i32 512, %t25
  %t27 = add nsw i32 %t24, %t26
  %t28 = zext i1 false to i32
  %t29 = mul nsw i32 1024, %t28
  %t30 = add nsw i32 %t27, %t29
  %t31 = zext i1 false to i32
  %t32 = mul nsw i32 2048, %t31
  %t33 = add nsw i32 %t30, %t32
  %t34 = zext i1 false to i32
  %t35 = mul nsw i32 4096, %t34
  %t36 = add nsw i32 %t33, %t35
  %t37 = zext i1 true to i32
  %t38 = mul nsw i32 8192, %t37
  %t39 = add nsw i32 %t36, %t38
  %t40 = zext i1 false to i32
  %t41 = mul nsw i32 16384, %t40
  %t42 = add nsw i32 %t39, %t41
  %t43 = zext i1 false to i32
  %t44 = mul nsw i32 32768, %t43
  %t45 = add nsw i32 %t42, %t44
  %t46 = zext i1 false to i32
  %t47 = mul nsw i32 65536, %t46
  %t48 = add nsw i32 %t45, %t47
  %t49 = zext i1 false to i32
  %t50 = mul nsw i32 131072, %t49
  %t51 = add nsw i32 %t48, %t50
  ret i32 %t51
}

$"??$im@P8S@@EGAAHXZ$$V@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$im@P8S@@EGBAHXZ$$V@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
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
  %t25 = zext i1 true to i32
  %t26 = mul nsw i32 512, %t25
  %t27 = add nsw i32 %t24, %t26
  %t28 = zext i1 false to i32
  %t29 = mul nsw i32 1024, %t28
  %t30 = add nsw i32 %t27, %t29
  %t31 = zext i1 false to i32
  %t32 = mul nsw i32 2048, %t31
  %t33 = add nsw i32 %t30, %t32
  %t34 = zext i1 false to i32
  %t35 = mul nsw i32 4096, %t34
  %t36 = add nsw i32 %t33, %t35
  %t37 = zext i1 true to i32
  %t38 = mul nsw i32 8192, %t37
  %t39 = add nsw i32 %t36, %t38
  %t40 = zext i1 false to i32
  %t41 = mul nsw i32 16384, %t40
  %t42 = add nsw i32 %t39, %t41
  %t43 = zext i1 true to i32
  %t44 = mul nsw i32 32768, %t43
  %t45 = add nsw i32 %t42, %t44
  %t46 = zext i1 false to i32
  %t47 = mul nsw i32 65536, %t46
  %t48 = add nsw i32 %t45, %t47
  %t49 = zext i1 false to i32
  %t50 = mul nsw i32 131072, %t49
  %t51 = add nsw i32 %t48, %t50
  ret i32 %t51
}

$"??$im@P8S@@EGBAHXZ$$V@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$im@P8S@@EGCAHXZ$$V@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 false to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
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
  %t22 = zext i1 false to i32
  %t23 = mul nsw i32 256, %t22
  %t24 = add nsw i32 %t21, %t23
  %t25 = zext i1 true to i32
  %t26 = mul nsw i32 512, %t25
  %t27 = add nsw i32 %t24, %t26
  %t28 = zext i1 false to i32
  %t29 = mul nsw i32 1024, %t28
  %t30 = add nsw i32 %t27, %t29
  %t31 = zext i1 false to i32
  %t32 = mul nsw i32 2048, %t31
  %t33 = add nsw i32 %t30, %t32
  %t34 = zext i1 false to i32
  %t35 = mul nsw i32 4096, %t34
  %t36 = add nsw i32 %t33, %t35
  %t37 = zext i1 true to i32
  %t38 = mul nsw i32 8192, %t37
  %t39 = add nsw i32 %t36, %t38
  %t40 = zext i1 false to i32
  %t41 = mul nsw i32 16384, %t40
  %t42 = add nsw i32 %t39, %t41
  %t43 = zext i1 false to i32
  %t44 = mul nsw i32 32768, %t43
  %t45 = add nsw i32 %t42, %t44
  %t46 = zext i1 false to i32
  %t47 = mul nsw i32 65536, %t46
  %t48 = add nsw i32 %t45, %t47
  %t49 = zext i1 true to i32
  %t50 = mul nsw i32 131072, %t49
  %t51 = add nsw i32 %t48, %t50
  ret i32 %t51
}

$"??$im@P8S@@EGCAHXZ$$V@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$im@P8S@@EHAAHXZ$$V@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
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
  %t19 = zext i1 false to i32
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
  %t31 = zext i1 false to i32
  %t32 = mul nsw i32 2048, %t31
  %t33 = add nsw i32 %t30, %t32
  %t34 = zext i1 false to i32
  %t35 = mul nsw i32 4096, %t34
  %t36 = add nsw i32 %t33, %t35
  %t37 = zext i1 false to i32
  %t38 = mul nsw i32 8192, %t37
  %t39 = add nsw i32 %t36, %t38
  %t40 = zext i1 false to i32
  %t41 = mul nsw i32 16384, %t40
  %t42 = add nsw i32 %t39, %t41
  %t43 = zext i1 false to i32
  %t44 = mul nsw i32 32768, %t43
  %t45 = add nsw i32 %t42, %t44
  %t46 = zext i1 false to i32
  %t47 = mul nsw i32 65536, %t46
  %t48 = add nsw i32 %t45, %t47
  %t49 = zext i1 false to i32
  %t50 = mul nsw i32 131072, %t49
  %t51 = add nsw i32 %t48, %t50
  ret i32 %t51
}

$"??$im@P8S@@EHAAHXZ$$V@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$im@P8S@@EHBAHXZ$$V@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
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
  %t19 = zext i1 false to i32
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
  %t31 = zext i1 false to i32
  %t32 = mul nsw i32 2048, %t31
  %t33 = add nsw i32 %t30, %t32
  %t34 = zext i1 false to i32
  %t35 = mul nsw i32 4096, %t34
  %t36 = add nsw i32 %t33, %t35
  %t37 = zext i1 false to i32
  %t38 = mul nsw i32 8192, %t37
  %t39 = add nsw i32 %t36, %t38
  %t40 = zext i1 false to i32
  %t41 = mul nsw i32 16384, %t40
  %t42 = add nsw i32 %t39, %t41
  %t43 = zext i1 false to i32
  %t44 = mul nsw i32 32768, %t43
  %t45 = add nsw i32 %t42, %t44
  %t46 = zext i1 false to i32
  %t47 = mul nsw i32 65536, %t46
  %t48 = add nsw i32 %t45, %t47
  %t49 = zext i1 false to i32
  %t50 = mul nsw i32 131072, %t49
  %t51 = add nsw i32 %t48, %t50
  ret i32 %t51
}

$"??$im@P8S@@EHBAHXZ$$V@@YAHXZ" = comdat any

