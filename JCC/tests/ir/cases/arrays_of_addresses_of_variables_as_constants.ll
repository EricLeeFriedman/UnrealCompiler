target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?NewProp_A@Statics@@2UPA@@B" = dso_local constant [8 x i8] c"\01\00\00\00\05\00\00\00", align 4

@"?NewProp_B@Statics@@2UPB@@B" = dso_local constant [16 x i8] c"\02\00\00\00\00\00\00\00\00\00\00\00\00\00\1E@", align 8

@"?PropPointers@Statics@@2QBQEBUBase@@B" = dso_local constant [2 x ptr] [ptr @"?NewProp_A@Statics@@2UPA@@B", ptr @"?NewProp_B@Statics@@2UPB@@B"], align 16

@"?g1@@3HA" = dso_local global i32 3, align 4

@"?g2@@3HA" = dso_local global i32 4, align 4

@"?table@@3PAPEAHA" = dso_local global [3 x ptr] [ptr @"?g1@@3HA", ptr @"?g2@@3HA", ptr null], align 16

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = sext i32 0 to i64
  %t1 = mul i64 %t0, 8
  %t2 = getelementptr inbounds i8, ptr @"?PropPointers@Statics@@2QBQEBUBase@@B", i64 %t1
  %t3 = load ptr, ptr %t2, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 1 to i64
  %t6 = mul i64 %t5, 8
  %t7 = getelementptr inbounds i8, ptr @"?PropPointers@Statics@@2QBQEBUBase@@B", i64 %t6
  %t8 = load ptr, ptr %t7, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = mul nsw i32 %t9, 10
  %t11 = add nsw i32 %t4, %t10
  %t12 = sext i32 1 to i64
  %t13 = mul i64 %t12, 8
  %t14 = getelementptr inbounds i8, ptr @"?table@@3PAPEAHA", i64 %t13
  %t15 = load ptr, ptr %t14, align 8
  %t16 = load i32, ptr %t15, align 4
  %t17 = mul nsw i32 %t16, 100
  %t18 = add nsw i32 %t11, %t17
  %t19 = sext i32 2 to i64
  %t20 = mul i64 %t19, 8
  %t21 = getelementptr inbounds i8, ptr @"?table@@3PAPEAHA", i64 %t20
  %t22 = load ptr, ptr %t21, align 8
  %t23 = icmp eq ptr %t22, null
  %t24 = zext i1 %t23 to i32
  %t25 = mul nsw i32 %t24, 1000
  %t26 = add nsw i32 %t18, %t25
  ret i32 %t26
}

