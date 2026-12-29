target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?object@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?function@@YAHH@Z"(i32 %a0) {
L0:
  %v26 = alloca i32, align 4
  store i32 %a0, ptr %v26, align 4
  %t0 = load i32, ptr %v26, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v113 = alloca [1 x i8], align 1
  %v114 = alloca i32, align 4
  %t0 = call i32 @"??$number@$02@@YAHXZ"()
  %t1 = call i32 @"??$number@$1?object@@3HA@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 2
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$number@$0A@@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 3
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$number@$00@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 5
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"??$number@$1?function@@YAHH@Z@@YAHXZ"()
  %t11 = mul nsw i32 %t10, 7
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"??$number@$BDPPIAAAAAAAAAAAA@@@YAHXZ"()
  %t14 = mul nsw i32 %t13, 13
  %t15 = add nsw i32 %t12, %t14
  store i32 %t15, ptr %v114, align 4
  %t16 = load i32, ptr %v114, align 4
  %t17 = mul nsw i32 %t16, 3
  %t18 = call i32 @"??$several@$00$01@@YAHXZ"()
  %t19 = add nsw i32 %t17, %t18
  %t20 = call i32 @"??$several@$1?object@@3HA$0A@@@YAHXZ"()
  %t21 = mul nsw i32 %t20, 10
  %t22 = add nsw i32 %t19, %t21
  %t23 = call i32 @"??$several@$0A@$00@@YAHXZ"()
  %t24 = mul nsw i32 %t23, 100
  %t25 = add nsw i32 %t22, %t24
  store i32 %t25, ptr %v114, align 4
  %t26 = load i32, ptr %v114, align 4
  %t27 = mul nsw i32 %t26, 3
  %t28 = call i32 @"??$depends@H$02@Members@@QEAAHXZ"(ptr %v113)
  %t29 = add nsw i32 %t27, %t28
  %t30 = call i32 @"??$depends@H$0A@@Members@@QEAAHXZ"(ptr %v113)
  %t31 = mul nsw i32 %t30, 3
  %t32 = add nsw i32 %t29, %t31
  %t33 = call i32 @"??$depends@H$1?object@@3HA@Members@@QEAAHXZ"(ptr %v113)
  %t34 = mul nsw i32 %t33, 9
  %t35 = add nsw i32 %t32, %t34
  %t36 = call i32 @"??$truth@$2UMade@@H06@@Members@@QEAAHXZ"(ptr %v113)
  %t37 = mul nsw i32 %t36, 81
  %t38 = add nsw i32 %t35, %t37
  store i32 %t38, ptr %v114, align 4
  %t39 = load i32, ptr %v114, align 4
  %t40 = mul nsw i32 %t39, 3
  %t41 = call i32 @"??$of@HUNum@@@Members@@QEAAHXZ"(ptr %v113)
  %t42 = add nsw i32 %t40, %t41
  %t43 = call i32 @"??$of@HUPtr@@@Members@@QEAAHXZ"(ptr %v113)
  %t44 = mul nsw i32 %t43, 7
  %t45 = add nsw i32 %t42, %t44
  store i32 %t45, ptr %v114, align 4
  %t46 = load i32, ptr %v114, align 4
  %t47 = mul nsw i32 %t46, 3
  %t48 = call i32 @"??$of@HUNum@@@@YAHXZ"()
  %t49 = add nsw i32 %t47, %t48
  %t50 = call i32 @"??$of@HUPtr@@@@YAHXZ"()
  %t51 = mul nsw i32 %t50, 3
  %t52 = add nsw i32 %t49, %t51
  %t53 = call i32 @"??$same@UNum@@@@YAHXZ"()
  %t54 = mul nsw i32 %t53, 9
  %t55 = add nsw i32 %t52, %t54
  %t56 = call i32 @"??$same@ULptr@@@@YAHXZ"()
  %t57 = mul nsw i32 %t56, 27
  %t58 = add nsw i32 %t55, %t57
  ret i32 %t58
}

define linkonce_odr dso_local i32 @"??$number@$02@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$number@$02@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$number@$1?object@@3HA@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$number@$1?object@@3HA@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$number@$0A@@@YAHXZ"() comdat {
L0:
  ret i32 3
}

$"??$number@$0A@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$number@$00@@YAHXZ"() comdat {
L0:
  ret i32 4
}

$"??$number@$00@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$number@$1?function@@YAHH@Z@@YAHXZ"() comdat {
L0:
  ret i32 5
}

$"??$number@$1?function@@YAHH@Z@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$number@$BDPPIAAAAAAAAAAAA@@@YAHXZ"() comdat {
L0:
  ret i32 7
}

$"??$number@$BDPPIAAAAAAAAAAAA@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$several@$00$01@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$several@$00$01@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$several@$1?object@@3HA$0A@@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$several@$1?object@@3HA$0A@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$several@$0A@$00@@YAHXZ"() comdat {
L0:
  ret i32 3
}

$"??$several@$0A@$00@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$depends@H$02@Members@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"??$depends@H$02@Members@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$depends@H$0A@@Members@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"??$depends@H$0A@@Members@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$depends@H$1?object@@3HA@Members@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"??$depends@H$1?object@@3HA@Members@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$truth@$2UMade@@H06@@Members@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 4
}

$"??$truth@$2UMade@@H06@@Members@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$of@HUNum@@@Members@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 5
}

$"??$of@HUNum@@@Members@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$of@HUPtr@@@Members@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 6
}

$"??$of@HUPtr@@@Members@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$of@HUNum@@@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$of@HUNum@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$of@HUPtr@@@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$of@HUPtr@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$same@UNum@@@@YAHXZ"() comdat {
L0:
  ret i32 3
}

$"??$same@UNum@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$same@ULptr@@@@YAHXZ"() comdat {
L0:
  ret i32 4
}

$"??$same@ULptr@@@@YAHXZ" = comdat any

