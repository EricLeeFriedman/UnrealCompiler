target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?less@partial_ordering@std@@2U12@B" = comdat any

@"?less@partial_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\FF", comdat, align 1

$"?equivalent@partial_ordering@std@@2U12@B" = comdat any

@"?equivalent@partial_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

$"?greater@partial_ordering@std@@2U12@B" = comdat any

@"?greater@partial_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\01", comdat, align 1

$"?unordered@partial_ordering@std@@2U12@B" = comdat any

@"?unordered@partial_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\02", comdat, align 1

$"?less@strong_ordering@std@@2U12@B" = comdat any

@"?less@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\FF", comdat, align 1

$"?equal@strong_ordering@std@@2U12@B" = comdat any

@"?equal@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

$"?equivalent@strong_ordering@std@@2U12@B" = comdat any

@"?equivalent@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

$"?greater@strong_ordering@std@@2U12@B" = comdat any

@"?greater@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\01", comdat, align 1

@"?sum@@3IA" = internal global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$k@PEQS@@HPEQ1@H@@YAHXZ"()
  call void @"?add@@YAXH@Z"(i32 %t0)
  %t1 = call i32 @"??$k@$$T$$T@@YAHXZ"()
  call void @"?add@@YAXH@Z"(i32 %t1)
  %t2 = call i32 @"??$k@$$TPEAH@@YAHXZ"()
  call void @"?add@@YAXH@Z"(i32 %t2)
  %t3 = call i32 @"??$k@PEAH$$T@@YAHXZ"()
  call void @"?add@@YAXH@Z"(i32 %t3)
  %t4 = call i32 @"??$k@W4E@@W41@@@YAHXZ"()
  call void @"?add@@YAXH@Z"(i32 %t4)
  %t5 = call i32 @"??$k@W4E@@H@@YAHXZ"()
  call void @"?add@@YAXH@Z"(i32 %t5)
  %t6 = call i32 @"??$k@W4F@@H@@YAHXZ"()
  call void @"?add@@YAXH@Z"(i32 %t6)
  %t7 = call i32 @"??$k@W4F@@N@@YAHXZ"()
  call void @"?add@@YAXH@Z"(i32 %t7)
  %t8 = call i32 @"??$k@PEQS@@H$$T@@YAHXZ"()
  call void @"?add@@YAXH@Z"(i32 %t8)
  %t9 = call i32 @"??$k@W4F@@W41@@@YAHXZ"()
  call void @"?add@@YAXH@Z"(i32 %t9)
  %t10 = call i32 @"??$k@W4F@@W4F2@@@@YAHXZ"()
  call void @"?add@@YAXH@Z"(i32 %t10)
  %t11 = call i32 @"??$k@_N_N@@YAHXZ"()
  call void @"?add@@YAXH@Z"(i32 %t11)
  %t12 = call i32 @"??$k@_NH@@YAHXZ"()
  call void @"?add@@YAXH@Z"(i32 %t12)
  %t13 = call i32 @"??$k@_NN@@YAHXZ"()
  call void @"?add@@YAXH@Z"(i32 %t13)
  %t14 = call i32 @"??$k@HI@@YAHXZ"()
  call void @"?add@@YAXH@Z"(i32 %t14)
  %t15 = call i32 @"??$k@PEAHPEAX@@YAHXZ"()
  call void @"?add@@YAXH@Z"(i32 %t15)
  %t16 = call i32 @"??$k@PEAHPEAJ@@YAHXZ"()
  call void @"?add@@YAXH@Z"(i32 %t16)
  %t17 = call i32 @"??$k@US@@U1@@@YAHXZ"()
  call void @"?add@@YAXH@Z"(i32 %t17)
  %t18 = call i32 @"??$k@PEAUS@@PEAUD@@@@YAHXZ"()
  call void @"?add@@YAXH@Z"(i32 %t18)
  %t19 = call i32 @"??$k@PEAUS@@H@@YAHXZ"()
  call void @"?add@@YAXH@Z"(i32 %t19)
  %t20 = call i32 @"??$k@$$BY01H$$BY01H@@YAHXZ"()
  call void @"?add@@YAXH@Z"(i32 %t20)
  %t21 = call i32 @"??$k@PEAH$$BY01H@@YAHXZ"()
  call void @"?add@@YAXH@Z"(i32 %t21)
  %t22 = call i32 @"??$k@MM@@YAHXZ"()
  call void @"?add@@YAXH@Z"(i32 %t22)
  %t23 = call i32 @"??$k@_SD@@YAHXZ"()
  call void @"?add@@YAXH@Z"(i32 %t23)
  %t24 = call i32 @"??$k@I_W@@YAHXZ"()
  call void @"?add@@YAXH@Z"(i32 %t24)
  %t25 = call i32 @"??$k@I_S@@YAHXZ"()
  call void @"?add@@YAXH@Z"(i32 %t25)
  %t26 = call i32 @"??$k@IF@@YAHXZ"()
  call void @"?add@@YAXH@Z"(i32 %t26)
  %t27 = call i32 @"??$k@I_Q@@YAHXZ"()
  call void @"?add@@YAXH@Z"(i32 %t27)
  %t28 = call i32 @"??$k@_NI@@YAHXZ"()
  call void @"?add@@YAXH@Z"(i32 %t28)
  %t29 = call i32 @"??$k@_KH@@YAHXZ"()
  call void @"?add@@YAXH@Z"(i32 %t29)
  %t30 = call i32 @"??$k@_KG@@YAHXZ"()
  call void @"?add@@YAXH@Z"(i32 %t30)
  %t31 = call i32 @"??$k@CI@@YAHXZ"()
  call void @"?add@@YAXH@Z"(i32 %t31)
  %t32 = load i32, ptr @"?sum@@3IA", align 4
  %t33 = urem i32 %t32, 1000000007
  ret i32 %t33
}

define linkonce_odr dso_local i32 @"??$k@PEQS@@HPEQ1@H@@YAHXZ"() comdat {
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

$"??$k@PEQS@@HPEQ1@H@@YAHXZ" = comdat any

define internal void @"?add@@YAXH@Z"(i32 %a0) {
L0:
  %v86 = alloca i32, align 4
  store i32 %a0, ptr %v86, align 4
  %t0 = load i32, ptr @"?sum@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v86, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?sum@@3IA", align 4
  ret void
}

define linkonce_odr dso_local i32 @"??$k@$$T$$T@@YAHXZ"() comdat {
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

$"??$k@$$T$$T@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@$$TPEAH@@YAHXZ"() comdat {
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

$"??$k@$$TPEAH@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@PEAH$$T@@YAHXZ"() comdat {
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

$"??$k@PEAH$$T@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@W4E@@W41@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"??$k@W4E@@W41@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@W4E@@H@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"??$k@W4E@@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@W4F@@H@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"??$k@W4F@@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@W4F@@N@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"??$k@W4F@@N@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@PEQS@@H$$T@@YAHXZ"() comdat {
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

$"??$k@PEQS@@H$$T@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@W4F@@W41@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"??$k@W4F@@W41@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@W4F@@W4F2@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"??$k@W4F@@W4F2@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@_N_N@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"??$k@_N_N@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@_NH@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"??$k@_NH@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@_NN@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"??$k@_NN@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@HI@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"??$k@HI@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@PEAHPEAX@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"??$k@PEAHPEAX@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@PEAHPEAJ@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"??$k@PEAHPEAJ@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@US@@U1@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"??$k@US@@U1@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@PEAUS@@PEAUD@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"??$k@PEAUS@@PEAUD@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@PEAUS@@H@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"??$k@PEAUS@@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@$$BY01H$$BY01H@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"??$k@$$BY01H$$BY01H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@PEAH$$BY01H@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"??$k@PEAH$$BY01H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@MM@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"??$k@MM@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@_SD@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"??$k@_SD@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@I_W@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"??$k@I_W@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@I_S@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"??$k@I_S@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@IF@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"??$k@IF@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@I_Q@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"??$k@I_Q@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@_NI@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"??$k@_NI@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@_KH@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"??$k@_KH@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@_KG@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"??$k@_KG@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@CI@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"??$k@CI@@YAHXZ" = comdat any

