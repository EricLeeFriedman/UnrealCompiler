target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v101 = alloca ptr, align 8
  %v102 = alloca ptr, align 8
  %v103 = alloca ptr, align 8
  %v104 = alloca ptr, align 8
  %v105 = alloca ptr, align 8
  store ptr @"??$Instance@UMine@@$S@@3U?$Table@$S@@B", ptr %v101, align 8
  store ptr @"??$Instance@UMine@@$MP6AHH@Z1??$Pick@UMine@@@@YAHH@Z@@3U?$Table@$MP6AHH@Z1??$Pick@UMine@@@@YAHH@Z@@B", ptr %v102, align 8
  store ptr @"??$Instance@UOther@@$MP6AHH@Z1??$Pick@UOther@@@@YAHH@Z$MP6AHH@Z1??$Twice@UOther@@@@YAHH@Z@@3U?$Table@$MP6AHH@Z1??$Pick@UOther@@@@YAHH@Z$MP6AHH@Z1??$Twice@UOther@@@@YAHH@Z@@B", ptr %v103, align 8
  %t0 = load ptr, ptr %v102, align 8
  store ptr %t0, ptr %v104, align 8
  %t1 = load ptr, ptr %v103, align 8
  store ptr %t1, ptr %v105, align 8
  %t2 = load ptr, ptr %v101, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = load ptr, ptr %v101, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = add i32 %t3, %t7
  %t9 = load ptr, ptr %v102, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 4
  %t11 = load i32, ptr %t10, align 4
  %t12 = mul nsw i32 %t11, 100
  %t13 = add i32 %t8, %t12
  %t14 = load ptr, ptr %v103, align 8
  %t15 = getelementptr inbounds i8, ptr %t14, i64 4
  %t16 = load i32, ptr %t15, align 4
  %t17 = mul nsw i32 %t16, 1000
  %t18 = add i32 %t13, %t17
  %t19 = load ptr, ptr %v104, align 8
  %t20 = getelementptr inbounds i8, ptr %t19, i64 8
  %t21 = load i32, ptr %t20, align 4
  %t22 = mul nsw i32 %t21, 10000
  %t23 = add i32 %t18, %t22
  %t24 = load ptr, ptr %v105, align 8
  %t25 = getelementptr inbounds i8, ptr %t24, i64 8
  %t26 = load i32, ptr %t25, align 4
  %t27 = mul nsw i32 %t26, 100000
  %t28 = add i32 %t23, %t27
  %t29 = call i32 @"?call@?$Holder@$MP6AHH@Z1??$Pick@UMine@@@@YAHH@Z@@SAHH@Z"(i32 1)
  %t30 = add i32 %t28, %t29
  %t31 = call i32 @"?call@?$Holder@$MP6AHH@Z1??$Pick@UOther@@@@YAHH@Z@@SAHH@Z"(i32 2)
  %t32 = mul nsw i32 %t31, 1000000
  %t33 = add i32 %t30, %t32
  %t34 = call i32 @"?call@?$Holder@$MP6AHH@Z1??$Twice@UOther@@@@YAHH@Z@@SAHH@Z"(i32 3)
  %t35 = add i32 %t33, %t34
  ret i32 %t35
}

define linkonce_odr dso_local i32 @"?call@?$Holder@$MP6AHH@Z1??$Pick@UMine@@@@YAHH@Z@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v68 = alloca i32, align 4
  store i32 %a0, ptr %v68, align 4
  %t0 = load i32, ptr %v68, align 4
  %t1 = call i32 @"??$Pick@UMine@@@@YAHH@Z"(i32 %t0)
  ret i32 %t1
}

$"?call@?$Holder@$MP6AHH@Z1??$Pick@UMine@@@@YAHH@Z@@SAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?call@?$Holder@$MP6AHH@Z1??$Pick@UOther@@@@YAHH@Z@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v68 = alloca i32, align 4
  store i32 %a0, ptr %v68, align 4
  %t0 = load i32, ptr %v68, align 4
  %t1 = call i32 @"??$Pick@UOther@@@@YAHH@Z"(i32 %t0)
  ret i32 %t1
}

$"?call@?$Holder@$MP6AHH@Z1??$Pick@UOther@@@@YAHH@Z@@SAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?call@?$Holder@$MP6AHH@Z1??$Twice@UOther@@@@YAHH@Z@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v68 = alloca i32, align 4
  store i32 %a0, ptr %v68, align 4
  %t0 = load i32, ptr %v68, align 4
  %t1 = call i32 @"??$Twice@UOther@@@@YAHH@Z"(i32 %t0)
  ret i32 %t1
}

$"?call@?$Holder@$MP6AHH@Z1??$Twice@UOther@@@@YAHH@Z@@SAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Pick@UMine@@@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v26 = alloca i32, align 4
  store i32 %a0, ptr %v26, align 4
  %t0 = load i32, ptr %v26, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"??$Pick@UMine@@@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Pick@UOther@@@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v30 = alloca i32, align 4
  store i32 %a0, ptr %v30, align 4
  %t0 = load i32, ptr %v30, align 4
  %t1 = mul nsw i32 %t0, 10
  ret i32 %t1
}

$"??$Pick@UOther@@@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Twice@UOther@@@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v34 = alloca i32, align 4
  store i32 %a0, ptr %v34, align 4
  %t0 = load i32, ptr %v34, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

$"??$Twice@UOther@@@@YAHH@Z" = comdat any

$"??$Instance@UMine@@$S@@3U?$Table@$S@@B" = comdat any

@"??$Instance@UMine@@$S@@3U?$Table@$S@@B" = linkonce_odr dso_local constant [8 x i8] c"\09\00\00\00\00\00\00\00", comdat, align 4

$"??$Instance@UMine@@$MP6AHH@Z1??$Pick@UMine@@@@YAHH@Z@@3U?$Table@$MP6AHH@Z1??$Pick@UMine@@@@YAHH@Z@@B" = comdat any

@"??$Instance@UMine@@$MP6AHH@Z1??$Pick@UMine@@@@YAHH@Z@@3U?$Table@$MP6AHH@Z1??$Pick@UMine@@@@YAHH@Z@@B" = linkonce_odr dso_local constant [12 x i8] c"\07\00\00\00\01\00\00\00\05\00\00\00", comdat, align 4

$"??$Instance@UOther@@$MP6AHH@Z1??$Pick@UOther@@@@YAHH@Z$MP6AHH@Z1??$Twice@UOther@@@@YAHH@Z@@3U?$Table@$MP6AHH@Z1??$Pick@UOther@@@@YAHH@Z$MP6AHH@Z1??$Twice@UOther@@@@YAHH@Z@@B" = comdat any

@"??$Instance@UOther@@$MP6AHH@Z1??$Pick@UOther@@@@YAHH@Z$MP6AHH@Z1??$Twice@UOther@@@@YAHH@Z@@3U?$Table@$MP6AHH@Z1??$Pick@UOther@@@@YAHH@Z$MP6AHH@Z1??$Twice@UOther@@@@YAHH@Z@@B" = linkonce_odr dso_local constant [12 x i8] c"\07\00\00\00\02\00\00\00\0A\00\00\00", comdat, align 4

