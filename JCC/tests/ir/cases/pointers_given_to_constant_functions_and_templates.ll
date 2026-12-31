target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?cm@@3UM@@B" = internal constant [16 x i8] c"\01\00\00\00\03\00\00\00\05\00\00\00\08\00\00\00", align 4

@"?gm@@3UM@@A" = dso_local global [16 x i8] c"\01\00\00\00\03\00\00\00\05\00\00\00\08\00\00\00", align 4

@"?nums@@3QBHB" = internal constant [5 x i32] [i32 4, i32 8, i32 15, i32 16, i32 23], align 16

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v50 = alloca ptr, align 8
  %v51 = alloca i32, align 4
  %t0 = call i32 @"??$at@$MPEBUS@@61?cm@@3UM@@B1@@@YAHXZ"()
  %t1 = call i32 @"??$at@$MPEBUS@@61?gm@@3UM@@A1@@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 2
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$at@$MPEBH661?cm@@3UM@@BS@@b@@@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 3
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$at@$MPEBHC1?nums@@3QBHB02@@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 5
  %t9 = add nsw i32 %t6, %t8
  %t10 = sext i32 %t9 to i64
  %t11 = add i64 %t10, 99
  %t12 = add i64 %t11, 98
  %t13 = sext i32 7 to i64
  %t14 = mul i64 15, %t13
  %t15 = add i64 %t12, %t14
  %t16 = sext i32 11 to i64
  %t17 = mul i64 7, %t16
  %t18 = add i64 %t15, %t17
  %t19 = trunc i64 %t18 to i32
  ret i32 %t19
}

define internal i32 @"??$at@$MPEBUS@@61?cm@@3UM@@B1@@@YAHXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?cm@@3UM@@B", i64 4
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"??$at@$MPEBUS@@61?gm@@3UM@@A1@@@YAHXZ"() comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?gm@@3UM@@A", i64 4
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??$at@$MPEBUS@@61?gm@@3UM@@A1@@@YAHXZ" = comdat any

define internal i32 @"??$at@$MPEBH661?cm@@3UM@@BS@@b@@@@YAHXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?cm@@3UM@@B", i64 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"??$at@$MPEBHC1?nums@@3QBHB02@@@YAHXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?nums@@3QBHB", i64 12
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

