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
  %t0 = call i32 @"??$cv@$$A6AXXZ$$A6AXXZ@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t0)
  %t1 = call i32 @"??$cv@$$A6AXXZA6AXXZ@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t1)
  %t2 = call i32 @"??$cv@A6AXXZ$$A6AXXZ@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t2)
  %t3 = call i32 @"??$cv@A6AXXZA6AXXZ@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t3)
  %t4 = call i32 @"??$cv@A6AXXZP6AXXZ@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t4)
  %t5 = call i32 @"??$cv@P6AXXZ$$A6AXXZ@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t5)
  %t6 = call i32 @"??$cv@$$A6AXXZP6AXXZ@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t6)
  %t7 = call i32 @"??$cv@$$BY02D$$BY02D@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t7)
  %t8 = call i32 @"??$cv@$$BY02$$CBH$$BY02H@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t8)
  %t9 = call i32 @"??$cv@$$BY02HPEAH@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t9)
  %t10 = call i32 @"??$cv@$$BY02HAEAY02H@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t10)
  %t11 = call i32 @"??$cv@AEAY02HAEAY02H@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t11)
  %t12 = call i32 @"??$cv@AEAY02HAEAY02$$CBH@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t12)
  %t13 = call i32 @"??$cv@$$BY02HPEBH@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t13)
  %t14 = call i32 @"??$cv@$$BY02$$CBHPEAH@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t14)
  %t15 = call i32 @"??$cv@AEAY02$$CBHPEAH@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t15)
  %t16 = call i32 @"??$cv@AEAUNC@@U1@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t16)
  %t17 = call i32 @"??$cv@UNC@@U1@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t17)
  %t18 = call i32 @"??$cv@HUNC@@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t18)
  %t19 = call i32 @"??$cv@UNC@@AEAU1@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t19)
  %t20 = call i32 @"??$cv@AEBHU?$ET@H@@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t20)
  %t21 = call i32 @"??$cv@HU?$ET@H@@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t21)
  %t22 = call i32 @"??$cv@HUIT@@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t22)
  %t23 = call i32 @"??$cv@AEBHUIT@@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t23)
  %t24 = call i32 @"??$cv@$$T$$T@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t24)
  %t25 = call i32 @"??$cv@$$TPEAH@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t25)
  %t26 = call i32 @"??$cv@$$T_N@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t26)
  %t27 = call i32 @"??$cv@HPEAH@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t27)
  %t28 = call i32 @"??$cv@XX@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t28)
  %t29 = call i32 @"??$cv@HX@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t29)
  %t30 = call i32 @"??$cv@XH@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t30)
  %t31 = call i32 @"??$ct@UPrivD@@H@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t31)
  %t32 = call i32 @"??$ct@UPrivD@@$$V@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t32)
  %t33 = call i32 @"??$ct@VPD@@H@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t33)
  %t34 = call i32 @"??$ct@VPD@@$$V@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t34)
  %t35 = call i32 @"??$ct@UNC@@H@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t35)
  %t36 = call i32 @"??$ct@UNC@@U1@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t36)
  %t37 = call i32 @"??$ct@AEAHH@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t37)
  %t38 = call i32 @"??$ct@$$QEAHH@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t38)
  %t39 = call i32 @"??$ct@$$QEAHAEAH@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t39)
  ret void
}

define internal void @"?part1@@YAXXZ"() {
L0:
  %t0 = call i32 @"??$ct@AEBHH@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t0)
  %t1 = call i32 @"??$ct@A6AXXZ$$A6AXXZ@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t1)
  %t2 = call i32 @"??$ct@A6AXXZA6AXXZ@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t2)
  %t3 = call i32 @"??$ct@$$A6AXXZ$$V@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t3)
  %t4 = call i32 @"??$ct@$$BY02H$$V@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t4)
  %t5 = call i32 @"??$ct@$$BY0A@H$$V@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t5)
  %t6 = call i32 @"??$ct@PEAHPEBH@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t6)
  %t7 = call i32 @"??$nt@UTN@@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t7)
  %t8 = call i32 @"??$nt@UTNN@@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t8)
  %t9 = call i32 @"??$nt@Una@@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t9)
  %t10 = call i32 @"??$nt@H@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t10)
  %t11 = call i32 @"??$nt@$$CBH@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t11)
  %t12 = call i32 @"??$nt@UEm@@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t12)
  %t13 = call i32 @"??$nt@PEAH@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t13)
  ret void
}

define linkonce_odr dso_local i32 @"??$cv@$$A6AXXZ$$A6AXXZ@@YAHXZ"() comdat {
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
  ret i32 %t9
}

$"??$cv@$$A6AXXZ$$A6AXXZ@@YAHXZ" = comdat any

define internal void @"?told@@YAXH@Z"(i32 %a0) {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v12, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?answers@@3IA", align 4
  ret void
}

define linkonce_odr dso_local i32 @"??$cv@$$A6AXXZA6AXXZ@@YAHXZ"() comdat {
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
  ret i32 %t9
}

$"??$cv@$$A6AXXZA6AXXZ@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cv@A6AXXZ$$A6AXXZ@@YAHXZ"() comdat {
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
  ret i32 %t9
}

$"??$cv@A6AXXZ$$A6AXXZ@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cv@A6AXXZA6AXXZ@@YAHXZ"() comdat {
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
  ret i32 %t9
}

$"??$cv@A6AXXZA6AXXZ@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cv@A6AXXZP6AXXZ@@YAHXZ"() comdat {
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
  ret i32 %t9
}

$"??$cv@A6AXXZP6AXXZ@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cv@P6AXXZ$$A6AXXZ@@YAHXZ"() comdat {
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
  ret i32 %t9
}

$"??$cv@P6AXXZ$$A6AXXZ@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cv@$$A6AXXZP6AXXZ@@YAHXZ"() comdat {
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
  ret i32 %t9
}

$"??$cv@$$A6AXXZP6AXXZ@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cv@$$BY02D$$BY02D@@YAHXZ"() comdat {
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
  ret i32 %t9
}

$"??$cv@$$BY02D$$BY02D@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cv@$$BY02$$CBH$$BY02H@@YAHXZ"() comdat {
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
  ret i32 %t9
}

$"??$cv@$$BY02$$CBH$$BY02H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cv@$$BY02HPEAH@@YAHXZ"() comdat {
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
  ret i32 %t9
}

$"??$cv@$$BY02HPEAH@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cv@$$BY02HAEAY02H@@YAHXZ"() comdat {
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
  ret i32 %t9
}

$"??$cv@$$BY02HAEAY02H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cv@AEAY02HAEAY02H@@YAHXZ"() comdat {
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
  ret i32 %t9
}

$"??$cv@AEAY02HAEAY02H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cv@AEAY02HAEAY02$$CBH@@YAHXZ"() comdat {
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
  ret i32 %t9
}

$"??$cv@AEAY02HAEAY02$$CBH@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cv@$$BY02HPEBH@@YAHXZ"() comdat {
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
  ret i32 %t9
}

$"??$cv@$$BY02HPEBH@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cv@$$BY02$$CBHPEAH@@YAHXZ"() comdat {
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
  ret i32 %t9
}

$"??$cv@$$BY02$$CBHPEAH@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cv@AEAY02$$CBHPEAH@@YAHXZ"() comdat {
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
  ret i32 %t9
}

$"??$cv@AEAY02$$CBHPEAH@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cv@AEAUNC@@U1@@@YAHXZ"() comdat {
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
  ret i32 %t9
}

$"??$cv@AEAUNC@@U1@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cv@UNC@@U1@@@YAHXZ"() comdat {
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
  ret i32 %t9
}

$"??$cv@UNC@@U1@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cv@HUNC@@@@YAHXZ"() comdat {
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
  ret i32 %t9
}

$"??$cv@HUNC@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cv@UNC@@AEAU1@@@YAHXZ"() comdat {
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
  ret i32 %t9
}

$"??$cv@UNC@@AEAU1@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cv@AEBHU?$ET@H@@@@YAHXZ"() comdat {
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
  ret i32 %t9
}

$"??$cv@AEBHU?$ET@H@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cv@HU?$ET@H@@@@YAHXZ"() comdat {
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
  ret i32 %t9
}

$"??$cv@HU?$ET@H@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cv@HUIT@@@@YAHXZ"() comdat {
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
  ret i32 %t9
}

$"??$cv@HUIT@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cv@AEBHUIT@@@@YAHXZ"() comdat {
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
  ret i32 %t9
}

$"??$cv@AEBHUIT@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cv@$$T$$T@@YAHXZ"() comdat {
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
  ret i32 %t9
}

$"??$cv@$$T$$T@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cv@$$TPEAH@@YAHXZ"() comdat {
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
  ret i32 %t9
}

$"??$cv@$$TPEAH@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cv@$$T_N@@YAHXZ"() comdat {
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
  ret i32 %t9
}

$"??$cv@$$T_N@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cv@HPEAH@@YAHXZ"() comdat {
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
  ret i32 %t9
}

$"??$cv@HPEAH@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cv@XX@@YAHXZ"() comdat {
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
  ret i32 %t9
}

$"??$cv@XX@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cv@HX@@YAHXZ"() comdat {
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
  ret i32 %t9
}

$"??$cv@HX@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$cv@XH@@YAHXZ"() comdat {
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
  ret i32 %t9
}

$"??$cv@XH@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ct@UPrivD@@H@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$ct@UPrivD@@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ct@UPrivD@@$$V@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$ct@UPrivD@@$$V@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ct@VPD@@H@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$ct@VPD@@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ct@VPD@@$$V@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$ct@VPD@@$$V@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ct@UNC@@H@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$ct@UNC@@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ct@UNC@@U1@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$ct@UNC@@U1@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ct@AEAHH@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$ct@AEAHH@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ct@$$QEAHH@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$ct@$$QEAHH@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ct@$$QEAHAEAH@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$ct@$$QEAHAEAH@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ct@AEBHH@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$ct@AEBHH@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ct@A6AXXZ$$A6AXXZ@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$ct@A6AXXZ$$A6AXXZ@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ct@A6AXXZA6AXXZ@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$ct@A6AXXZA6AXXZ@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ct@$$A6AXXZ$$V@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$ct@$$A6AXXZ$$V@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ct@$$BY02H$$V@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$ct@$$BY02H$$V@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ct@$$BY0A@H$$V@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$ct@$$BY0A@H$$V@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$ct@PEAHPEBH@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$ct@PEAHPEBH@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$nt@UTN@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 32
  %t2 = zext i1 true to i32
  %t3 = mul nsw i32 %t2, 16
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 true to i32
  %t6 = mul nsw i32 %t5, 8
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 true to i32
  %t9 = mul nsw i32 %t8, 4
  %t10 = add nsw i32 %t7, %t9
  %t11 = zext i1 true to i32
  %t12 = mul nsw i32 %t11, 2
  %t13 = add nsw i32 %t10, %t12
  %t14 = zext i1 true to i32
  %t15 = add nsw i32 %t13, %t14
  ret i32 %t15
}

$"??$nt@UTN@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$nt@UTNN@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 32
  %t2 = zext i1 false to i32
  %t3 = mul nsw i32 %t2, 16
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 false to i32
  %t6 = mul nsw i32 %t5, 8
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 false to i32
  %t9 = mul nsw i32 %t8, 4
  %t10 = add nsw i32 %t7, %t9
  %t11 = zext i1 false to i32
  %t12 = mul nsw i32 %t11, 2
  %t13 = add nsw i32 %t10, %t12
  %t14 = zext i1 true to i32
  %t15 = add nsw i32 %t13, %t14
  ret i32 %t15
}

$"??$nt@UTNN@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$nt@Una@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 32
  %t2 = zext i1 true to i32
  %t3 = mul nsw i32 %t2, 16
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 true to i32
  %t6 = mul nsw i32 %t5, 8
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 false to i32
  %t9 = mul nsw i32 %t8, 4
  %t10 = add nsw i32 %t7, %t9
  %t11 = zext i1 false to i32
  %t12 = mul nsw i32 %t11, 2
  %t13 = add nsw i32 %t10, %t12
  %t14 = zext i1 false to i32
  %t15 = add nsw i32 %t13, %t14
  ret i32 %t15
}

$"??$nt@Una@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$nt@H@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 32
  %t2 = zext i1 true to i32
  %t3 = mul nsw i32 %t2, 16
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 true to i32
  %t6 = mul nsw i32 %t5, 8
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 true to i32
  %t9 = mul nsw i32 %t8, 4
  %t10 = add nsw i32 %t7, %t9
  %t11 = zext i1 true to i32
  %t12 = mul nsw i32 %t11, 2
  %t13 = add nsw i32 %t10, %t12
  %t14 = zext i1 true to i32
  %t15 = add nsw i32 %t13, %t14
  ret i32 %t15
}

$"??$nt@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$nt@$$CBH@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 32
  %t2 = zext i1 true to i32
  %t3 = mul nsw i32 %t2, 16
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 true to i32
  %t6 = mul nsw i32 %t5, 8
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 false to i32
  %t9 = mul nsw i32 %t8, 4
  %t10 = add nsw i32 %t7, %t9
  %t11 = zext i1 false to i32
  %t12 = mul nsw i32 %t11, 2
  %t13 = add nsw i32 %t10, %t12
  %t14 = zext i1 false to i32
  %t15 = add nsw i32 %t13, %t14
  ret i32 %t15
}

$"??$nt@$$CBH@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$nt@UEm@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 32
  %t2 = zext i1 true to i32
  %t3 = mul nsw i32 %t2, 16
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 true to i32
  %t6 = mul nsw i32 %t5, 8
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 true to i32
  %t9 = mul nsw i32 %t8, 4
  %t10 = add nsw i32 %t7, %t9
  %t11 = zext i1 true to i32
  %t12 = mul nsw i32 %t11, 2
  %t13 = add nsw i32 %t10, %t12
  %t14 = zext i1 true to i32
  %t15 = add nsw i32 %t13, %t14
  ret i32 %t15
}

$"??$nt@UEm@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$nt@PEAH@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 32
  %t2 = zext i1 true to i32
  %t3 = mul nsw i32 %t2, 16
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 true to i32
  %t6 = mul nsw i32 %t5, 8
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 true to i32
  %t9 = mul nsw i32 %t8, 4
  %t10 = add nsw i32 %t7, %t9
  %t11 = zext i1 true to i32
  %t12 = mul nsw i32 %t11, 2
  %t13 = add nsw i32 %t10, %t12
  %t14 = zext i1 true to i32
  %t15 = add nsw i32 %t13, %t14
  ret i32 %t15
}

$"??$nt@PEAH@@YAHXZ" = comdat any

