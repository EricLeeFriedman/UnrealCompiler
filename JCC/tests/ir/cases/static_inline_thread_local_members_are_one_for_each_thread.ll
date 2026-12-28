target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?R@A@@2HA", align 4
  %t1 = add nsw i32 %t0, 3
  store i32 %t1, ptr @"?R@A@@2HA", align 4
  %t2 = load i32, ptr @"?R@B@@2HA", align 4
  %t3 = mul nsw i32 %t2, 5
  store i32 %t3, ptr @"?R@B@@2HA", align 4
  %t4 = load i32, ptr @"?R@A@@2HA", align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr @"?R@C@@2HA", align 4
  store float 0x3FF8000000000000, ptr @"?F@D@@2MA", align 4
  %t6 = sext i32 1 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr @"?Arr@E@@2PAHA", i64 %t7
  store i32 4, ptr %t8, align 4
  store i32 6, ptr @"?R@?$T1@H@@2HA", align 4
  %t9 = load i32, ptr @"?R@?$T2@H@@2HA", align 4
  %t10 = add nsw i32 %t9, 7
  store i32 %t10, ptr @"?R@?$T2@H@@2HA", align 4
  store i32 9, ptr @"??$V@H@@3HA", align 4
  %t11 = load i32, ptr @"?R@A@@2HA", align 4
  %t12 = load i32, ptr @"?R@B@@2HA", align 4
  %t13 = mul nsw i32 %t12, 10
  %t14 = add nsw i32 %t11, %t13
  %t15 = load i32, ptr @"?R@C@@2HA", align 4
  %t16 = mul nsw i32 %t15, 100
  %t17 = add nsw i32 %t14, %t16
  %t18 = load float, ptr @"?F@D@@2MA", align 4
  %t19 = sitofp i32 2 to float
  %t20 = fmul float %t18, %t19
  %t21 = fptosi float %t20 to i32
  %t22 = mul nsw i32 %t21, 1000
  %t23 = add nsw i32 %t17, %t22
  %t24 = sext i32 1 to i64
  %t25 = mul i64 %t24, 4
  %t26 = getelementptr inbounds i8, ptr @"?Arr@E@@2PAHA", i64 %t25
  %t27 = load i32, ptr %t26, align 4
  %t28 = mul nsw i32 %t27, 10000
  %t29 = add nsw i32 %t23, %t28
  %t30 = load i32, ptr @"?R@?$T1@H@@2HA", align 4
  %t31 = mul nsw i32 %t30, 100000
  %t32 = add nsw i32 %t29, %t31
  %t33 = load i32, ptr @"?R@?$T2@H@@2HA", align 4
  %t34 = mul nsw i32 %t33, 1000000
  %t35 = add nsw i32 %t32, %t34
  %t36 = load i32, ptr @"??$V@H@@3HA", align 4
  %t37 = mul nsw i32 %t36, 10000000
  %t38 = add nsw i32 %t35, %t37
  ret i32 %t38
}

$"?R@B@@2HA" = comdat any

@"?R@B@@2HA" = linkonce_odr dso_local thread_local global [4 x i8] c"\02\00\00\00", comdat, align 4

$"?R@A@@2HA" = comdat any

@"?R@A@@2HA" = linkonce_odr dso_local thread_local global i32 zeroinitializer, comdat, align 4

$"?R@C@@2HA" = comdat any

@"?R@C@@2HA" = linkonce_odr dso_local thread_local global i32 zeroinitializer, comdat, align 4

$"?F@D@@2MA" = comdat any

@"?F@D@@2MA" = linkonce_odr dso_local thread_local global float zeroinitializer, comdat, align 4

$"?Arr@E@@2PAHA" = comdat any

@"?Arr@E@@2PAHA" = linkonce_odr dso_local thread_local global [3 x i32] zeroinitializer, comdat, align 4

$"?R@?$T1@H@@2HA" = comdat any

@"?R@?$T1@H@@2HA" = linkonce_odr dso_local thread_local global i32 zeroinitializer, comdat, align 4

$"?R@?$T2@H@@2HA" = comdat any

@"?R@?$T2@H@@2HA" = linkonce_odr dso_local thread_local global i32 1, comdat, align 4

$"??$V@H@@3HA" = comdat any

@"??$V@H@@3HA" = linkonce_odr dso_local thread_local global i32 zeroinitializer, comdat, align 4

