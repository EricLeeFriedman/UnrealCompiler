target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?less@strong_ordering@std@@2U12@B" = comdat any

@"?less@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\FF", comdat, align 1

$"?equal@strong_ordering@std@@2U12@B" = comdat any

@"?equal@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

$"?equivalent@strong_ordering@std@@2U12@B" = comdat any

@"?equivalent@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

$"?greater@strong_ordering@std@@2U12@B" = comdat any

@"?greater@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\01", comdat, align 1

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v81 = alloca [4 x i8], align 4
  %v82 = alloca [4 x i8], align 4
  %v83 = alloca i32, align 4
  store i32 1, ptr %v81, align 4
  store i32 1, ptr %v82, align 4
  store i32 2, ptr %v82, align 4
  %t0 = call i32 @"??$k@U?$it@U?$ab@H@@@@@@YAHXZ"()
  store i32 %t0, ptr %v83, align 4
  %t1 = load i32, ptr %v83, align 4
  %t2 = mul nsw i32 %t1, 4
  %t3 = call i32 @"??$k@U?$it@Uac@@@@@@YAHXZ"()
  %t4 = add nsw i32 %t2, %t3
  store i32 %t4, ptr %v83, align 4
  %t5 = load i32, ptr %v83, align 4
  %t6 = mul nsw i32 %t5, 4
  %t7 = call i32 @"??$k@Uit2@@@@YAHXZ"()
  %t8 = add nsw i32 %t6, %t7
  store i32 %t8, ptr %v83, align 4
  %t9 = load i32, ptr %v83, align 4
  %t10 = mul nsw i32 %t9, 4
  %t11 = call i32 @"??$k@Uit3@@@@YAHXZ"()
  %t12 = add nsw i32 %t10, %t11
  store i32 %t12, ptr %v83, align 4
  %t13 = load i32, ptr %v83, align 4
  %t14 = mul nsw i32 %t13, 4
  %t15 = call i32 @"??$k@Uit4@@@@YAHXZ"()
  %t16 = add nsw i32 %t14, %t15
  store i32 %t16, ptr %v83, align 4
  %t17 = load i32, ptr %v83, align 4
  %t18 = mul nsw i32 %t17, 4
  %t19 = call i32 @"??$k@U?$it5@U?$ab@H@@@@@@YAHXZ"()
  %t20 = add nsw i32 %t18, %t19
  store i32 %t20, ptr %v83, align 4
  %t21 = load i32, ptr %v83, align 4
  %t22 = mul nsw i32 %t21, 4
  %t23 = call i32 @"??$k@U?$it5@Uac@@@@@@YAHXZ"()
  %t24 = add nsw i32 %t22, %t23
  store i32 %t24, ptr %v83, align 4
  %t25 = load i32, ptr %v83, align 4
  %t26 = mul nsw i32 %t25, 4
  %t27 = call i32 @"??$k@V?$it6@Uac@@@@@@YAHXZ"()
  %t28 = add nsw i32 %t26, %t27
  store i32 %t28, ptr %v83, align 4
  %t29 = load i32, ptr %v83, align 4
  %t30 = mul nsw i32 %t29, 4
  %t31 = call i32 @"??$k@V?$it6@U?$ab@H@@@@@@YAHXZ"()
  %t32 = add nsw i32 %t30, %t31
  store i32 %t32, ptr %v83, align 4
  %t33 = load i32, ptr %v83, align 4
  %t34 = mul nsw i32 %t33, 4
  %t35 = load i32, ptr %v81, align 4
  %t36 = load i32, ptr %v82, align 4
  %t37 = icmp eq i32 %t35, %t36
  br i1 %t37, label %L3, label %L1
L3:
  store i8 1, ptr %m0, align 1
  br label %L2
  br label %L1
L1:
  store i8 0, ptr %m0, align 1
  br label %L2
  br label %L2
L2:
  %t38 = load i8, ptr %m0, align 1
  %t39 = icmp ne i8 %t38, 0
  %t40 = zext i1 %t39 to i32
  %t41 = add nsw i32 %t34, %t40
  %t42 = load i32, ptr %v81, align 4
  %t43 = load i32, ptr %v81, align 4
  %t44 = icmp eq i32 %t42, %t43
  br i1 %t44, label %L6, label %L4
L6:
  store i8 1, ptr %m1, align 1
  br label %L5
  br label %L4
L4:
  store i8 0, ptr %m1, align 1
  br label %L5
  br label %L5
L5:
  %t45 = load i8, ptr %m1, align 1
  %t46 = icmp ne i8 %t45, 0
  %t47 = zext i1 %t46 to i32
  %t48 = mul nsw i32 2, %t47
  %t49 = add nsw i32 %t41, %t48
  ret i32 %t49
}

define linkonce_odr dso_local i32 @"??$k@U?$it@U?$ab@H@@@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  ret i32 %t3
}

$"??$k@U?$it@U?$ab@H@@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@U?$it@Uac@@@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  ret i32 %t3
}

$"??$k@U?$it@Uac@@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@Uit2@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  ret i32 %t3
}

$"??$k@Uit2@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@Uit3@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  ret i32 %t3
}

$"??$k@Uit3@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@Uit4@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  ret i32 %t3
}

$"??$k@Uit4@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@U?$it5@U?$ab@H@@@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  ret i32 %t3
}

$"??$k@U?$it5@U?$ab@H@@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@U?$it5@Uac@@@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  ret i32 %t3
}

$"??$k@U?$it5@Uac@@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@V?$it6@Uac@@@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  ret i32 %t3
}

$"??$k@V?$it6@Uac@@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@V?$it6@U?$ab@H@@@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  ret i32 %t3
}

$"??$k@V?$it6@U?$ab@H@@@@@@YAHXZ" = comdat any

