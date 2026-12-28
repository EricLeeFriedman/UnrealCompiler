target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?gi@@3PAHA" = internal global [3 x i32] [i32 1, i32 2, i32 3], align 4

@"?g2@@3PAY02HA" = internal global [24 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00\05\00\00\00\06\00\00\00", align 16

@"?gs@@3US@@A" = internal global [16 x i8] c"\04\00\00\00\07\00\00\00\08\00\00\00\09\00\00\00", align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v41 = alloca i32, align 4
  %t0 = call i32 @"??$by_auto@$MPEAHCC1?g2@@3PAY02HA00@0A@@@@YAHXZ"()
  %t1 = call i32 @"??$by_auto@$MPEAHC61?gs@@3US@@Ab@@0A@@@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$by_pointer@$CC1?g2@@3PAY02HA00@0A@@@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$by_pointer@$C61?gs@@3US@@Ab@@0A@@@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  store i32 %t9, ptr %v41, align 4
  %t10 = load i32, ptr %v41, align 4
  %t11 = mul nsw i32 %t10, 100
  %t12 = call i32 @"?get@?$Outer@$C1?gi@@3PAHA0A@@@@SAHXZ"()
  %t13 = add nsw i32 %t11, %t12
  %t14 = call i32 @"?get@?$Outer@$C1?gi@@3PAHA01@@@SAHXZ"()
  %t15 = mul nsw i32 %t14, 2
  %t16 = add nsw i32 %t13, %t15
  %t17 = call i32 @"?get@?$Outer@$61?gs@@3US@@Aa@@@@SAHXZ"()
  %t18 = mul nsw i32 %t17, 3
  %t19 = add nsw i32 %t16, %t18
  store i32 %t19, ptr %v41, align 4
  %t20 = load i32, ptr %v41, align 4
  %t21 = mul nsw i32 %t20, 10
  %t22 = zext i1 true to i32
  %t23 = add nsw i32 %t21, %t22
  %t24 = zext i1 true to i32
  %t25 = add nsw i32 %t23, %t24
  ret i32 %t25
}

define internal i32 @"??$by_auto@$MPEAHCC1?g2@@3PAY02HA00@0A@@@@YAHXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?g2@@3PAY02HA", i64 12
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"??$by_auto@$MPEAHC61?gs@@3US@@Ab@@0A@@@@YAHXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?gs@@3US@@A", i64 4
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"??$by_pointer@$CC1?g2@@3PAY02HA00@0A@@@@YAHXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?g2@@3PAY02HA", i64 12
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

define internal i32 @"??$by_pointer@$C61?gs@@3US@@Ab@@0A@@@@YAHXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?gs@@3US@@A", i64 4
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

define internal i32 @"?get@?$Outer@$C1?gi@@3PAHA0A@@@@SAHXZ"() {
L0:
  %t0 = call i32 @"?get@?$Inner@$1?gi@@3PAHA@@SAHXZ"()
  ret i32 %t0
}

define internal i32 @"?get@?$Outer@$C1?gi@@3PAHA01@@@SAHXZ"() {
L0:
  %t0 = call i32 @"?get@?$Inner@$C1?gi@@3PAHA01@@@SAHXZ"()
  ret i32 %t0
}

define internal i32 @"?get@?$Outer@$61?gs@@3US@@Aa@@@@SAHXZ"() {
L0:
  %t0 = call i32 @"?get@?$Inner@$61?gs@@3US@@Aa@@@@SAHXZ"()
  ret i32 %t0
}

define internal i32 @"?get@?$Inner@$1?gi@@3PAHA@@SAHXZ"() {
L0:
  %t0 = load i32, ptr @"?gi@@3PAHA", align 4
  ret i32 %t0
}

define internal i32 @"?get@?$Inner@$C1?gi@@3PAHA01@@@SAHXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?gi@@3PAHA", i64 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"?get@?$Inner@$61?gs@@3US@@Aa@@@@SAHXZ"() {
L0:
  %t0 = load i32, ptr @"?gs@@3US@@A", align 4
  ret i32 %t0
}

