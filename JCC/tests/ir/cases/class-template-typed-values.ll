target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?v0@@3HA" = dso_local global i32 10, align 4

@"?arr@@3PAHA" = dso_local global [3 x i32] [i32 1, i32 2, i32 3], align 4

@"?obj@@3UM@@A" = dso_local global [8 x i8] c"\1E\00\00\00\1F\00\00\00", align 4

define dso_local i32 @"?fn1@@YAHH@Z"(i32 %a0) {
L0:
  %v19 = alloca i32, align 4
  store i32 %a0, ptr %v19, align 4
  %t0 = load i32, ptr %v19, align 4
  %t1 = add nsw i32 %t0, 200
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v87 = alloca i32, align 4
  %t0 = call i32 @"??$number@$2U?$Wr@H@@H01@@@YAHXZ"()
  %t1 = call i32 @"??$number@$2U?$Wr@D@@D0GD@@@@YAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"??$call@$2U?$Wr@P6AHH@Z@@P6AHH@ZE?fn1@@YAHH@Z@@@YAHXZ"()
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"??$call@$2U?$Wr@P6AHH@Z@@P6AHH@ZE?fn1@@YAHH@Z@@@YAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  %t7 = call i32 @"??$member@$2U?$Wr@PEQM@@H@@PEQM@@H82@y@@@@@YAHXZ"()
  %t8 = add nsw i32 %t6, %t7
  %t9 = call i32 @"??$method@$2U?$Wr@P8M@@EBAHXZ@@P8M@@EBAHXZE?f@2@QEBAHXZ@@@YAHXZ"()
  %t10 = add nsw i32 %t8, %t9
  store i32 %t10, ptr %v87, align 4
  %t11 = load i32, ptr %v87, align 4
  %t12 = mul nsw i32 %t11, 7
  %t13 = call i32 @"??$pointer@$2U?$Wr@PEAH@@PEAHE?v0@@3HA@@@YAHXZ"()
  %t14 = add nsw i32 %t12, %t13
  %t15 = call i32 @"??$pointer@$2U?$Wr@PEAH@@PEAH5CE?arr@@3PAHA0A@@@@@@YAHXZ"()
  %t16 = add nsw i32 %t14, %t15
  %t17 = call i32 @"??$pointer@$2U?$Wr@PEAH@@PEAH5CE?arr@@3PAHA00@@@@@YAHXZ"()
  %t18 = add nsw i32 %t16, %t17
  %t19 = call i32 @"??$pointer@$2U?$Wr@PEAH@@PEAH56E?obj@@3UM@@Ax@@@@@@YAHXZ"()
  %t20 = add nsw i32 %t18, %t19
  store i32 %t20, ptr %v87, align 4
  %t21 = load i32, ptr %v87, align 4
  %t22 = mul nsw i32 %t21, 7
  %t23 = call i32 @"??$by_default@$2U?$Wr@PEAH@@PEAHE?v0@@3HA@@@YAHXZ"()
  %t24 = add nsw i32 %t22, %t23
  %t25 = call i32 @"??$seven@$2U?$Wr@H@@H06@@@YAHXZ"()
  %t26 = add nsw i32 %t24, %t25
  %t27 = call i32 @"??$auto_default@$MPEAH1?v0@@3HA@@YAHXZ"()
  %t28 = add nsw i32 %t26, %t27
  %t29 = call i32 @"??$point@$2UPt@@H0A@H0A@@@@YAHXZ"()
  %t30 = add nsw i32 %t28, %t29
  %t31 = call i32 @"??$null@$0A@@@YAHXZ"()
  %t32 = add nsw i32 %t30, %t31
  %t33 = call i32 @"??$zero@H$0A@@@YAHXZ"()
  %t34 = add nsw i32 %t32, %t33
  store i32 %t34, ptr %v87, align 4
  %t35 = load i32, ptr %v87, align 4
  %t36 = mul nsw i32 %t35, 7
  %t37 = call i32 @"??$whole@$0A@@@YAHXZ"()
  %t38 = add nsw i32 %t36, %t37
  %t39 = call i32 @"??$whole@$02@@YAHXZ"()
  %t40 = add nsw i32 %t38, %t39
  %t41 = call i32 @"??$pack@$2U?$Wr@PEAH@@PEAHE?v0@@3HA@$2U?$Wr@H@@H01@$2U?$Wr@D@@D0HI@@@@YAHXZ"()
  %t42 = add nsw i32 %t40, %t41
  %t43 = call i32 @"??$pack@$2U?$Wr@H@@H01@$2U?$Wr@PEAH@@PEAHE?v0@@3HA@@@YAHXZ"()
  %t44 = add nsw i32 %t42, %t43
  %t45 = call i32 @"??$numbers@$0A@$01$02@@YAHXZ"()
  %t46 = add nsw i32 %t44, %t45
  %t47 = call i32 @"??$derived@$2UD@@2UB@@H02@H03@@@YAHXZ"()
  %t48 = add nsw i32 %t46, %t47
  store i32 %t48, ptr %v87, align 4
  %t49 = load i32, ptr %v87, align 4
  ret i32 %t49
}

define linkonce_odr dso_local i32 @"??$number@$2U?$Wr@H@@H01@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 4 to i32
  %t1 = load i32, ptr @"??__N2U?$Wr@H@@H01@@", align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

$"??$number@$2U?$Wr@H@@H01@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$number@$2U?$Wr@D@@D0GD@@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  %t1 = load i8, ptr @"??__N2U?$Wr@D@@D0GD@@@", align 1
  %t2 = sext i8 %t1 to i32
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

$"??$number@$2U?$Wr@D@@D0GD@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$call@$2U?$Wr@P6AHH@Z@@P6AHH@ZE?fn1@@YAHH@Z@@@YAHXZ"() comdat {
L0:
  %t0 = load ptr, ptr @"??__N2U?$Wr@P6AHH@Z@@P6AHH@ZE?fn1@@YAHH@Z@@", align 8
  %t1 = call i32 %t0(i32 1)
  ret i32 %t1
}

$"??$call@$2U?$Wr@P6AHH@Z@@P6AHH@ZE?fn1@@YAHH@Z@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$member@$2U?$Wr@PEQM@@H@@PEQM@@H82@y@@@@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"??__N2U?$Wr@PEQM@@H@@PEQM@@H81@y@@@@", align 4
  %t1 = sext i32 %t0 to i64
  %t2 = getelementptr inbounds i8, ptr @"?obj@@3UM@@A", i64 %t1
  %t3 = load i32, ptr %t2, align 4
  ret i32 %t3
}

$"??$member@$2U?$Wr@PEQM@@H@@PEQM@@H82@y@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$method@$2U?$Wr@P8M@@EBAHXZ@@P8M@@EBAHXZE?f@2@QEBAHXZ@@@YAHXZ"() comdat {
L0:
  %t0 = load ptr, ptr @"??__N2U?$Wr@P8M@@EBAHXZ@@P8M@@EBAHXZE?f@1@QEBAHXZ@@", align 8
  %t1 = call i32 %t0(ptr @"?obj@@3UM@@A")
  ret i32 %t1
}

$"??$method@$2U?$Wr@P8M@@EBAHXZ@@P8M@@EBAHXZE?f@2@QEBAHXZ@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$pointer@$2U?$Wr@PEAH@@PEAHE?v0@@3HA@@@YAHXZ"() comdat {
L0:
  %t0 = load ptr, ptr @"??__N2U?$Wr@PEAH@@PEAHE?v0@@3HA@@", align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??$pointer@$2U?$Wr@PEAH@@PEAHE?v0@@3HA@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$pointer@$2U?$Wr@PEAH@@PEAH5CE?arr@@3PAHA0A@@@@@@YAHXZ"() comdat {
L0:
  %t0 = load ptr, ptr @"??__N2U?$Wr@PEAH@@PEAH5CE?arr@@3PAHA0A@@@@@", align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??$pointer@$2U?$Wr@PEAH@@PEAH5CE?arr@@3PAHA0A@@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$pointer@$2U?$Wr@PEAH@@PEAH5CE?arr@@3PAHA00@@@@@YAHXZ"() comdat {
L0:
  %t0 = load ptr, ptr @"??__N2U?$Wr@PEAH@@PEAH5CE?arr@@3PAHA00@@@@", align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??$pointer@$2U?$Wr@PEAH@@PEAH5CE?arr@@3PAHA00@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$pointer@$2U?$Wr@PEAH@@PEAH56E?obj@@3UM@@Ax@@@@@@YAHXZ"() comdat {
L0:
  %t0 = load ptr, ptr @"??__N2U?$Wr@PEAH@@PEAH56E?obj@@3UM@@Ax@@@@@", align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??$pointer@$2U?$Wr@PEAH@@PEAH56E?obj@@3UM@@Ax@@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$by_default@$2U?$Wr@PEAH@@PEAHE?v0@@3HA@@@YAHXZ"() comdat {
L0:
  %t0 = load ptr, ptr @"??__N2U?$Wr@PEAH@@PEAHE?v0@@3HA@@", align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??$by_default@$2U?$Wr@PEAH@@PEAHE?v0@@3HA@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$seven@$2U?$Wr@H@@H06@@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"??__N2U?$Wr@H@@H06@@", align 4
  ret i32 %t0
}

$"??$seven@$2U?$Wr@H@@H06@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$auto_default@$MPEAH1?v0@@3HA@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?v0@@3HA", align 4
  ret i32 %t0
}

$"??$auto_default@$MPEAH1?v0@@3HA@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$point@$2UPt@@H0A@H0A@@@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"??__N2UPt@@H0A@H0A@@@", align 4
  %t1 = getelementptr inbounds i8, ptr @"??__N2UPt@@H0A@H0A@@@", i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  %t4 = add nsw i32 %t3, 1
  ret i32 %t4
}

$"??$point@$2UPt@@H0A@H0A@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$null@$0A@@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$null@$0A@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$zero@H$0A@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 4 to i32
  %t1 = add nsw i32 %t0, 0
  ret i32 %t1
}

$"??$zero@H$0A@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$whole@$0A@@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$whole@$0A@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$whole@$02@@YAHXZ"() comdat {
L0:
  ret i32 3
}

$"??$whole@$02@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$pack@$2U?$Wr@PEAH@@PEAHE?v0@@3HA@$2U?$Wr@H@@H01@$2U?$Wr@D@@D0HI@@@@YAHXZ"() comdat {
L0:
  %v78 = alloca i32, align 4
  store i32 0, ptr %v78, align 4
  %t0 = load i32, ptr %v78, align 4
  %t1 = mul nsw i32 %t0, 3
  %t2 = trunc i64 8 to i32
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v78, align 4
  %t4 = load i32, ptr %v78, align 4
  %t5 = mul nsw i32 %t4, 3
  %t6 = trunc i64 4 to i32
  %t7 = add nsw i32 %t5, %t6
  store i32 %t7, ptr %v78, align 4
  %t8 = load i32, ptr %v78, align 4
  %t9 = mul nsw i32 %t8, 3
  %t10 = trunc i64 1 to i32
  %t11 = add nsw i32 %t9, %t10
  store i32 %t11, ptr %v78, align 4
  %t12 = load i32, ptr %v78, align 4
  ret i32 %t12
}

$"??$pack@$2U?$Wr@PEAH@@PEAHE?v0@@3HA@$2U?$Wr@H@@H01@$2U?$Wr@D@@D0HI@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$pack@$2U?$Wr@H@@H01@$2U?$Wr@PEAH@@PEAHE?v0@@3HA@@@YAHXZ"() comdat {
L0:
  %v78 = alloca i32, align 4
  store i32 0, ptr %v78, align 4
  %t0 = load i32, ptr %v78, align 4
  %t1 = mul nsw i32 %t0, 3
  %t2 = trunc i64 4 to i32
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v78, align 4
  %t4 = load i32, ptr %v78, align 4
  %t5 = mul nsw i32 %t4, 3
  %t6 = trunc i64 8 to i32
  %t7 = add nsw i32 %t5, %t6
  store i32 %t7, ptr %v78, align 4
  %t8 = load i32, ptr %v78, align 4
  ret i32 %t8
}

$"??$pack@$2U?$Wr@H@@H01@$2U?$Wr@PEAH@@PEAHE?v0@@3HA@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$numbers@$0A@$01$02@@YAHXZ"() comdat {
L0:
  %v82 = alloca i32, align 4
  store i32 1, ptr %v82, align 4
  %t0 = load i32, ptr %v82, align 4
  %t1 = mul nsw i32 %t0, 5
  %t2 = add nsw i32 %t1, 0
  store i32 %t2, ptr %v82, align 4
  %t3 = load i32, ptr %v82, align 4
  %t4 = mul nsw i32 %t3, 5
  %t5 = add nsw i32 %t4, 2
  store i32 %t5, ptr %v82, align 4
  %t6 = load i32, ptr %v82, align 4
  %t7 = mul nsw i32 %t6, 5
  %t8 = add nsw i32 %t7, 3
  store i32 %t8, ptr %v82, align 4
  %t9 = load i32, ptr %v82, align 4
  ret i32 %t9
}

$"??$numbers@$0A@$01$02@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$derived@$2UD@@2UB@@H02@H03@@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"??__N2UD@@2UB@@H02@H03@@", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = getelementptr inbounds i8, ptr @"??__N2UD@@2UB@@H02@H03@@", i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"??$derived@$2UD@@2UB@@H02@H03@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@M@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?f@M@@QEBAHXZ" = comdat any

$"??__N2U?$Wr@H@@H01@@" = comdat any

@"??__N2U?$Wr@H@@H01@@" = linkonce_odr dso_local constant [4 x i8] c"\02\00\00\00", comdat, align 4

$"??__N2U?$Wr@D@@D0GD@@@" = comdat any

@"??__N2U?$Wr@D@@D0GD@@@" = linkonce_odr dso_local constant [1 x i8] c"c", comdat, align 1

$"??__N2U?$Wr@P6AHH@Z@@P6AHH@ZE?fn1@@YAHH@Z@@" = comdat any

@"??__N2U?$Wr@P6AHH@Z@@P6AHH@ZE?fn1@@YAHH@Z@@" = linkonce_odr dso_local constant <{ ptr }> <{ ptr @"?fn1@@YAHH@Z" }>, comdat, align 8

$"??__N2U?$Wr@PEQM@@H@@PEQM@@H81@y@@@@" = comdat any

@"??__N2U?$Wr@PEQM@@H@@PEQM@@H81@y@@@@" = linkonce_odr dso_local constant [4 x i8] c"\04\00\00\00", comdat, align 4

$"??__N2U?$Wr@P8M@@EBAHXZ@@P8M@@EBAHXZE?f@1@QEBAHXZ@@" = comdat any

@"??__N2U?$Wr@P8M@@EBAHXZ@@P8M@@EBAHXZE?f@1@QEBAHXZ@@" = linkonce_odr dso_local constant <{ ptr }> <{ ptr @"?f@M@@QEBAHXZ" }>, comdat, align 8

$"??__N2U?$Wr@PEAH@@PEAHE?v0@@3HA@@" = comdat any

@"??__N2U?$Wr@PEAH@@PEAHE?v0@@3HA@@" = linkonce_odr dso_local constant <{ ptr }> <{ ptr @"?v0@@3HA" }>, comdat, align 8

$"??__N2U?$Wr@PEAH@@PEAH5CE?arr@@3PAHA0A@@@@@" = comdat any

@"??__N2U?$Wr@PEAH@@PEAH5CE?arr@@3PAHA0A@@@@@" = linkonce_odr dso_local constant <{ ptr }> <{ ptr @"?arr@@3PAHA" }>, comdat, align 8

$"??__N2U?$Wr@PEAH@@PEAH5CE?arr@@3PAHA00@@@@" = comdat any

@"??__N2U?$Wr@PEAH@@PEAH5CE?arr@@3PAHA00@@@@" = linkonce_odr dso_local constant <{ ptr }> <{ ptr getelementptr inbounds (i8, ptr @"?arr@@3PAHA", i64 4) }>, comdat, align 8

$"??__N2U?$Wr@PEAH@@PEAH56E?obj@@3UM@@Ax@@@@@" = comdat any

@"??__N2U?$Wr@PEAH@@PEAH56E?obj@@3UM@@Ax@@@@@" = linkonce_odr dso_local constant <{ ptr }> <{ ptr @"?obj@@3UM@@A" }>, comdat, align 8

$"??__N2U?$Wr@H@@H06@@" = comdat any

@"??__N2U?$Wr@H@@H06@@" = linkonce_odr dso_local constant [4 x i8] c"\07\00\00\00", comdat, align 4

$"??__N2UPt@@H0A@H0A@@@" = comdat any

@"??__N2UPt@@H0A@H0A@@@" = linkonce_odr dso_local constant [8 x i8] c"\00\00\00\00\00\00\00\00", comdat, align 4

$"??__N2UD@@2UB@@H02@H03@@" = comdat any

@"??__N2UD@@2UB@@H02@H03@@" = linkonce_odr dso_local constant [8 x i8] c"\03\00\00\00\04\00\00\00", comdat, align 4

