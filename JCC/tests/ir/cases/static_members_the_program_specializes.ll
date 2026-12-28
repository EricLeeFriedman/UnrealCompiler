target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?pv@@3PEAHEA" = dso_local global <{ ptr }> <{ ptr @"?v@?$A@F@@2HA" }>, align 8

$"?v@?$A@F@@2HA" = comdat any

@"?v@?$A@F@@2HA" = weak_odr dso_local global [4 x i8] c"\07\00\00\00", comdat, align 4

$"?arr@?$A@F@@2PAHA" = comdat any

@"?arr@?$A@F@@2PAHA" = weak_odr dso_local global [8 x i8] c"\03\00\00\00\04\00\00\00", comdat, align 4

$"?n@?$A@F@@2PEBDEB" = comdat any

@"?n@?$A@F@@2PEBDEB" = weak_odr dso_local global <{ ptr }> <{ ptr @.str.0 }>, comdat, align 8

$"?in@?$A@F@@2UIn@1@A" = comdat any

@"?in@?$A@F@@2UIn@1@A" = weak_odr dso_local global [4 x i8] c"\09\00\00\00", comdat, align 4

define dso_local i32 @"?f@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?v@?$A@F@@2HA", align 4
  %t1 = mul nsw i32 %t0, 100
  %t2 = sext i32 1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr @"?arr@?$A@F@@2PAHA", i64 %t3
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t1, %t6
  %t8 = load i32, ptr @"?in@?$A@F@@2UIn@1@A", align 4
  %t9 = add nsw i32 %t7, %t8
  %t10 = load ptr, ptr @"?n@?$A@F@@2PEBDEB", align 8
  %t11 = sext i32 0 to i64
  %t12 = getelementptr inbounds i8, ptr %t10, i64 %t11
  %t13 = load i8, ptr %t12, align 1
  %t14 = sext i8 %t13 to i32
  %t15 = add nsw i32 %t9, %t14
  ret i32 %t15
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?f@@YAHXZ"()
  %t1 = sext i8 115 to i32
  %t2 = add nsw i32 749, %t1
  %t3 = icmp ne i32 %t0, %t2
  br i1 %t3, label %L1, label %L2
L1:
  ret i32 1
L2:
  %t4 = load ptr, ptr @"?pv@@3PEAHEA", align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = icmp ne i32 %t5, 7
  br i1 %t6, label %L3, label %L4
L3:
  ret i32 2
L4:
  %t7 = load i32, ptr @"?v@?$A@H@@2HA", align 4
  %t8 = sext i32 1 to i64
  %t9 = mul i64 %t8, 4
  %t10 = getelementptr inbounds i8, ptr @"?arr@?$A@H@@2PAHA", i64 %t9
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t7, %t11
  %t13 = icmp ne i32 %t12, 6
  br i1 %t13, label %L6, label %L5
L5:
  %t14 = load ptr, ptr @"?n@?$A@H@@2PEBDEB", align 8
  %t15 = sext i32 0 to i64
  %t16 = getelementptr inbounds i8, ptr %t14, i64 %t15
  %t17 = load i8, ptr %t16, align 1
  %t18 = sext i8 %t17 to i32
  %t19 = sext i8 103 to i32
  %t20 = icmp ne i32 %t18, %t19
  br label %L6
L6:
  %t21 = phi i1 [ true, %L4 ], [ %t20, %L5 ]
  br i1 %t21, label %L8, label %L7
L7:
  %t22 = load i32, ptr @"?in@?$A@H@@2UIn@1@A", align 4
  %t23 = icmp ne i32 %t22, 1
  br label %L8
L8:
  %t24 = phi i1 [ true, %L6 ], [ %t23, %L7 ]
  %t25 = zext i1 %t24 to i32
  ret i32 %t25
}

@.str.0 = private unnamed_addr constant [5 x i8] c"spec\00", align 1

@.str.1 = private unnamed_addr constant [4 x i8] c"gen\00", align 1

$"?v@?$A@H@@2HA" = comdat any

@"?v@?$A@H@@2HA" = linkonce_odr dso_local global [4 x i8] c"\04\00\00\00", comdat, align 4

$"?arr@?$A@H@@2PAHA" = comdat any

@"?arr@?$A@H@@2PAHA" = linkonce_odr dso_local global [8 x i8] c"\01\00\00\00\02\00\00\00", comdat, align 4

$"?n@?$A@H@@2PEBDEB" = comdat any

@"?n@?$A@H@@2PEBDEB" = linkonce_odr dso_local global <{ ptr }> <{ ptr @.str.1 }>, comdat, align 8

$"?in@?$A@H@@2UIn@1@A" = comdat any

@"?in@?$A@H@@2UIn@1@A" = linkonce_odr dso_local global [4 x i8] c"\01\00\00\00", comdat, align 4

