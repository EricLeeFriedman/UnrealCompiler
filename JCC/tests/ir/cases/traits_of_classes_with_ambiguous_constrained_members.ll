target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v63 = alloca i32, align 4
  %v64 = alloca i32, align 4
  %v65 = alloca [8 x i8], align 4
  %v66 = alloca [8 x i8], align 4
  %t0 = call i32 @"??$assigned@U?$Box@H@@@@YAHXZ"()
  %t1 = call i32 @"??$assigned@U?$Box@D@@@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 16
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$assigned@UHolds@@@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 256
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$assigned@UDerived@@@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 4096
  %t9 = add nsw i32 %t6, %t8
  store i32 %t9, ptr %v63, align 4
  %t10 = call i32 @"??$made@U?$Moved@H@@@@YAHXZ"()
  %t11 = call i32 @"??$made@U?$Moved@D@@@@YAHXZ"()
  %t12 = mul nsw i32 %t11, 16
  %t13 = add nsw i32 %t10, %t12
  %t14 = call i32 @"??$made@UHoldsMoved@@@@YAHXZ"()
  %t15 = mul nsw i32 %t14, 256
  %t16 = add nsw i32 %t13, %t15
  %t17 = call i32 @"??$made@U?$Default@H@@@@YAHXZ"()
  %t18 = mul nsw i32 %t17, 4096
  %t19 = add nsw i32 %t16, %t18
  %t20 = call i32 @"??$made@U?$Default@D@@@@YAHXZ"()
  %t21 = mul nsw i32 %t20, 65536
  %t22 = add nsw i32 %t19, %t21
  store i32 %t22, ptr %v64, align 4
  store i32 1, ptr %v65, align 4
  store i32 2, ptr %v66, align 4
  %t23 = getelementptr inbounds i8, ptr %v66, i64 4
  store i32 3, ptr %t23, align 4
  %t24 = load i32, ptr %t23, align 4
  %t25 = getelementptr inbounds i8, ptr %v65, i64 4
  store i32 %t24, ptr %t25, align 4
  %t26 = call ptr @"??4?$Box@H@@QEAAAEAU0@AEBU0@@Z"(ptr %v65, ptr %v66)
  %t27 = getelementptr inbounds i8, ptr %v65, i64 4
  %t28 = getelementptr inbounds i8, ptr %v66, i64 4
  %t29 = load i32, ptr %t28, align 4
  store i32 %t29, ptr %t27, align 4
  %t30 = load i32, ptr %v63, align 4
  %t31 = mul nsw i32 %t30, 7
  %t32 = load i32, ptr %v64, align 4
  %t33 = mul nsw i32 %t32, 11
  %t34 = add nsw i32 %t31, %t33
  %t35 = load i32, ptr %v65, align 4
  %t36 = mul nsw i32 %t35, 10
  %t37 = add nsw i32 %t34, %t36
  %t38 = load i32, ptr %v66, align 4
  %t39 = add nsw i32 %t37, %t38
  ret i32 %t39
}

define linkonce_odr dso_local i32 @"??$assigned@U?$Box@H@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 8
  %t2 = zext i1 false to i32
  %t3 = mul nsw i32 %t2, 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 true to i32
  %t6 = mul nsw i32 %t5, 2
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 true to i32
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

$"??$assigned@U?$Box@H@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$assigned@U?$Box@D@@@@YAHXZ"() comdat {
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

$"??$assigned@U?$Box@D@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$assigned@UHolds@@@@YAHXZ"() comdat {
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

$"??$assigned@UHolds@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$assigned@UDerived@@@@YAHXZ"() comdat {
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

$"??$assigned@UDerived@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$made@U?$Moved@H@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 8
  %t2 = zext i1 false to i32
  %t3 = mul nsw i32 %t2, 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 true to i32
  %t6 = mul nsw i32 %t5, 2
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 true to i32
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

$"??$made@U?$Moved@H@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$made@U?$Moved@D@@@@YAHXZ"() comdat {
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

$"??$made@U?$Moved@D@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$made@UHoldsMoved@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 8
  %t2 = zext i1 false to i32
  %t3 = mul nsw i32 %t2, 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 true to i32
  %t6 = mul nsw i32 %t5, 2
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 true to i32
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

$"??$made@UHoldsMoved@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$made@U?$Default@H@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 8
  %t2 = zext i1 true to i32
  %t3 = mul nsw i32 %t2, 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 true to i32
  %t6 = mul nsw i32 %t5, 2
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 false to i32
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

$"??$made@U?$Default@H@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$made@U?$Default@D@@@@YAHXZ"() comdat {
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

$"??$made@U?$Default@D@@@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??4?$Box@H@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %v21, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 %t1, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??4?$Box@H@@QEAAAEAU0@AEBU0@@Z" = comdat any

