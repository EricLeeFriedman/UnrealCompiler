target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [1 x i8], align 1
  %m7 = alloca [1 x i8], align 1
  %m8 = alloca [1 x i8], align 1
  %m9 = alloca [1 x i8], align 1
  %m10 = alloca [1 x i8], align 1
  %m11 = alloca [1 x i8], align 1
  %m12 = alloca [1 x i8], align 1
  %m13 = alloca [1 x i8], align 1
  %m14 = alloca [1 x i8], align 1
  %m15 = alloca [1 x i8], align 1
  %m16 = alloca [1 x i8], align 1
  %m17 = alloca [1 x i8], align 1
  %m18 = alloca [1 x i8], align 1
  %m19 = alloca [1 x i8], align 1
  %m20 = alloca [1 x i8], align 1
  %m21 = alloca [1 x i8], align 1
  %v52 = alloca i32, align 4
  %v53 = alloca i32, align 4
  %v54 = alloca i32, align 4
  %t0 = call i32 @"??$size@$MH0A@@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"??$size@$MD0A@@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"??$size@$M_J0A@@@YAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  store i32 %t6, ptr %v52, align 4
  store i32 1, ptr @"?n@?$val@$MH0A@@@2HA", align 4
  store i32 2, ptr @"?n@?$val@$MI0A@@@2HA", align 4
  %t7 = load i8, ptr %m0, align 1
  %t8 = load i8, ptr %m1, align 1
  %t9 = call i32 @"??$same@U?$val@$MH0A@@@U?$val@$MI0A@@@@@YAHU?$val@$MH0A@@@U?$val@$MI0A@@@@Z"(i8 %t7, i8 %t8)
  %t10 = load i8, ptr %m2, align 1
  %t11 = load i8, ptr %m3, align 1
  %t12 = call i32 @"??$same@U?$val@$MH0A@@@U?$val@$M_N0A@@@@@YAHU?$val@$MH0A@@@U?$val@$M_N0A@@@@Z"(i8 %t10, i8 %t11)
  %t13 = add nsw i32 %t9, %t12
  %t14 = load i8, ptr %m4, align 1
  %t15 = load i8, ptr %m5, align 1
  %t16 = call i32 @"??$same@U?$val@$MH0A@@@U?$val@$MW4E@@0A@@@@@YAHU?$val@$MH0A@@@U?$val@$MW4E@@0A@@@@Z"(i8 %t14, i8 %t15)
  %t17 = add nsw i32 %t13, %t16
  %t18 = load i8, ptr %m6, align 1
  %t19 = load i8, ptr %m7, align 1
  %t20 = call i32 @"??$same@U?$val@$MH0A@@@U?$val@$MJ0A@@@@@YAHU?$val@$MH0A@@@U?$val@$MJ0A@@@@Z"(i8 %t18, i8 %t19)
  %t21 = add nsw i32 %t17, %t20
  %t22 = load i8, ptr %m8, align 1
  %t23 = load i8, ptr %m9, align 1
  %t24 = call i32 @"??$same@U?$val@$M_J0A@@@U?$val@$MJ0A@@@@@YAHU?$val@$M_J0A@@@U?$val@$MJ0A@@@@Z"(i8 %t22, i8 %t23)
  %t25 = add nsw i32 %t21, %t24
  %t26 = load i8, ptr %m10, align 1
  %t27 = load i8, ptr %m11, align 1
  %t28 = call i32 @"??$same@U?$vals@$MH0A@$MH00@@U?$vals@$MH0A@$MI00@@@@YAHU?$vals@$MH0A@$MH00@@U?$vals@$MH0A@$MI00@@@Z"(i8 %t26, i8 %t27)
  %t29 = add nsw i32 %t25, %t28
  %t30 = load i8, ptr %m12, align 1
  %t31 = load i8, ptr %m13, align 1
  %t32 = call i32 @"??$same@U?$val@$MH0A@@@U?$val@$MI0A@@@@@YAHU?$val@$MH0A@@@U?$val@$MI0A@@@@Z"(i8 %t30, i8 %t31)
  %t33 = add nsw i32 %t29, %t32
  store i32 %t33, ptr %v53, align 4
  %t34 = load i8, ptr %m14, align 1
  %t35 = load i8, ptr %m15, align 1
  %t36 = call i32 @"??$same@U?$val@$MH0A@@@@@YAHU?$val@$MH0A@@@0@Z"(i8 %t34, i8 %t35)
  %t37 = load i8, ptr %m16, align 1
  %t38 = load i8, ptr %m17, align 1
  %t39 = call i32 @"??$same@U?$val@$MH0A@@@@@YAHU?$val@$MH0A@@@0@Z"(i8 %t37, i8 %t38)
  %t40 = add nsw i32 %t36, %t39
  %t41 = load i8, ptr %m18, align 1
  %t42 = load i8, ptr %m19, align 1
  %t43 = call i32 @"??$same@U?$typed@I$0A@@@@@YAHU?$typed@I$0A@@@0@Z"(i8 %t41, i8 %t42)
  %t44 = add nsw i32 %t40, %t43
  %t45 = load i8, ptr %m20, align 1
  %t46 = load i8, ptr %m21, align 1
  %t47 = call i32 @"??$same@U?$vals@$MH0A@$MI00@@@@YAHU?$vals@$MH0A@$MI00@@0@Z"(i8 %t45, i8 %t46)
  %t48 = add nsw i32 %t44, %t47
  store i32 %t48, ptr %v54, align 4
  %t49 = load i32, ptr %v52, align 4
  %t50 = load i32, ptr @"?n@?$val@$MH0A@@@2HA", align 4
  %t51 = mul nsw i32 %t50, 1000
  %t52 = add nsw i32 %t49, %t51
  %t53 = load i32, ptr %v53, align 4
  %t54 = mul nsw i32 %t53, 10000
  %t55 = add nsw i32 %t52, %t54
  %t56 = load i32, ptr %v54, align 4
  %t57 = mul nsw i32 %t56, 100000
  %t58 = add nsw i32 %t55, %t57
  ret i32 %t58
}

define linkonce_odr dso_local i32 @"??$size@$MH0A@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 4 to i32
  ret i32 %t0
}

$"??$size@$MH0A@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$size@$MD0A@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$size@$MD0A@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$size@$M_J0A@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 8 to i32
  ret i32 %t0
}

$"??$size@$M_J0A@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$same@U?$val@$MH0A@@@U?$val@$MI0A@@@@@YAHU?$val@$MH0A@@@U?$val@$MI0A@@@@Z"(i8 %a0, i8 %a1) comdat {
L0:
  %v13 = alloca [1 x i8], align 1
  %v14 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v13, align 1
  store i8 %a1, ptr %v14, align 1
  ret i32 0
}

$"??$same@U?$val@$MH0A@@@U?$val@$MI0A@@@@@YAHU?$val@$MH0A@@@U?$val@$MI0A@@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$same@U?$val@$MH0A@@@U?$val@$M_N0A@@@@@YAHU?$val@$MH0A@@@U?$val@$M_N0A@@@@Z"(i8 %a0, i8 %a1) comdat {
L0:
  %v13 = alloca [1 x i8], align 1
  %v14 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v13, align 1
  store i8 %a1, ptr %v14, align 1
  ret i32 0
}

$"??$same@U?$val@$MH0A@@@U?$val@$M_N0A@@@@@YAHU?$val@$MH0A@@@U?$val@$M_N0A@@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$same@U?$val@$MH0A@@@U?$val@$MW4E@@0A@@@@@YAHU?$val@$MH0A@@@U?$val@$MW4E@@0A@@@@Z"(i8 %a0, i8 %a1) comdat {
L0:
  %v13 = alloca [1 x i8], align 1
  %v14 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v13, align 1
  store i8 %a1, ptr %v14, align 1
  ret i32 0
}

$"??$same@U?$val@$MH0A@@@U?$val@$MW4E@@0A@@@@@YAHU?$val@$MH0A@@@U?$val@$MW4E@@0A@@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$same@U?$val@$MH0A@@@U?$val@$MJ0A@@@@@YAHU?$val@$MH0A@@@U?$val@$MJ0A@@@@Z"(i8 %a0, i8 %a1) comdat {
L0:
  %v13 = alloca [1 x i8], align 1
  %v14 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v13, align 1
  store i8 %a1, ptr %v14, align 1
  ret i32 0
}

$"??$same@U?$val@$MH0A@@@U?$val@$MJ0A@@@@@YAHU?$val@$MH0A@@@U?$val@$MJ0A@@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$same@U?$val@$M_J0A@@@U?$val@$MJ0A@@@@@YAHU?$val@$M_J0A@@@U?$val@$MJ0A@@@@Z"(i8 %a0, i8 %a1) comdat {
L0:
  %v13 = alloca [1 x i8], align 1
  %v14 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v13, align 1
  store i8 %a1, ptr %v14, align 1
  ret i32 0
}

$"??$same@U?$val@$M_J0A@@@U?$val@$MJ0A@@@@@YAHU?$val@$M_J0A@@@U?$val@$MJ0A@@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$same@U?$vals@$MH0A@$MH00@@U?$vals@$MH0A@$MI00@@@@YAHU?$vals@$MH0A@$MH00@@U?$vals@$MH0A@$MI00@@@Z"(i8 %a0, i8 %a1) comdat {
L0:
  %v13 = alloca [1 x i8], align 1
  %v14 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v13, align 1
  store i8 %a1, ptr %v14, align 1
  ret i32 0
}

$"??$same@U?$vals@$MH0A@$MH00@@U?$vals@$MH0A@$MI00@@@@YAHU?$vals@$MH0A@$MH00@@U?$vals@$MH0A@$MI00@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$same@U?$val@$MH0A@@@@@YAHU?$val@$MH0A@@@0@Z"(i8 %a0, i8 %a1) comdat {
L0:
  %v18 = alloca [1 x i8], align 1
  %v19 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v18, align 1
  store i8 %a1, ptr %v19, align 1
  ret i32 1
}

$"??$same@U?$val@$MH0A@@@@@YAHU?$val@$MH0A@@@0@Z" = comdat any

define linkonce_odr dso_local i32 @"??$same@U?$typed@I$0A@@@@@YAHU?$typed@I$0A@@@0@Z"(i8 %a0, i8 %a1) comdat {
L0:
  %v18 = alloca [1 x i8], align 1
  %v19 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v18, align 1
  store i8 %a1, ptr %v19, align 1
  ret i32 1
}

$"??$same@U?$typed@I$0A@@@@@YAHU?$typed@I$0A@@@0@Z" = comdat any

define linkonce_odr dso_local i32 @"??$same@U?$vals@$MH0A@$MI00@@@@YAHU?$vals@$MH0A@$MI00@@0@Z"(i8 %a0, i8 %a1) comdat {
L0:
  %v18 = alloca [1 x i8], align 1
  %v19 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v18, align 1
  store i8 %a1, ptr %v19, align 1
  ret i32 1
}

$"??$same@U?$vals@$MH0A@$MI00@@@@YAHU?$vals@$MH0A@$MI00@@0@Z" = comdat any

$"?n@?$val@$MH0A@@@2HA" = comdat any

@"?n@?$val@$MH0A@@@2HA" = linkonce_odr dso_local global [4 x i8] c"\00\00\00\00", comdat, align 4

$"?n@?$val@$MI0A@@@2HA" = comdat any

@"?n@?$val@$MI0A@@@2HA" = linkonce_odr dso_local global [4 x i8] c"\00\00\00\00", comdat, align 4

