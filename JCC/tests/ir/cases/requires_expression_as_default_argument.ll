target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v72 = alloca i32, align 4
  store i32 0, ptr %v72, align 4
  %t0 = load i32, ptr %v72, align 4
  %t1 = mul nsw i32 %t0, 3
  %t2 = call i32 @"??$e1@UPu@@$00@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v72, align 4
  %t4 = load i32, ptr %v72, align 4
  %t5 = mul nsw i32 %t4, 3
  %t6 = call i32 @"??$e2@UPu@@$00@@YAHH@Z"(i32 1)
  %t7 = add nsw i32 %t5, %t6
  store i32 %t7, ptr %v72, align 4
  %t8 = load i32, ptr %v72, align 4
  %t9 = mul nsw i32 %t8, 3
  %t10 = call i32 @"??$e3@UPu@@$00@@YAHXZ"()
  %t11 = add nsw i32 %t9, %t10
  store i32 %t11, ptr %v72, align 4
  %t12 = load i32, ptr %v72, align 4
  %t13 = mul nsw i32 %t12, 3
  %t14 = call i32 @"??$e4@UPu@@$00@@YAHXZ"()
  %t15 = add nsw i32 %t13, %t14
  store i32 %t15, ptr %v72, align 4
  %t16 = load i32, ptr %v72, align 4
  %t17 = mul nsw i32 %t16, 3
  %t18 = call i32 @"??$e5@UPu@@$00@@YAHXZ"()
  %t19 = add nsw i32 %t17, %t18
  store i32 %t19, ptr %v72, align 4
  %t20 = load i32, ptr %v72, align 4
  %t21 = mul nsw i32 %t20, 3
  %t22 = call i32 @"??$e6@UPu@@$00@@YAHXZ"()
  %t23 = add nsw i32 %t21, %t22
  store i32 %t23, ptr %v72, align 4
  %t24 = load i32, ptr %v72, align 4
  %t25 = mul nsw i32 %t24, 3
  %t26 = add nsw i32 %t25, 2
  store i32 %t26, ptr %v72, align 4
  %t27 = load i32, ptr %v72, align 4
  %t28 = mul nsw i32 %t27, 3
  %t29 = call i32 @"??$e1@H$0A@@@YAHXZ"()
  %t30 = add nsw i32 %t28, %t29
  store i32 %t30, ptr %v72, align 4
  %t31 = load i32, ptr %v72, align 4
  %t32 = mul nsw i32 %t31, 3
  %t33 = add nsw i32 %t32, 1
  store i32 %t33, ptr %v72, align 4
  %t34 = load i32, ptr %v72, align 4
  %t35 = mul nsw i32 %t34, 3
  %t36 = call i32 @"??$e7@UPu@@$00@F@@SAHXZ"()
  %t37 = add nsw i32 %t35, %t36
  store i32 %t37, ptr %v72, align 4
  %t38 = load i32, ptr %v72, align 4
  %t39 = mul nsw i32 %t38, 3
  %t40 = call i32 @"??$e8@UPu@@$00@F@@SAHXZ"()
  %t41 = add nsw i32 %t39, %t40
  store i32 %t41, ptr %v72, align 4
  %t42 = load i32, ptr %v72, align 4
  ret i32 %t42
}

define linkonce_odr dso_local i32 @"??$e1@UPu@@$00@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$e1@UPu@@$00@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$e2@UPu@@$00@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v24 = alloca i32, align 4
  store i32 %a0, ptr %v24, align 4
  %t0 = zext i1 true to i32
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"??$e2@UPu@@$00@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$e3@UPu@@$00@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$e3@UPu@@$00@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$e4@UPu@@$00@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$e4@UPu@@$00@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$e5@UPu@@$00@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$e5@UPu@@$00@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$e6@UPu@@$00@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$e6@UPu@@$00@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$e1@H$0A@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$e1@H$0A@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$e7@UPu@@$00@F@@SAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$e7@UPu@@$00@F@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$e8@UPu@@$00@F@@SAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$e8@UPu@@$00@F@@SAHXZ" = comdat any

