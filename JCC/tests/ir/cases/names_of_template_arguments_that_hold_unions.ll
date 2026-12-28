target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v66 = alloca i32, align 4
  store i32 0, ptr %v66, align 4
  %t0 = load i32, ptr %v66, align 4
  %t1 = mul nsw i32 %t0, 3
  %t2 = call i32 @"??$d_@$2UH@@H007TU@@i@0A@@H01@@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v66, align 4
  %t4 = load i32, ptr %v66, align 4
  %t5 = mul nsw i32 %t4, 3
  %t6 = call i32 @"??$d_@$2UH@@H007TU@@a@2UA@@H02F03@@H01@@@YAHXZ"()
  %t7 = add nsw i32 %t5, %t6
  store i32 %t7, ptr %v66, align 4
  %t8 = load i32, ptr %v66, align 4
  %t9 = mul nsw i32 %t8, 3
  %t10 = call i32 @"??$d_@$2UH@@H007TU@@c@3D0GB@@0GC@@0A@@@@H01@@@YAHXZ"()
  %t11 = add nsw i32 %t9, %t10
  store i32 %t11, ptr %v66, align 4
  %t12 = load i32, ptr %v66, align 4
  %t13 = mul nsw i32 %t12, 3
  %t14 = call i32 @"??$d_@$2UK@@7TV@@c@3D0GB@@0A@@0A@@@@H01@@@YAHXZ"()
  %t15 = add nsw i32 %t13, %t14
  store i32 %t15, ptr %v66, align 4
  %t16 = load i32, ptr %v66, align 4
  %t17 = mul nsw i32 %t16, 3
  %t18 = call i32 @"??$d_@$2UK@@7TV@@i@03@H01@@@YAHXZ"()
  %t19 = add nsw i32 %t17, %t18
  store i32 %t19, ptr %v66, align 4
  %t20 = load i32, ptr %v66, align 4
  %t21 = mul nsw i32 %t20, 3
  %t22 = call i32 @"??$d_@$2UL@@7TW@@i@01@@@@YAHXZ"()
  %t23 = add nsw i32 %t21, %t22
  store i32 %t23, ptr %v66, align 4
  %t24 = load i32, ptr %v66, align 4
  %t25 = mul nsw i32 %t24, 3
  %t26 = call i32 @"??$d_@$2UL@@7TW@@j@01@@@@YAHXZ"()
  %t27 = add nsw i32 %t25, %t26
  store i32 %t27, ptr %v66, align 4
  %t28 = load i32, ptr %v66, align 4
  %t29 = mul nsw i32 %t28, 3
  %t30 = call i32 @"??$d_@$2UM@@3TV@@7T2@c@3D0GB@@0A@@0A@@@@@7T2@i@02@@@@@@YAHXZ"()
  %t31 = add nsw i32 %t29, %t30
  store i32 %t31, ptr %v66, align 4
  %t32 = load i32, ptr %v66, align 4
  %t33 = mul nsw i32 %t32, 3
  %t34 = call i32 @"??$d_@$2UM@@3TV@@7T2@c@3D0A@@0A@@0A@@@@@7T2@33D0A@@0A@@0A@@@@@@@@@YAHXZ"()
  %t35 = add nsw i32 %t33, %t34
  store i32 %t35, ptr %v66, align 4
  %t36 = load i32, ptr %v66, align 4
  %t37 = mul nsw i32 %t36, 3
  %t38 = call i32 @"??$d_@$2UZ@@3UT@@2U2@F0A@@@2U2@F0A@@@@H02@@@YAHXZ"()
  %t39 = add nsw i32 %t37, %t38
  store i32 %t39, ptr %v66, align 4
  %t40 = load i32, ptr %v66, align 4
  %t41 = mul nsw i32 %t40, 3
  %t42 = call i32 @"??$d_@$2UZ@@3UT@@2U2@F0A@@@2U2@F0A@@@@H0A@@@@YAHXZ"()
  %t43 = add nsw i32 %t41, %t42
  store i32 %t43, ptr %v66, align 4
  %t44 = load i32, ptr %v66, align 4
  %t45 = mul nsw i32 %t44, 3
  %t46 = call i32 @"??$d_@$2UY@@3UA@@2U2@H00F01@@2U2@H0A@F0A@@@2U2@H0A@F0A@@@@@@@YAHXZ"()
  %t47 = add nsw i32 %t45, %t46
  store i32 %t47, ptr %v66, align 4
  %t48 = load i32, ptr %v66, align 4
  %t49 = mul nsw i32 %t48, 3
  %t50 = call i32 @"??$d_@$7TV@@c@3D00@01@02@@@@@YAHXZ"()
  %t51 = add nsw i32 %t49, %t50
  store i32 %t51, ptr %v66, align 4
  %t52 = load i32, ptr %v66, align 4
  %t53 = mul nsw i32 %t52, 3
  %t54 = call i32 @"??$d_@$7TU@@c@3D0GB@@0GC@@0A@@@@@@YAHXZ"()
  %t55 = add nsw i32 %t53, %t54
  store i32 %t55, ptr %v66, align 4
  %t56 = load i32, ptr %v66, align 4
  ret i32 %t56
}

define linkonce_odr dso_local i32 @"??$d_@$2UH@@H007TU@@i@0A@@H01@@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?calls@?1???$d_@$2UH@@H007TU@@i@0A@@H01@@@YAHXZ@4HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?calls@?1???$d_@$2UH@@H007TU@@i@0A@@H01@@@YAHXZ@4HA", align 4
  %t2 = load i32, ptr @"?calls@?1???$d_@$2UH@@H007TU@@i@0A@@H01@@@YAHXZ@4HA", align 4
  ret i32 %t2
}

$"??$d_@$2UH@@H007TU@@i@0A@@H01@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$d_@$2UH@@H007TU@@a@2UA@@H02F03@@H01@@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?calls@?1???$d_@$2UH@@H007TU@@a@2UA@@H02F03@@H01@@@YAHXZ@4HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?calls@?1???$d_@$2UH@@H007TU@@a@2UA@@H02F03@@H01@@@YAHXZ@4HA", align 4
  %t2 = load i32, ptr @"?calls@?1???$d_@$2UH@@H007TU@@a@2UA@@H02F03@@H01@@@YAHXZ@4HA", align 4
  ret i32 %t2
}

$"??$d_@$2UH@@H007TU@@a@2UA@@H02F03@@H01@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$d_@$2UH@@H007TU@@c@3D0GB@@0GC@@0A@@@@H01@@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?calls@?1???$d_@$2UH@@H007TU@@c@3D0GB@@0GC@@0A@@@@H01@@@YAHXZ@4HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?calls@?1???$d_@$2UH@@H007TU@@c@3D0GB@@0GC@@0A@@@@H01@@@YAHXZ@4HA", align 4
  %t2 = load i32, ptr @"?calls@?1???$d_@$2UH@@H007TU@@c@3D0GB@@0GC@@0A@@@@H01@@@YAHXZ@4HA", align 4
  ret i32 %t2
}

$"??$d_@$2UH@@H007TU@@c@3D0GB@@0GC@@0A@@@@H01@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$d_@$2UK@@7TV@@c@3D0GB@@0A@@0A@@@@H01@@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?calls@?1???$d_@$2UK@@7TV@@c@3D0GB@@0A@@0A@@@@H01@@@YAHXZ@4HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?calls@?1???$d_@$2UK@@7TV@@c@3D0GB@@0A@@0A@@@@H01@@@YAHXZ@4HA", align 4
  %t2 = load i32, ptr @"?calls@?1???$d_@$2UK@@7TV@@c@3D0GB@@0A@@0A@@@@H01@@@YAHXZ@4HA", align 4
  ret i32 %t2
}

$"??$d_@$2UK@@7TV@@c@3D0GB@@0A@@0A@@@@H01@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$d_@$2UK@@7TV@@i@03@H01@@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?calls@?1???$d_@$2UK@@7TV@@i@03@H01@@@YAHXZ@4HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?calls@?1???$d_@$2UK@@7TV@@i@03@H01@@@YAHXZ@4HA", align 4
  %t2 = load i32, ptr @"?calls@?1???$d_@$2UK@@7TV@@i@03@H01@@@YAHXZ@4HA", align 4
  ret i32 %t2
}

$"??$d_@$2UK@@7TV@@i@03@H01@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$d_@$2UL@@7TW@@i@01@@@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?calls@?1???$d_@$2UL@@7TW@@i@01@@@@YAHXZ@4HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?calls@?1???$d_@$2UL@@7TW@@i@01@@@@YAHXZ@4HA", align 4
  %t2 = load i32, ptr @"?calls@?1???$d_@$2UL@@7TW@@i@01@@@@YAHXZ@4HA", align 4
  ret i32 %t2
}

$"??$d_@$2UL@@7TW@@i@01@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$d_@$2UL@@7TW@@j@01@@@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?calls@?1???$d_@$2UL@@7TW@@j@01@@@@YAHXZ@4HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?calls@?1???$d_@$2UL@@7TW@@j@01@@@@YAHXZ@4HA", align 4
  %t2 = load i32, ptr @"?calls@?1???$d_@$2UL@@7TW@@j@01@@@@YAHXZ@4HA", align 4
  ret i32 %t2
}

$"??$d_@$2UL@@7TW@@j@01@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$d_@$2UM@@3TV@@7T2@c@3D0GB@@0A@@0A@@@@@7T2@i@02@@@@@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?calls@?1???$d_@$2UM@@3TV@@7T2@c@3D0GB@@0A@@0A@@@@@7T2@i@02@@@@@@YAHXZ@4HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?calls@?1???$d_@$2UM@@3TV@@7T2@c@3D0GB@@0A@@0A@@@@@7T2@i@02@@@@@@YAHXZ@4HA", align 4
  %t2 = load i32, ptr @"?calls@?1???$d_@$2UM@@3TV@@7T2@c@3D0GB@@0A@@0A@@@@@7T2@i@02@@@@@@YAHXZ@4HA", align 4
  ret i32 %t2
}

$"??$d_@$2UM@@3TV@@7T2@c@3D0GB@@0A@@0A@@@@@7T2@i@02@@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$d_@$2UM@@3TV@@7T2@c@3D0A@@0A@@0A@@@@@7T2@33D0A@@0A@@0A@@@@@@@@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?calls@?1???$d_@$2UM@@3TV@@7T2@c@3D0A@@0A@@0A@@@@@7T2@33D0A@@0A@@0A@@@@@@@@@YAHXZ@4HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?calls@?1???$d_@$2UM@@3TV@@7T2@c@3D0A@@0A@@0A@@@@@7T2@33D0A@@0A@@0A@@@@@@@@@YAHXZ@4HA", align 4
  %t2 = load i32, ptr @"?calls@?1???$d_@$2UM@@3TV@@7T2@c@3D0A@@0A@@0A@@@@@7T2@33D0A@@0A@@0A@@@@@@@@@YAHXZ@4HA", align 4
  ret i32 %t2
}

$"??$d_@$2UM@@3TV@@7T2@c@3D0A@@0A@@0A@@@@@7T2@33D0A@@0A@@0A@@@@@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$d_@$2UZ@@3UT@@2U2@F0A@@@2U2@F0A@@@@H02@@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?calls@?1???$d_@$2UZ@@3UT@@2U2@F0A@@@2U2@F0A@@@@H02@@@YAHXZ@4HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?calls@?1???$d_@$2UZ@@3UT@@2U2@F0A@@@2U2@F0A@@@@H02@@@YAHXZ@4HA", align 4
  %t2 = load i32, ptr @"?calls@?1???$d_@$2UZ@@3UT@@2U2@F0A@@@2U2@F0A@@@@H02@@@YAHXZ@4HA", align 4
  ret i32 %t2
}

$"??$d_@$2UZ@@3UT@@2U2@F0A@@@2U2@F0A@@@@H02@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$d_@$2UZ@@3UT@@2U2@F0A@@@2U2@F0A@@@@H0A@@@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?calls@?1???$d_@$2UZ@@3UT@@2U2@F0A@@@2U2@F0A@@@@H0A@@@@YAHXZ@4HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?calls@?1???$d_@$2UZ@@3UT@@2U2@F0A@@@2U2@F0A@@@@H0A@@@@YAHXZ@4HA", align 4
  %t2 = load i32, ptr @"?calls@?1???$d_@$2UZ@@3UT@@2U2@F0A@@@2U2@F0A@@@@H0A@@@@YAHXZ@4HA", align 4
  ret i32 %t2
}

$"??$d_@$2UZ@@3UT@@2U2@F0A@@@2U2@F0A@@@@H0A@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$d_@$2UY@@3UA@@2U2@H00F01@@2U2@H0A@F0A@@@2U2@H0A@F0A@@@@@@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?calls@?1???$d_@$2UY@@3UA@@2U2@H00F01@@2U2@H0A@F0A@@@2U2@H0A@F0A@@@@@@@YAHXZ@4HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?calls@?1???$d_@$2UY@@3UA@@2U2@H00F01@@2U2@H0A@F0A@@@2U2@H0A@F0A@@@@@@@YAHXZ@4HA", align 4
  %t2 = load i32, ptr @"?calls@?1???$d_@$2UY@@3UA@@2U2@H00F01@@2U2@H0A@F0A@@@2U2@H0A@F0A@@@@@@@YAHXZ@4HA", align 4
  ret i32 %t2
}

$"??$d_@$2UY@@3UA@@2U2@H00F01@@2U2@H0A@F0A@@@2U2@H0A@F0A@@@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$d_@$7TV@@c@3D00@01@02@@@@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?calls@?1???$d_@$7TV@@c@3D00@01@02@@@@@YAHXZ@4HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?calls@?1???$d_@$7TV@@c@3D00@01@02@@@@@YAHXZ@4HA", align 4
  %t2 = load i32, ptr @"?calls@?1???$d_@$7TV@@c@3D00@01@02@@@@@YAHXZ@4HA", align 4
  ret i32 %t2
}

$"??$d_@$7TV@@c@3D00@01@02@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$d_@$7TU@@c@3D0GB@@0GC@@0A@@@@@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?calls@?1???$d_@$7TU@@c@3D0GB@@0GC@@0A@@@@@@YAHXZ@4HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?calls@?1???$d_@$7TU@@c@3D0GB@@0GC@@0A@@@@@@YAHXZ@4HA", align 4
  %t2 = load i32, ptr @"?calls@?1???$d_@$7TU@@c@3D0GB@@0GC@@0A@@@@@@YAHXZ@4HA", align 4
  ret i32 %t2
}

$"??$d_@$7TU@@c@3D0GB@@0GC@@0A@@@@@@YAHXZ" = comdat any

$"?calls@?1???$d_@$2UH@@H007TU@@i@0A@@H01@@@YAHXZ@4HA" = comdat any

@"?calls@?1???$d_@$2UH@@H007TU@@i@0A@@H01@@@YAHXZ@4HA" = linkonce_odr dso_local global i32 16, comdat, align 4

$"?calls@?1???$d_@$2UH@@H007TU@@a@2UA@@H02F03@@H01@@@YAHXZ@4HA" = comdat any

@"?calls@?1???$d_@$2UH@@H007TU@@a@2UA@@H02F03@@H01@@@YAHXZ@4HA" = linkonce_odr dso_local global i32 16, comdat, align 4

$"?calls@?1???$d_@$2UH@@H007TU@@c@3D0GB@@0GC@@0A@@@@H01@@@YAHXZ@4HA" = comdat any

@"?calls@?1???$d_@$2UH@@H007TU@@c@3D0GB@@0GC@@0A@@@@H01@@@YAHXZ@4HA" = linkonce_odr dso_local global i32 16, comdat, align 4

$"?calls@?1???$d_@$2UK@@7TV@@c@3D0GB@@0A@@0A@@@@H01@@@YAHXZ@4HA" = comdat any

@"?calls@?1???$d_@$2UK@@7TV@@c@3D0GB@@0A@@0A@@@@H01@@@YAHXZ@4HA" = linkonce_odr dso_local global i32 8, comdat, align 4

$"?calls@?1???$d_@$2UK@@7TV@@i@03@H01@@@YAHXZ@4HA" = comdat any

@"?calls@?1???$d_@$2UK@@7TV@@i@03@H01@@@YAHXZ@4HA" = linkonce_odr dso_local global i32 8, comdat, align 4

$"?calls@?1???$d_@$2UL@@7TW@@i@01@@@@YAHXZ@4HA" = comdat any

@"?calls@?1???$d_@$2UL@@7TW@@i@01@@@@YAHXZ@4HA" = linkonce_odr dso_local global i32 4, comdat, align 4

$"?calls@?1???$d_@$2UL@@7TW@@j@01@@@@YAHXZ@4HA" = comdat any

@"?calls@?1???$d_@$2UL@@7TW@@j@01@@@@YAHXZ@4HA" = linkonce_odr dso_local global i32 4, comdat, align 4

$"?calls@?1???$d_@$2UM@@3TV@@7T2@c@3D0GB@@0A@@0A@@@@@7T2@i@02@@@@@@YAHXZ@4HA" = comdat any

@"?calls@?1???$d_@$2UM@@3TV@@7T2@c@3D0GB@@0A@@0A@@@@@7T2@i@02@@@@@@YAHXZ@4HA" = linkonce_odr dso_local global i32 8, comdat, align 4

$"?calls@?1???$d_@$2UM@@3TV@@7T2@c@3D0A@@0A@@0A@@@@@7T2@33D0A@@0A@@0A@@@@@@@@@YAHXZ@4HA" = comdat any

@"?calls@?1???$d_@$2UM@@3TV@@7T2@c@3D0A@@0A@@0A@@@@@7T2@33D0A@@0A@@0A@@@@@@@@@YAHXZ@4HA" = linkonce_odr dso_local global i32 8, comdat, align 4

$"?calls@?1???$d_@$2UZ@@3UT@@2U2@F0A@@@2U2@F0A@@@@H02@@@YAHXZ@4HA" = comdat any

@"?calls@?1???$d_@$2UZ@@3UT@@2U2@F0A@@@2U2@F0A@@@@H02@@@YAHXZ@4HA" = linkonce_odr dso_local global i32 40, comdat, align 4

$"?calls@?1???$d_@$2UZ@@3UT@@2U2@F0A@@@2U2@F0A@@@@H0A@@@@YAHXZ@4HA" = comdat any

@"?calls@?1???$d_@$2UZ@@3UT@@2U2@F0A@@@2U2@F0A@@@@H0A@@@@YAHXZ@4HA" = linkonce_odr dso_local global i32 40, comdat, align 4

$"?calls@?1???$d_@$2UY@@3UA@@2U2@H00F01@@2U2@H0A@F0A@@@2U2@H0A@F0A@@@@@@@YAHXZ@4HA" = comdat any

@"?calls@?1???$d_@$2UY@@3UA@@2U2@H00F01@@2U2@H0A@F0A@@@2U2@H0A@F0A@@@@@@@YAHXZ@4HA" = linkonce_odr dso_local global i32 24, comdat, align 4

$"?calls@?1???$d_@$7TV@@c@3D00@01@02@@@@@YAHXZ@4HA" = comdat any

@"?calls@?1???$d_@$7TV@@c@3D00@01@02@@@@@YAHXZ@4HA" = linkonce_odr dso_local global i32 4, comdat, align 4

$"?calls@?1???$d_@$7TU@@c@3D0GB@@0GC@@0A@@@@@@YAHXZ@4HA" = comdat any

@"?calls@?1???$d_@$7TU@@c@3D0GB@@0GC@@0A@@@@@@YAHXZ@4HA" = linkonce_odr dso_local global i32 8, comdat, align 4

