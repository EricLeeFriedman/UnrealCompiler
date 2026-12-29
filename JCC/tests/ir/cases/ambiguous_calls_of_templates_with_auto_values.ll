target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$all@U?$Int@$06@@@@YAHH@Z"(i32 0)
  %t1 = call i32 @"??$all@U?$Auto@$MH06@@@@YAHH@Z"(i32 0)
  %t2 = mul nsw i32 %t1, 7
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$all@U?$Autos@$MH06@@@@YAHH@Z"(i32 0)
  %t5 = mul nsw i32 %t4, 49
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$all@U?$Auto@$MD0GB@@@@@YAHH@Z"(i32 0)
  %t8 = mul nsw i32 %t7, 343
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"??$all@U?$Int@$06@@@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v87 = alloca i32, align 4
  %v90 = alloca i32, align 4
  store i32 %a0, ptr %v87, align 4
  store i32 0, ptr %v90, align 4
  %t0 = load i32, ptr %v90, align 4
  %t1 = mul nsw i32 %t0, 5
  %t2 = add nsw i32 %t1, 4
  store i32 %t2, ptr %v90, align 4
  %t3 = load i32, ptr %v90, align 4
  %t4 = mul nsw i32 %t3, 5
  %t5 = add nsw i32 %t4, 4
  store i32 %t5, ptr %v90, align 4
  %t6 = load i32, ptr %v90, align 4
  %t7 = mul nsw i32 %t6, 5
  %t8 = add nsw i32 %t7, 4
  store i32 %t8, ptr %v90, align 4
  %t9 = load i32, ptr %v90, align 4
  %t10 = mul nsw i32 %t9, 5
  %t11 = load i32, ptr %v87, align 4
  %t12 = call i8 @"??$made@U?$Int@$06@@H@@YA?AU?$Int@$06@@H@Z"(i32 %t11)
  store i8 %t12, ptr %m0, align 1
  %t13 = call i32 @"??$k@UInt@@$06@@YAHAEBU?$Int@$06@@J@Z"(ptr %m0, i32 0)
  %t14 = add nsw i32 %t10, %t13
  store i32 %t14, ptr %v90, align 4
  %t15 = load i32, ptr %v90, align 4
  %t16 = mul nsw i32 %t15, 5
  %t17 = load i32, ptr %v87, align 4
  %t18 = call i8 @"??$made@U?$Int@$06@@H@@YA?AU?$Int@$06@@H@Z"(i32 %t17)
  store i8 %t18, ptr %m1, align 1
  %t19 = load i8, ptr %m1, align 1
  %t20 = call i32 @"??$m@UInt@@$MH06@@YAHU?$Int@$06@@@Z"(i8 %t19)
  %t21 = add nsw i32 %t16, %t20
  store i32 %t21, ptr %v90, align 4
  %t22 = load i32, ptr %v90, align 4
  ret i32 %t22
}

$"??$all@U?$Int@$06@@@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$all@U?$Auto@$MH06@@@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v87 = alloca i32, align 4
  %v90 = alloca i32, align 4
  store i32 %a0, ptr %v87, align 4
  store i32 0, ptr %v90, align 4
  %t0 = load i32, ptr %v90, align 4
  %t1 = mul nsw i32 %t0, 5
  %t2 = add nsw i32 %t1, 4
  store i32 %t2, ptr %v90, align 4
  %t3 = load i32, ptr %v90, align 4
  %t4 = mul nsw i32 %t3, 5
  %t5 = add nsw i32 %t4, 4
  store i32 %t5, ptr %v90, align 4
  %t6 = load i32, ptr %v90, align 4
  %t7 = mul nsw i32 %t6, 5
  %t8 = add nsw i32 %t7, 4
  store i32 %t8, ptr %v90, align 4
  %t9 = load i32, ptr %v90, align 4
  %t10 = mul nsw i32 %t9, 5
  %t11 = load i32, ptr %v87, align 4
  %t12 = call i8 @"??$made@U?$Auto@$MH06@@H@@YA?AU?$Auto@$MH06@@H@Z"(i32 %t11)
  store i8 %t12, ptr %m0, align 1
  %t13 = call i32 @"??$k@UAuto@@$06@@YAHAEBU?$Auto@$MH06@@J@Z"(ptr %m0, i32 0)
  %t14 = add nsw i32 %t10, %t13
  store i32 %t14, ptr %v90, align 4
  %t15 = load i32, ptr %v90, align 4
  %t16 = mul nsw i32 %t15, 5
  %t17 = load i32, ptr %v87, align 4
  %t18 = call i8 @"??$made@U?$Auto@$MH06@@H@@YA?AU?$Auto@$MH06@@H@Z"(i32 %t17)
  store i8 %t18, ptr %m1, align 1
  %t19 = load i8, ptr %m1, align 1
  %t20 = call i32 @"??$m@UAuto@@$MH06@@YAHU?$Auto@$MH06@@@Z"(i8 %t19)
  %t21 = add nsw i32 %t16, %t20
  store i32 %t21, ptr %v90, align 4
  %t22 = load i32, ptr %v90, align 4
  ret i32 %t22
}

$"??$all@U?$Auto@$MH06@@@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$all@U?$Autos@$MH06@@@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v87 = alloca i32, align 4
  %v90 = alloca i32, align 4
  store i32 %a0, ptr %v87, align 4
  store i32 0, ptr %v90, align 4
  %t0 = load i32, ptr %v90, align 4
  %t1 = mul nsw i32 %t0, 5
  %t2 = load i32, ptr %v87, align 4
  %t3 = call i8 @"??$made@U?$Autos@$MH06@@H@@YA?AU?$Autos@$MH06@@H@Z"(i32 %t2)
  store i8 %t3, ptr %m0, align 1
  %t4 = call i32 @"??$f@UAutos@@$06@@YAHAEBU?$Autos@$MH06@@H@Z"(ptr %m0, i32 0)
  %t5 = add nsw i32 %t1, %t4
  store i32 %t5, ptr %v90, align 4
  %t6 = load i32, ptr %v90, align 4
  %t7 = mul nsw i32 %t6, 5
  %t8 = add nsw i32 %t7, 4
  store i32 %t8, ptr %v90, align 4
  %t9 = load i32, ptr %v90, align 4
  %t10 = mul nsw i32 %t9, 5
  %t11 = add nsw i32 %t10, 4
  store i32 %t11, ptr %v90, align 4
  %t12 = load i32, ptr %v90, align 4
  %t13 = mul nsw i32 %t12, 5
  %t14 = load i32, ptr %v87, align 4
  %t15 = call i8 @"??$made@U?$Autos@$MH06@@H@@YA?AU?$Autos@$MH06@@H@Z"(i32 %t14)
  store i8 %t15, ptr %m1, align 1
  %t16 = load i8, ptr %m1, align 1
  %t17 = call i32 @"??$k@UAutos@@$06@@YAHU?$Autos@$MH06@@@Z"(i8 %t16)
  %t18 = add nsw i32 %t13, %t17
  store i32 %t18, ptr %v90, align 4
  %t19 = load i32, ptr %v90, align 4
  %t20 = mul nsw i32 %t19, 5
  %t21 = load i32, ptr %v87, align 4
  %t22 = call i8 @"??$made@U?$Autos@$MH06@@H@@YA?AU?$Autos@$MH06@@H@Z"(i32 %t21)
  store i8 %t22, ptr %m2, align 1
  %t23 = load i8, ptr %m2, align 1
  %t24 = call i32 @"??$m@UAutos@@$MH06@@YAHU?$Autos@$MH06@@@Z"(i8 %t23)
  %t25 = add nsw i32 %t20, %t24
  store i32 %t25, ptr %v90, align 4
  %t26 = load i32, ptr %v90, align 4
  ret i32 %t26
}

$"??$all@U?$Autos@$MH06@@@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$all@U?$Auto@$MD0GB@@@@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v87 = alloca i32, align 4
  %v90 = alloca i32, align 4
  store i32 %a0, ptr %v87, align 4
  store i32 0, ptr %v90, align 4
  %t0 = load i32, ptr %v90, align 4
  %t1 = mul nsw i32 %t0, 5
  %t2 = load i32, ptr %v87, align 4
  %t3 = call i8 @"??$made@U?$Auto@$MD0GB@@@H@@YA?AU?$Auto@$MD0GB@@@H@Z"(i32 %t2)
  store i8 %t3, ptr %m0, align 1
  %t4 = load i8, ptr %m0, align 1
  %t5 = call i32 @"??$f@UAuto@@$MD0GB@@@YAHU?$Auto@$MD0GB@@@@Z"(i8 %t4)
  %t6 = add nsw i32 %t1, %t5
  store i32 %t6, ptr %v90, align 4
  %t7 = load i32, ptr %v90, align 4
  %t8 = mul nsw i32 %t7, 5
  %t9 = add nsw i32 %t8, 4
  store i32 %t9, ptr %v90, align 4
  %t10 = load i32, ptr %v90, align 4
  %t11 = mul nsw i32 %t10, 5
  %t12 = add nsw i32 %t11, 4
  store i32 %t12, ptr %v90, align 4
  %t13 = load i32, ptr %v90, align 4
  %t14 = mul nsw i32 %t13, 5
  %t15 = add nsw i32 %t14, 4
  store i32 %t15, ptr %v90, align 4
  %t16 = load i32, ptr %v90, align 4
  %t17 = mul nsw i32 %t16, 5
  %t18 = load i32, ptr %v87, align 4
  %t19 = call i8 @"??$made@U?$Auto@$MD0GB@@@H@@YA?AU?$Auto@$MD0GB@@@H@Z"(i32 %t18)
  store i8 %t19, ptr %m1, align 1
  %t20 = load i8, ptr %m1, align 1
  %t21 = call i32 @"??$m@UAuto@@$MD0GB@@@YAHU?$Auto@$MD0GB@@@@Z"(i8 %t20)
  %t22 = add nsw i32 %t17, %t21
  store i32 %t22, ptr %v90, align 4
  %t23 = load i32, ptr %v90, align 4
  ret i32 %t23
}

$"??$all@U?$Auto@$MD0GB@@@@@YAHH@Z" = comdat any

define linkonce_odr dso_local i8 @"??$made@U?$Int@$06@@H@@YA?AU?$Int@$06@@H@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v25 = alloca i32, align 4
  store i32 %a0, ptr %v25, align 4
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

$"??$made@U?$Int@$06@@H@@YA?AU?$Int@$06@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$k@UInt@@$06@@YAHAEBU?$Int@$06@@J@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v70 = alloca ptr, align 8
  %v71 = alloca i32, align 4
  store ptr %a0, ptr %v70, align 8
  store i32 %a1, ptr %v71, align 4
  ret i32 2
}

$"??$k@UInt@@$06@@YAHAEBU?$Int@$06@@J@Z" = comdat any

define linkonce_odr dso_local i32 @"??$m@UInt@@$MH06@@YAHU?$Int@$06@@@Z"(i8 %a0) comdat {
L0:
  %v83 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v83, align 1
  ret i32 2
}

$"??$m@UInt@@$MH06@@YAHU?$Int@$06@@@Z" = comdat any

define linkonce_odr dso_local i8 @"??$made@U?$Auto@$MH06@@H@@YA?AU?$Auto@$MH06@@H@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v25 = alloca i32, align 4
  store i32 %a0, ptr %v25, align 4
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

$"??$made@U?$Auto@$MH06@@H@@YA?AU?$Auto@$MH06@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$k@UAuto@@$06@@YAHAEBU?$Auto@$MH06@@J@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v70 = alloca ptr, align 8
  %v71 = alloca i32, align 4
  store ptr %a0, ptr %v70, align 8
  store i32 %a1, ptr %v71, align 4
  ret i32 2
}

$"??$k@UAuto@@$06@@YAHAEBU?$Auto@$MH06@@J@Z" = comdat any

define linkonce_odr dso_local i32 @"??$m@UAuto@@$MH06@@YAHU?$Auto@$MH06@@@Z"(i8 %a0) comdat {
L0:
  %v83 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v83, align 1
  ret i32 2
}

$"??$m@UAuto@@$MH06@@YAHU?$Auto@$MH06@@@Z" = comdat any

define linkonce_odr dso_local i8 @"??$made@U?$Autos@$MH06@@H@@YA?AU?$Autos@$MH06@@H@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v25 = alloca i32, align 4
  store i32 %a0, ptr %v25, align 4
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

$"??$made@U?$Autos@$MH06@@H@@YA?AU?$Autos@$MH06@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@UAutos@@$06@@YAHAEBU?$Autos@$MH06@@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v37 = alloca ptr, align 8
  %v38 = alloca i32, align 4
  store ptr %a0, ptr %v37, align 8
  store i32 %a1, ptr %v38, align 4
  ret i32 2
}

$"??$f@UAutos@@$06@@YAHAEBU?$Autos@$MH06@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$k@UAutos@@$06@@YAHU?$Autos@$MH06@@@Z"(i8 %a0) comdat {
L0:
  %v64 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v64, align 1
  ret i32 1
}

$"??$k@UAutos@@$06@@YAHU?$Autos@$MH06@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$m@UAutos@@$MH06@@YAHU?$Autos@$MH06@@@Z"(i8 %a0) comdat {
L0:
  %v77 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v77, align 1
  ret i32 1
}

$"??$m@UAutos@@$MH06@@YAHU?$Autos@$MH06@@@Z" = comdat any

define linkonce_odr dso_local i8 @"??$made@U?$Auto@$MD0GB@@@H@@YA?AU?$Auto@$MD0GB@@@H@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v25 = alloca i32, align 4
  store i32 %a0, ptr %v25, align 4
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

$"??$made@U?$Auto@$MD0GB@@@H@@YA?AU?$Auto@$MD0GB@@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@UAuto@@$MD0GB@@@YAHU?$Auto@$MD0GB@@@@Z"(i8 %a0) comdat {
L0:
  %v31 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v31, align 1
  ret i32 1
}

$"??$f@UAuto@@$MD0GB@@@YAHU?$Auto@$MD0GB@@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$m@UAuto@@$MD0GB@@@YAHU?$Auto@$MD0GB@@@@Z"(i8 %a0) comdat {
L0:
  %v83 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v83, align 1
  ret i32 2
}

$"??$m@UAuto@@$MD0GB@@@YAHU?$Auto@$MD0GB@@@@Z" = comdat any

