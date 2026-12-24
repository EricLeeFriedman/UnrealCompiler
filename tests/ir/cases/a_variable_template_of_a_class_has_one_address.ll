target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?second@@3REBUTable@@EB" = dso_local global <{ ptr }> <{ ptr @"??$plain@H@@3UTable@@B" }>, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v40 = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  %v43 = alloca i32, align 4
  %t0 = call ptr @"??$get@H@@YAPEBUTable@@XZ"()
  store ptr %t0, ptr %v40, align 8
  store ptr @"??$plain@H@@3UTable@@B", ptr %v41, align 8
  %t1 = call ptr @"??$get@D@@YAPEBUTable@@XZ"()
  store ptr %t1, ptr %v42, align 8
  %t2 = load atomic volatile ptr, ptr @"?second@@3REBUTable@@EB" acquire, align 8
  %t3 = icmp eq ptr @"??$plain@H@@3UTable@@B", %t2
  %t4 = load atomic volatile ptr, ptr @"?second@@3REBUTable@@EB" acquire, align 8
  %t5 = load ptr, ptr %v40, align 8
  %t6 = icmp eq ptr %t4, %t5
  %t7 = zext i1 %t6 to i32
  %t8 = mul nsw i32 %t7, 2
  %t9 = zext i1 %t3 to i32
  %t10 = add nsw i32 %t9, %t8
  %t11 = load ptr, ptr %v40, align 8
  %t12 = load ptr, ptr %v41, align 8
  %t13 = icmp eq ptr %t11, %t12
  %t14 = zext i1 %t13 to i32
  %t15 = mul nsw i32 %t14, 4
  %t16 = add nsw i32 %t10, %t15
  %t17 = load ptr, ptr %v42, align 8
  %t18 = load ptr, ptr %v40, align 8
  %t19 = icmp ne ptr %t17, %t18
  %t20 = zext i1 %t19 to i32
  %t21 = mul nsw i32 %t20, 8
  %t22 = add nsw i32 %t16, %t21
  store i32 %t22, ptr %v43, align 4
  %t23 = call ptr @"??$base@H@@YAPEBUTable@@XZ"()
  %t24 = icmp eq ptr %t23, @"??$derived@H@@3UDerived@@B"
  %t25 = zext i1 %t24 to i32
  %t26 = mul nsw i32 %t25, 16
  %t27 = icmp eq ptr @"??$member@H@?$Holder@H@@2UTable@@B", @"??$member@H@?$Holder@H@@2UTable@@B"
  %t28 = zext i1 %t27 to i32
  %t29 = mul nsw i32 %t28, 32
  %t30 = add nsw i32 %t26, %t29
  %t31 = load i32, ptr %v43, align 4
  %t32 = add nsw i32 %t31, %t30
  store i32 %t32, ptr %v43, align 4
  %t33 = load i32, ptr %v43, align 4
  %t34 = mul nsw i32 %t33, 1000
  %t35 = load i32, ptr @"??$plain@H@@3UTable@@B", align 4
  %t36 = mul nsw i32 %t35, 100
  %t37 = add nsw i32 %t34, %t36
  %t38 = call ptr @"??$base@D@@YAPEBUTable@@XZ"()
  %t39 = getelementptr inbounds i8, ptr %t38, i64 4
  %t40 = load i32, ptr %t39, align 4
  %t41 = mul nsw i32 %t40, 10
  %t42 = add nsw i32 %t37, %t41
  %t43 = getelementptr inbounds i8, ptr @"??$derived@H@@3UDerived@@B", i64 8
  %t44 = load i32, ptr %t43, align 4
  %t45 = add nsw i32 %t42, %t44
  %t46 = getelementptr inbounds i8, ptr @"??$member@F@?$Holder@D@@2UTable@@B", i64 4
  %t47 = load i32, ptr %t46, align 4
  %t48 = add nsw i32 %t45, %t47
  ret i32 %t48
}

define linkonce_odr dso_local ptr @"??$get@H@@YAPEBUTable@@XZ"() comdat {
L0:
  ret ptr @"??$plain@H@@3UTable@@B"
}

$"??$get@H@@YAPEBUTable@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$get@D@@YAPEBUTable@@XZ"() comdat {
L0:
  ret ptr @"??$plain@D@@3UTable@@B"
}

$"??$get@D@@YAPEBUTable@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$base@H@@YAPEBUTable@@XZ"() comdat {
L0:
  ret ptr @"??$derived@H@@3UDerived@@B"
}

$"??$base@H@@YAPEBUTable@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$base@D@@YAPEBUTable@@XZ"() comdat {
L0:
  ret ptr @"??$derived@D@@3UDerived@@B"
}

$"??$base@D@@YAPEBUTable@@XZ" = comdat any

$"??$plain@H@@3UTable@@B" = comdat any

@"??$plain@H@@3UTable@@B" = linkonce_odr dso_local constant [8 x i8] c"\03\00\00\00\04\00\00\00", comdat, align 4

$"??$derived@H@@3UDerived@@B" = comdat any

@"??$derived@H@@3UDerived@@B" = linkonce_odr dso_local constant [12 x i8] c"\04\00\00\00\04\00\00\00\05\00\00\00", comdat, align 4

$"??$member@H@?$Holder@H@@2UTable@@B" = comdat any

@"??$member@H@?$Holder@H@@2UTable@@B" = linkonce_odr dso_local constant [8 x i8] c"\01\00\00\00\04\00\00\00", comdat, align 4

$"??$member@F@?$Holder@D@@2UTable@@B" = comdat any

@"??$member@F@?$Holder@D@@2UTable@@B" = linkonce_odr dso_local constant [8 x i8] c"\01\00\00\00\02\00\00\00", comdat, align 4

$"??$plain@D@@3UTable@@B" = comdat any

@"??$plain@D@@3UTable@@B" = linkonce_odr dso_local constant [8 x i8] c"\03\00\00\00\01\00\00\00", comdat, align 4

$"??$derived@D@@3UDerived@@B" = comdat any

@"??$derived@D@@3UDerived@@B" = linkonce_odr dso_local constant [12 x i8] c"\04\00\00\00\01\00\00\00\05\00\00\00", comdat, align 4

