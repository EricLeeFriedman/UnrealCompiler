target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?o@@3PAUC@@A" = dso_local global [32 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00\05\00\00\00\06\00\00\00\07\00\00\00\08\00\00\00", align 16

@"?arr@@3PAHA" = dso_local global [4 x i32] [i32 9, i32 8, i32 7, i32 6], align 16

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v32 = alloca i32, align 4
  store i32 0, ptr %v32, align 4
  %t0 = load i32, ptr %v32, align 4
  %t1 = mul nsw i32 %t0, 31
  %t2 = call i32 @"??$r@$666C1?o@@3PAUC@@A00@B@@A@@a@@@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v32, align 4
  %t4 = load i32, ptr %v32, align 4
  %t5 = mul nsw i32 %t4, 31
  %t6 = call i32 @"??$r@$66C1?o@@3PAUC@@A00@B@@b@@@@YAHXZ"()
  %t7 = add nsw i32 %t5, %t6
  store i32 %t7, ptr %v32, align 4
  %t8 = load i32, ptr %v32, align 4
  %t9 = mul nsw i32 %t8, 31
  %t10 = call i32 @"??$r@$66C1?o@@3PAUC@@A0A@@B2@@y@@@@YAHXZ"()
  %t11 = add nsw i32 %t9, %t10
  store i32 %t11, ptr %v32, align 4
  %t12 = load i32, ptr %v32, align 4
  %t13 = mul nsw i32 %t12, 31
  %t14 = call i32 @"??$p@$66C1?o@@3PAUC@@A00@B2@@y@@@@YAHXZ"()
  %t15 = add nsw i32 %t13, %t14
  store i32 %t15, ptr %v32, align 4
  %t16 = load i32, ptr %v32, align 4
  %t17 = mul nsw i32 %t16, 31
  %t18 = call i32 @"??$p@$6C1?o@@3PAUC@@A0A@@c@@@@YAHXZ"()
  %t19 = add nsw i32 %t17, %t18
  store i32 %t19, ptr %v32, align 4
  %t20 = load i32, ptr %v32, align 4
  %t21 = mul nsw i32 %t20, 31
  %t22 = call i32 @"??$r@$C1?arr@@3PAHA01@@@YAHXZ"()
  %t23 = add nsw i32 %t21, %t22
  store i32 %t23, ptr %v32, align 4
  %t24 = load i32, ptr %v32, align 4
  %t25 = mul nsw i32 %t24, 31
  %t26 = call i32 @"??$p@$C1?arr@@3PAHA00@@@YAHXZ"()
  %t27 = add nsw i32 %t25, %t26
  store i32 %t27, ptr %v32, align 4
  %t28 = load i32, ptr %v32, align 4
  %t29 = mul nsw i32 %t28, 31
  %t30 = call i32 @"??$p@$C1?arr@@3PAHA02@@@YAHXZ"()
  %t31 = add nsw i32 %t29, %t30
  store i32 %t31, ptr %v32, align 4
  %t32 = load i32, ptr %v32, align 4
  ret i32 %t32
}

define linkonce_odr dso_local i32 @"??$r@$666C1?o@@3PAUC@@A00@B@@A@@a@@@@YAHXZ"() comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?o@@3PAUC@@A", i64 16
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??$r@$666C1?o@@3PAUC@@A00@B@@A@@a@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$r@$66C1?o@@3PAUC@@A00@B@@b@@@@YAHXZ"() comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?o@@3PAUC@@A", i64 20
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??$r@$66C1?o@@3PAUC@@A00@B@@b@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$r@$66C1?o@@3PAUC@@A0A@@B2@@y@@@@YAHXZ"() comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?o@@3PAUC@@A", i64 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??$r@$66C1?o@@3PAUC@@A0A@@B2@@y@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$p@$66C1?o@@3PAUC@@A00@B2@@y@@@@YAHXZ"() comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?o@@3PAUC@@A", i64 24
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??$p@$66C1?o@@3PAUC@@A00@B2@@y@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$p@$6C1?o@@3PAUC@@A0A@@c@@@@YAHXZ"() comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?o@@3PAUC@@A", i64 12
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??$p@$6C1?o@@3PAUC@@A0A@@c@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$r@$C1?arr@@3PAHA01@@@YAHXZ"() comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?arr@@3PAHA", i64 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??$r@$C1?arr@@3PAHA01@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$p@$C1?arr@@3PAHA00@@@YAHXZ"() comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?arr@@3PAHA", i64 4
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??$p@$C1?arr@@3PAHA00@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$p@$C1?arr@@3PAHA02@@@YAHXZ"() comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?arr@@3PAHA", i64 12
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??$p@$C1?arr@@3PAHA02@@@YAHXZ" = comdat any

