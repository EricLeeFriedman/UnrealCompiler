target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?answers@@3IA" = internal global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  call void @"?part0@@YAXXZ"()
  call void @"?part1@@YAXXZ"()
  call void @"?part2@@YAXXZ"()
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  ret i32 %t0
}

define internal void @"?part0@@YAXXZ"() {
L0:
  %t0 = zext i1 true to i32
  call void @"?told@@YAXH@Z"(i32 %t0)
  %t1 = zext i1 true to i32
  call void @"?told@@YAXH@Z"(i32 %t1)
  %t2 = zext i1 true to i32
  call void @"?told@@YAXH@Z"(i32 %t2)
  %t3 = zext i1 true to i32
  call void @"?told@@YAXH@Z"(i32 %t3)
  %t4 = zext i1 true to i32
  call void @"?told@@YAXH@Z"(i32 %t4)
  %t5 = zext i1 true to i32
  call void @"?told@@YAXH@Z"(i32 %t5)
  %t6 = zext i1 true to i32
  call void @"?told@@YAXH@Z"(i32 %t6)
  %t7 = zext i1 true to i32
  call void @"?told@@YAXH@Z"(i32 %t7)
  %t8 = zext i1 true to i32
  call void @"?told@@YAXH@Z"(i32 %t8)
  %t9 = zext i1 true to i32
  call void @"?told@@YAXH@Z"(i32 %t9)
  %t10 = call i32 @"??$cc@$$A6AXXZA6AXXZ@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t10)
  %t11 = call i32 @"??$cc@A6AXXZA6AXXZ@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t11)
  %t12 = call i32 @"??$cc@$$T$$T@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t12)
  %t13 = call i32 @"??$cc@$$A6AXXZP6AXXZ@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t13)
  %t14 = call i32 @"??$cc@A6AXXZP6AXXZ@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t14)
  %t15 = call i32 @"??$cc@$$A6AXXZ$$A6AXXZ@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t15)
  %t16 = call i32 @"??$cc@A6AXXZ$$Q6AXXZ@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t16)
  %t17 = call i32 @"??$cc@AEAVNCq@@V1@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t17)
  %t18 = call i32 @"??$cc@VNCq@@V1@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t18)
  %t19 = call i32 @"??$cc@AEBVNCq@@V1@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t19)
  %t20 = call i32 @"??$cc@AEAVNCr@@V1@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t20)
  %t21 = call i32 @"??$cc@AEBVNCr@@V1@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t21)
  %t22 = call i32 @"??$cc@VNCr@@V1@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t22)
  %t23 = call i32 @"??$cc@AEAUNCs@@U1@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t23)
  %t24 = call i32 @"??$cc@AEAUNCt@@U1@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t24)
  %t25 = call i32 @"??$cc@UNCt@@U1@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t25)
  %t26 = call i32 @"??$cc@$$CBUNCt@@U1@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t26)
  %t27 = call i32 @"??$cc@UNCu@@U1@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t27)
  %t28 = call i32 @"??$ct@VNCq@@AEAV1@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t28)
  %t29 = call i32 @"??$ct@VNCr@@AEAV1@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t29)
  %t30 = call i32 @"??$ct@VNCr@@V1@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t30)
  %t31 = call i32 @"??$ct@UNCu@@AEBU1@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t31)
  %t32 = call i32 @"??$ct@UNCt@@U1@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t32)
  %t33 = call i32 @"??$ct@AEBHU?$ET@H@@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t33)
  %t34 = call i32 @"??$ct@AEAHU?$ET@H@@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t34)
  %t35 = call i32 @"??$ct@$$QEAHU?$ET@H@@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t35)
  %t36 = call i32 @"??$ct@HU?$ET@H@@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t36)
  %t37 = call i32 @"??$ct@AEBHUER@@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t37)
  %t38 = call i32 @"??$ct@AEAHUER@@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t38)
  %t39 = call i32 @"??$ct@AEAHAEAUER@@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t39)
  ret void
}

define internal void @"?part1@@YAXXZ"() {
L0:
  %t0 = call i32 @"??$ct@$$QEAHUER@@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t0)
  %t1 = call i32 @"??$ct@AEBHUECR@@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t1)
  %t2 = call i32 @"??$ct@AEAHUECR@@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t2)
  %t3 = call i32 @"??$ct@AEBNU?$ET@H@@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t3)
  %t4 = call i32 @"??$ct@AEBHUIT@@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t4)
  %t5 = call i32 @"??$ct@AEBNUIT@@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t5)
  %t6 = call i32 @"??$ct@$$QEAHUEX@@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t6)
  %t7 = call i32 @"??$ct@AEBHUEX@@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t7)
  %t8 = call i32 @"??$ct@$$QEAHUECR@@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t8)
  %t9 = call i32 @"??$ass@Una@@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t9)
  %t10 = call i32 @"??$ass@Upa@@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t10)
  %t11 = call i32 @"??$ass@Uim@@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t11)
  %t12 = call i32 @"??$ass@Uok@@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t12)
  %t13 = call i32 @"??$ass@Ura@@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t13)
  %t14 = call i32 @"??$ass@Uka@@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t14)
  %t15 = call i32 @"??$ass@Uma@@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t15)
  %t16 = call i32 @"??$ass@H@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t16)
  %t17 = call i32 @"??$ass@$$CBH@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t17)
  %t18 = zext i1 true to i32
  call void @"?told@@YAXH@Z"(i32 %t18)
  %t19 = zext i1 false to i32
  call void @"?told@@YAXH@Z"(i32 %t19)
  %t20 = zext i1 false to i32
  call void @"?told@@YAXH@Z"(i32 %t20)
  %t21 = zext i1 false to i32
  call void @"?told@@YAXH@Z"(i32 %t21)
  %t22 = zext i1 true to i32
  call void @"?told@@YAXH@Z"(i32 %t22)
  %t23 = zext i1 false to i32
  call void @"?told@@YAXH@Z"(i32 %t23)
  %t24 = call i32 @"??$ct@U?$ND@H@@$$V@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t24)
  %t25 = call i32 @"??$ct@U?$ND@N@@$$V@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t25)
  %t26 = call i32 @"??$ct@U?$NE@H@@$$V@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t26)
  %t27 = call i32 @"??$ct@UHN@@$$V@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t27)
  %t28 = call i32 @"??$ne@USI@@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t28)
  %t29 = call i32 @"??$ne@USJ@@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t29)
  %t30 = call i32 @"??$ne@USK@@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t30)
  %t31 = call i32 @"??$ne@USL@@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t31)
  %t32 = call i32 @"??$ne@UTE@@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t32)
  %t33 = call i32 @"??$ne@H@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t33)
  %t34 = call i32 @"??$cl@U?$mf@PEQA@@N@@$$V@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t34)
  %t35 = call i32 @"??$cl@U?$mf@PEQA@@N@@D@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t35)
  %t36 = call i32 @"??$cl@U?$mf@P8A@@EAADXZ@@$$V@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t36)
  %t37 = call i32 @"??$cl@U?$mf@P8A@@EAADXZ@@H@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t37)
  %t38 = call i32 @"??$cl@U?$mf@P8A@@EBADXZ@@$$V@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t38)
  %t39 = call i32 @"??$cl@U?$mf@P8A@@ECADH@Z@@H@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t39)
  ret void
}

define internal void @"?part2@@YAXXZ"() {
L0:
  %t0 = call i32 @"??$cl@U?$mf@P8A@@ECADH@Z@@$$V@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t0)
  %t1 = call i32 @"??$cl@U?$mf@P8A@@EDADHH@Z@@HH@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t1)
  ret void
}

define internal void @"?told@@YAXH@Z"(i32 %a0) {
L0:
  %v271 = alloca i32, align 4
  store i32 %a0, ptr %v271, align 4
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v271, align 4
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
  ret i32 %t12
}

$"??$cc@$$A6AXXZA6AXXZ@@YAHXZ" = comdat any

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
  ret i32 %t12
}

$"??$cc@A6AXXZA6AXXZ@@YAHXZ" = comdat any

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
  ret i32 %t12
}

$"??$cc@$$T$$T@@YAHXZ" = comdat any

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
  ret i32 %t12
}

$"??$cc@$$A6AXXZP6AXXZ@@YAHXZ" = comdat any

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
  ret i32 %t12
}

$"??$cc@A6AXXZP6AXXZ@@YAHXZ" = comdat any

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
  ret i32 %t12
}

$"??$cc@$$A6AXXZ$$A6AXXZ@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cc@A6AXXZ$$Q6AXXZ@@YAHXZ"() comdat {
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
  ret i32 %t12
}

$"??$cc@A6AXXZ$$Q6AXXZ@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cc@AEAVNCq@@V1@@@YAHXZ"() comdat {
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
  ret i32 %t12
}

$"??$cc@AEAVNCq@@V1@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cc@VNCq@@V1@@@YAHXZ"() comdat {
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
  ret i32 %t12
}

$"??$cc@VNCq@@V1@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cc@AEBVNCq@@V1@@@YAHXZ"() comdat {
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
  ret i32 %t12
}

$"??$cc@AEBVNCq@@V1@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cc@AEAVNCr@@V1@@@YAHXZ"() comdat {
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
  ret i32 %t12
}

$"??$cc@AEAVNCr@@V1@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cc@AEBVNCr@@V1@@@YAHXZ"() comdat {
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
  ret i32 %t12
}

$"??$cc@AEBVNCr@@V1@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cc@VNCr@@V1@@@YAHXZ"() comdat {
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
  ret i32 %t12
}

$"??$cc@VNCr@@V1@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cc@AEAUNCs@@U1@@@YAHXZ"() comdat {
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
  ret i32 %t12
}

$"??$cc@AEAUNCs@@U1@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cc@AEAUNCt@@U1@@@YAHXZ"() comdat {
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
  ret i32 %t12
}

$"??$cc@AEAUNCt@@U1@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cc@UNCt@@U1@@@YAHXZ"() comdat {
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
  ret i32 %t12
}

$"??$cc@UNCt@@U1@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cc@$$CBUNCt@@U1@@@YAHXZ"() comdat {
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
  ret i32 %t12
}

$"??$cc@$$CBUNCt@@U1@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cc@UNCu@@U1@@@YAHXZ"() comdat {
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
  ret i32 %t12
}

$"??$cc@UNCu@@U1@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ct@VNCq@@AEAV1@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$ct@VNCq@@AEAV1@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ct@VNCr@@AEAV1@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$ct@VNCr@@AEAV1@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ct@VNCr@@V1@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$ct@VNCr@@V1@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ct@UNCu@@AEBU1@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$ct@UNCu@@AEBU1@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ct@UNCt@@U1@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$ct@UNCt@@U1@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ct@AEBHU?$ET@H@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$ct@AEBHU?$ET@H@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ct@AEAHU?$ET@H@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$ct@AEAHU?$ET@H@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ct@$$QEAHU?$ET@H@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$ct@$$QEAHU?$ET@H@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ct@HU?$ET@H@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$ct@HU?$ET@H@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ct@AEBHUER@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$ct@AEBHUER@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ct@AEAHUER@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$ct@AEAHUER@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ct@AEAHAEAUER@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$ct@AEAHAEAUER@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ct@$$QEAHUER@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$ct@$$QEAHUER@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ct@AEBHUECR@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$ct@AEBHUECR@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ct@AEAHUECR@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$ct@AEAHUECR@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ct@AEBNU?$ET@H@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$ct@AEBNU?$ET@H@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ct@AEBHUIT@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$ct@AEBHUIT@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ct@AEBNUIT@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$ct@AEBNUIT@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ct@$$QEAHUEX@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$ct@$$QEAHUEX@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ct@AEBHUEX@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$ct@AEBHUEX@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ct@$$QEAHUECR@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$ct@$$QEAHUECR@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ass@Una@@@@YAHXZ"() comdat {
L0:
  %t0 = mul nsw i32 2, 0
  %t1 = zext i1 false to i32
  %t2 = add nsw i32 %t1, %t0
  %t3 = zext i1 false to i32
  %t4 = mul nsw i32 4, %t3
  %t5 = add nsw i32 %t2, %t4
  %t6 = zext i1 false to i32
  %t7 = mul nsw i32 8, %t6
  %t8 = add nsw i32 %t5, %t7
  %t9 = zext i1 false to i32
  %t10 = mul nsw i32 16, %t9
  %t11 = add nsw i32 %t8, %t10
  ret i32 %t11
}

$"??$ass@Una@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ass@Upa@@@@YAHXZ"() comdat {
L0:
  %t0 = mul nsw i32 2, 0
  %t1 = zext i1 false to i32
  %t2 = add nsw i32 %t1, %t0
  %t3 = zext i1 false to i32
  %t4 = mul nsw i32 4, %t3
  %t5 = add nsw i32 %t2, %t4
  %t6 = zext i1 false to i32
  %t7 = mul nsw i32 8, %t6
  %t8 = add nsw i32 %t5, %t7
  %t9 = zext i1 false to i32
  %t10 = mul nsw i32 16, %t9
  %t11 = add nsw i32 %t8, %t10
  ret i32 %t11
}

$"??$ass@Upa@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ass@Uim@@@@YAHXZ"() comdat {
L0:
  %t0 = mul nsw i32 2, 0
  %t1 = zext i1 false to i32
  %t2 = add nsw i32 %t1, %t0
  %t3 = zext i1 false to i32
  %t4 = mul nsw i32 4, %t3
  %t5 = add nsw i32 %t2, %t4
  %t6 = zext i1 true to i32
  %t7 = mul nsw i32 8, %t6
  %t8 = add nsw i32 %t5, %t7
  %t9 = zext i1 true to i32
  %t10 = mul nsw i32 16, %t9
  %t11 = add nsw i32 %t8, %t10
  ret i32 %t11
}

$"??$ass@Uim@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ass@Uok@@@@YAHXZ"() comdat {
L0:
  %t0 = mul nsw i32 2, 1
  %t1 = zext i1 true to i32
  %t2 = add nsw i32 %t1, %t0
  %t3 = zext i1 true to i32
  %t4 = mul nsw i32 4, %t3
  %t5 = add nsw i32 %t2, %t4
  %t6 = zext i1 true to i32
  %t7 = mul nsw i32 8, %t6
  %t8 = add nsw i32 %t5, %t7
  %t9 = zext i1 true to i32
  %t10 = mul nsw i32 16, %t9
  %t11 = add nsw i32 %t8, %t10
  ret i32 %t11
}

$"??$ass@Uok@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ass@Ura@@@@YAHXZ"() comdat {
L0:
  %t0 = mul nsw i32 2, 0
  %t1 = zext i1 false to i32
  %t2 = add nsw i32 %t1, %t0
  %t3 = zext i1 false to i32
  %t4 = mul nsw i32 4, %t3
  %t5 = add nsw i32 %t2, %t4
  %t6 = zext i1 false to i32
  %t7 = mul nsw i32 8, %t6
  %t8 = add nsw i32 %t5, %t7
  %t9 = zext i1 false to i32
  %t10 = mul nsw i32 16, %t9
  %t11 = add nsw i32 %t8, %t10
  ret i32 %t11
}

$"??$ass@Ura@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ass@Uka@@@@YAHXZ"() comdat {
L0:
  %t0 = mul nsw i32 2, 0
  %t1 = zext i1 false to i32
  %t2 = add nsw i32 %t1, %t0
  %t3 = zext i1 false to i32
  %t4 = mul nsw i32 4, %t3
  %t5 = add nsw i32 %t2, %t4
  %t6 = zext i1 false to i32
  %t7 = mul nsw i32 8, %t6
  %t8 = add nsw i32 %t5, %t7
  %t9 = zext i1 false to i32
  %t10 = mul nsw i32 16, %t9
  %t11 = add nsw i32 %t8, %t10
  ret i32 %t11
}

$"??$ass@Uka@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ass@Uma@@@@YAHXZ"() comdat {
L0:
  %t0 = mul nsw i32 2, 0
  %t1 = zext i1 false to i32
  %t2 = add nsw i32 %t1, %t0
  %t3 = zext i1 false to i32
  %t4 = mul nsw i32 4, %t3
  %t5 = add nsw i32 %t2, %t4
  %t6 = zext i1 false to i32
  %t7 = mul nsw i32 8, %t6
  %t8 = add nsw i32 %t5, %t7
  %t9 = zext i1 false to i32
  %t10 = mul nsw i32 16, %t9
  %t11 = add nsw i32 %t8, %t10
  ret i32 %t11
}

$"??$ass@Uma@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ass@H@@YAHXZ"() comdat {
L0:
  %t0 = mul nsw i32 2, 1
  %t1 = zext i1 true to i32
  %t2 = add nsw i32 %t1, %t0
  %t3 = zext i1 true to i32
  %t4 = mul nsw i32 4, %t3
  %t5 = add nsw i32 %t2, %t4
  %t6 = zext i1 true to i32
  %t7 = mul nsw i32 8, %t6
  %t8 = add nsw i32 %t5, %t7
  %t9 = zext i1 false to i32
  %t10 = mul nsw i32 16, %t9
  %t11 = add nsw i32 %t8, %t10
  ret i32 %t11
}

$"??$ass@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ass@$$CBH@@YAHXZ"() comdat {
L0:
  %t0 = mul nsw i32 2, 0
  %t1 = zext i1 false to i32
  %t2 = add nsw i32 %t1, %t0
  %t3 = zext i1 false to i32
  %t4 = mul nsw i32 4, %t3
  %t5 = add nsw i32 %t2, %t4
  %t6 = zext i1 false to i32
  %t7 = mul nsw i32 8, %t6
  %t8 = add nsw i32 %t5, %t7
  %t9 = zext i1 false to i32
  %t10 = mul nsw i32 16, %t9
  %t11 = add nsw i32 %t8, %t10
  ret i32 %t11
}

$"??$ass@$$CBH@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ct@U?$ND@H@@$$V@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$ct@U?$ND@H@@$$V@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ct@U?$ND@N@@$$V@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$ct@U?$ND@N@@$$V@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ct@U?$NE@H@@$$V@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$ct@U?$NE@H@@$$V@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ct@UHN@@$$V@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$ct@UHN@@$$V@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ne@USI@@@@YAHXZ"() comdat {
L0:
  %v182 = alloca ptr, align 8
  store ptr null, ptr %v182, align 8
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  ret i32 %t3
}

$"??$ne@USI@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ne@USJ@@@@YAHXZ"() comdat {
L0:
  %v182 = alloca ptr, align 8
  store ptr null, ptr %v182, align 8
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  ret i32 %t3
}

$"??$ne@USJ@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ne@USK@@@@YAHXZ"() comdat {
L0:
  %v182 = alloca ptr, align 8
  store ptr null, ptr %v182, align 8
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  ret i32 %t3
}

$"??$ne@USK@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ne@USL@@@@YAHXZ"() comdat {
L0:
  %v182 = alloca ptr, align 8
  store ptr null, ptr %v182, align 8
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  ret i32 %t3
}

$"??$ne@USL@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ne@UTE@@@@YAHXZ"() comdat {
L0:
  %v182 = alloca ptr, align 8
  store ptr null, ptr %v182, align 8
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  ret i32 %t3
}

$"??$ne@UTE@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ne@H@@YAHXZ"() comdat {
L0:
  %v182 = alloca ptr, align 8
  store ptr null, ptr %v182, align 8
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  ret i32 %t3
}

$"??$ne@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cl@U?$mf@PEQA@@N@@$$V@@YAHXZ"() comdat {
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
  ret i32 %t33
}

$"??$cl@U?$mf@PEQA@@N@@$$V@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cl@U?$mf@PEQA@@N@@D@@YAHXZ"() comdat {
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
  ret i32 %t33
}

$"??$cl@U?$mf@PEQA@@N@@D@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cl@U?$mf@P8A@@EAADXZ@@$$V@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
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
  ret i32 %t33
}

$"??$cl@U?$mf@P8A@@EAADXZ@@$$V@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cl@U?$mf@P8A@@EAADXZ@@H@@YAHXZ"() comdat {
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
  ret i32 %t33
}

$"??$cl@U?$mf@P8A@@EAADXZ@@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cl@U?$mf@P8A@@EBADXZ@@$$V@@YAHXZ"() comdat {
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
  ret i32 %t33
}

$"??$cl@U?$mf@P8A@@EBADXZ@@$$V@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cl@U?$mf@P8A@@ECADH@Z@@H@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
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
  %t16 = zext i1 true to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  %t19 = zext i1 true to i32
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
  ret i32 %t33
}

$"??$cl@U?$mf@P8A@@ECADH@Z@@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cl@U?$mf@P8A@@ECADH@Z@@$$V@@YAHXZ"() comdat {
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
  ret i32 %t33
}

$"??$cl@U?$mf@P8A@@ECADH@Z@@$$V@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cl@U?$mf@P8A@@EDADHH@Z@@HH@@YAHXZ"() comdat {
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
  ret i32 %t33
}

$"??$cl@U?$mf@P8A@@EDADHH@Z@@HH@@YAHXZ" = comdat any

