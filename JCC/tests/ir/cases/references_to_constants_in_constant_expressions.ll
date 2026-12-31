target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?r@S@@2AEBHEB" = dso_local constant ptr @"?c@S@@2HB", align 8

@"?r@@3AEBHEB" = dso_local constant ptr @"?n@@3HB", align 8

@"?again@@3AEBHEB" = dso_local constant ptr @"?n@@3HB", align 8

@"?$RT1@five@@3AEBHEB" = internal global [4 x i8] c"\05\00\00\00", align 4

@"?five@@3AEBHEB" = dso_local constant ptr @"?$RT1@five@@3AEBHEB", align 8

@"?$RT1@wide@@3AEBJEB" = internal global [4 x i8] c"\05\00\00\00", align 4

@"?wide@@3AEBJEB" = dso_local constant ptr @"?$RT1@wide@@3AEBJEB", align 8

@"?p@@3UP@@B" = internal constant [8 x i8] c"\04\00\00\00\07\00\00\00", align 4

@"?rp@@3AEBUP@@EB" = dso_local constant ptr @"?p@@3UP@@B", align 8

@"?q@@3UQ@@B" = internal constant [12 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00", align 4

@"?base@@3AEBUP@@EB" = dso_local constant ptr @"?q@@3UQ@@B", align 8

@"?list@@3QBHB" = internal constant [3 x i32] [i32 1, i32 2, i32 3], align 4

@"?third@@3AEBHEB" = dso_local constant ptr getelementptr (i8, ptr @"?list@@3QBHB", i64 8), align 8

@"?whole@@3AEAY02$$CBHEA" = dso_local constant ptr @"?list@@3QBHB", align 8

@"?bound@@3PAHA" = dso_local global [5 x i32] zeroinitializer, align 16

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v50 = alloca i32, align 4
  %t0 = call i32 @"??$given@$04@@YAHXZ"()
  %t1 = call i32 @"??$given@$0L@@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 2
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$given@$01@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 3
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$given@$02@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 5
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"??$given@$01@@YAHXZ"()
  %t11 = mul nsw i32 %t10, 7
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"??$given@$05@@YAHXZ"()
  %t14 = mul nsw i32 %t13, 11
  %t15 = add nsw i32 %t12, %t14
  store i32 %t15, ptr %v50, align 4
  %t16 = load i32, ptr %v50, align 4
  %t17 = srem i32 %t16, 1
  %t18 = add nsw i32 %t17, 5
  switch i32 %t18, label %L1 [
    i32 5, label %L2
    i32 3, label %L3
  ]
L2:
  %t19 = load i32, ptr %v50, align 4
  %t20 = add nsw i32 %t19, 100
  store i32 %t20, ptr %v50, align 4
  br label %L1
L3:
  %t21 = load i32, ptr %v50, align 4
  %t22 = add nsw i32 %t21, 200
  store i32 %t22, ptr %v50, align 4
  br label %L1
L1:
  %t23 = load i32, ptr %v50, align 4
  %t24 = add nsw i32 %t23, 1000
  store i32 %t24, ptr %v50, align 4
  %t25 = load i32, ptr %v50, align 4
  %t26 = call i32 @"??$fits@H@@YAHXZ"()
  %t27 = mul nsw i32 %t26, 10000
  %t28 = add nsw i32 %t25, %t27
  %t29 = add nsw i32 %t28, 6
  %t30 = trunc i64 20 to i32
  %t31 = add nsw i32 %t29, %t30
  %t32 = load ptr, ptr @"?r@@3AEBHEB", align 8
  %t33 = icmp eq ptr %t32, @"?n@@3HB"
  %t34 = zext i1 %t33 to i32
  %t35 = mul nsw i32 %t34, 3
  %t36 = add nsw i32 %t31, %t35
  ret i32 %t36
}

define linkonce_odr dso_local i32 @"??$given@$04@@YAHXZ"() comdat {
L0:
  ret i32 5
}

$"??$given@$04@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$given@$0L@@@YAHXZ"() comdat {
L0:
  ret i32 11
}

$"??$given@$0L@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$given@$01@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$given@$01@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$given@$02@@YAHXZ"() comdat {
L0:
  ret i32 3
}

$"??$given@$02@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$given@$05@@YAHXZ"() comdat {
L0:
  ret i32 6
}

$"??$given@$05@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$fits@H@@YAHXZ"() comdat {
L0:
  %v47 = alloca ptr, align 8
  %v48 = alloca i8, align 1
  store ptr @"?kept@?1???$fits@H@@YAHXZ@4HB", ptr %v47, align 8
  %t0 = load ptr, ptr %v47, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = trunc i32 %t1 to i8
  store i8 %t2, ptr %v48, align 1
  %t3 = zext i1 true to i32
  %t4 = mul nsw i32 2, %t3
  %t5 = zext i1 true to i32
  %t6 = add nsw i32 %t5, %t4
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 4, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = mul nsw i32 8, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = load i8, ptr %v48, align 1
  %t14 = sext i8 %t13 to i32
  %t15 = mul nsw i32 %t14, 16
  %t16 = add nsw i32 %t12, %t15
  ret i32 %t16
}

$"??$fits@H@@YAHXZ" = comdat any

@"?n@@3HB" = internal constant [4 x i8] c"\05\00\00\00", align 4

$"?kept@?1???$fits@H@@YAHXZ@4HB" = comdat any

@"?kept@?1???$fits@H@@YAHXZ@4HB" = linkonce_odr dso_local constant i32 9, comdat, align 4

$"?c@S@@2HB" = comdat any

@"?c@S@@2HB" = linkonce_odr dso_local constant i32 6, comdat, align 4

