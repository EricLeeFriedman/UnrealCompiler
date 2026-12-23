target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g@@3HA" = dso_local global i32 3, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v31 = alloca ptr, align 8
  %v32 = alloca i32, align 4
  %t0 = load ptr, ptr @"??$bound@H@@3AEAHEA", align 8
  store ptr %t0, ptr %v31, align 8
  %t1 = load ptr, ptr %v31, align 8
  store i32 5, ptr %t1, align 4
  %t2 = load i32, ptr @"?g@@3HA", align 4
  %t3 = load ptr, ptr @"??$bound@H@@3AEAHEA", align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  %t6 = load ptr, ptr @"??$bound@D@@3AEAHEA", align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t5, %t7
  store i32 %t8, ptr %v32, align 4
  %t9 = load ptr, ptr @"??$referred@H@@3AEAHEA", align 8
  store i32 4, ptr %t9, align 4
  %t10 = load i32, ptr %v32, align 4
  %t11 = mul nsw i32 %t10, 100
  %t12 = load i32, ptr @"??$zero@H@@3HA", align 4
  %t13 = add nsw i32 %t11, %t12
  %t14 = load ptr, ptr @"??$referred@J@@3AEAJEA", align 8
  %t15 = load i32, ptr %t14, align 4
  %t16 = add nsw i32 %t13, %t15
  %t17 = load ptr, ptr @"??$kept@$02@@3AEBHEB", align 8
  %t18 = load i32, ptr %t17, align 4
  %t19 = add nsw i32 %t16, %t18
  store i32 %t19, ptr %v32, align 4
  %t20 = load i32, ptr %v32, align 4
  %t21 = mul nsw i32 %t20, 100
  %t22 = load i32, ptr @"??$made@UFoo@@@@3HA", align 4
  %t23 = add nsw i32 %t21, %t22
  ret i32 %t23
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__E?$kept@$02@@3AEBHEB@@YAXXZ", ptr @"??$kept@$02@@3AEBHEB" }]

$"??$bound@H@@3AEAHEA" = comdat any

@"??$bound@H@@3AEAHEA" = linkonce_odr dso_local constant ptr @"?g@@3HA", comdat, align 8

$"??$bound@D@@3AEAHEA" = comdat any

@"??$bound@D@@3AEAHEA" = linkonce_odr dso_local constant ptr @"?g@@3HA", comdat, align 8

$"??$zero@H@@3HA" = comdat any

@"??$zero@H@@3HA" = linkonce_odr dso_local global [4 x i8] c"\00\00\00\00", comdat, align 4

$"??$referred@H@@3AEAHEA" = comdat any

@"??$referred@H@@3AEAHEA" = linkonce_odr dso_local constant ptr @"??$zero@H@@3HA", comdat, align 8

$"??$zero@J@@3JA" = comdat any

@"??$zero@J@@3JA" = linkonce_odr dso_local global [4 x i8] c"\00\00\00\00", comdat, align 4

$"??$referred@J@@3AEAJEA" = comdat any

@"??$referred@J@@3AEAJEA" = linkonce_odr dso_local constant ptr @"??$zero@J@@3JA", comdat, align 8

define linkonce_odr dso_local void @"??__E?$kept@$02@@3AEBHEB@@YAXXZ"() comdat {
L0:
  store i32 3, ptr @"?$RT1@?$kept@$02@@3AEBHEB", align 4
  store ptr @"?$RT1@?$kept@$02@@3AEBHEB", ptr @"??$kept@$02@@3AEBHEB", align 8
  ret void
}

$"?$RT1@?$kept@$02@@3AEBHEB" = comdat any

@"?$RT1@?$kept@$02@@3AEBHEB" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

$"??__E?$kept@$02@@3AEBHEB@@YAXXZ" = comdat any

$"??$kept@$02@@3AEBHEB" = comdat any

@"??$kept@$02@@3AEBHEB" = linkonce_odr dso_local global [8 x i8] zeroinitializer, comdat, align 8

$"??$made@UFoo@@@@3HA" = comdat any

@"??$made@UFoo@@@@3HA" = linkonce_odr dso_local global [4 x i8] c"\0A\00\00\00", comdat, align 4

