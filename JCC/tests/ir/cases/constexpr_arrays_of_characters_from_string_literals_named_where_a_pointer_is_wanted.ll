target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Prefix@U@@3QB_WB" = internal constant [16 x i8] c"T\00A\00r\00r\00a\00y\00<\00\00\00", align 16

@"?Longer@U@@3QBDB" = internal constant [12 x i8] c"abc\00\00\00\00\00\00\00\00\00", align 1

@"?Braced@U@@3QBDB" = internal constant [3 x i8] c"de\00", align 1

@"?Wide@U@@3QB_SB" = internal constant [8 x i8] c"\E9\00t\00\E9\00\00\00", align 2

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$get@UFOp@@@@YAHXZ"()
  %t1 = call i32 @"??$get@UFOther@@@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$len@_W@@YAHPEB_W@Z"(ptr @"?Prefix@U@@3QB_WB")
  %t5 = mul nsw i32 %t4, 1000
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$len@D@@YAHPEBD@Z"(ptr @"?Longer@U@@3QBDB")
  %t8 = mul nsw i32 %t7, 10000
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"??$len@D@@YAHPEBD@Z"(ptr @"?Braced@U@@3QBDB")
  %t11 = mul nsw i32 %t10, 100000
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"??$len@_S@@YAHPEB_S@Z"(ptr @"?Wide@U@@3QB_SB")
  %t14 = mul nsw i32 %t13, 1000000
  %t15 = add nsw i32 %t12, %t14
  %t16 = sext i32 11 to i64
  %t17 = getelementptr inbounds i8, ptr @"?Longer@U@@3QBDB", i64 %t16
  %t18 = load i8, ptr %t17, align 1
  %t19 = sext i8 %t18 to i32
  %t20 = add nsw i32 %t15, %t19
  ret i32 %t20
}

define linkonce_odr dso_local i32 @"??$get@UFOp@@@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$len@_W@@YAHPEB_W@Z"(ptr @"?Name@FOp@@2QB_WB")
  ret i32 %t0
}

$"??$get@UFOp@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$get@UFOther@@@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$len@D@@YAHPEBD@Z"(ptr @"?Name@FOther@@2QBDB")
  ret i32 %t0
}

$"??$get@UFOther@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$len@_W@@YAHPEB_W@Z"(ptr %a0) comdat {
L0:
  %v23 = alloca ptr, align 8
  %v26 = alloca i32, align 4
  store ptr %a0, ptr %v23, align 8
  store i32 0, ptr %v26, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v23, align 8
  %t1 = load i32, ptr %v26, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 2
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  %t5 = load i16, ptr %t4, align 2
  %t6 = icmp ne i16 %t5, 0
  br i1 %t6, label %L2, label %L3
L2:
  %t7 = load i32, ptr %v26, align 4
  %t8 = add nsw i32 %t7, 1
  store i32 %t8, ptr %v26, align 4
  br label %L1
L3:
  %t9 = load i32, ptr %v26, align 4
  ret i32 %t9
}

$"??$len@_W@@YAHPEB_W@Z" = comdat any

define linkonce_odr dso_local i32 @"??$len@D@@YAHPEBD@Z"(ptr %a0) comdat {
L0:
  %v23 = alloca ptr, align 8
  %v26 = alloca i32, align 4
  store ptr %a0, ptr %v23, align 8
  store i32 0, ptr %v26, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v23, align 8
  %t1 = load i32, ptr %v26, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i8, ptr %t3, align 1
  %t5 = icmp ne i8 %t4, 0
  br i1 %t5, label %L2, label %L3
L2:
  %t6 = load i32, ptr %v26, align 4
  %t7 = add nsw i32 %t6, 1
  store i32 %t7, ptr %v26, align 4
  br label %L1
L3:
  %t8 = load i32, ptr %v26, align 4
  ret i32 %t8
}

$"??$len@D@@YAHPEBD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$len@_S@@YAHPEB_S@Z"(ptr %a0) comdat {
L0:
  %v23 = alloca ptr, align 8
  %v26 = alloca i32, align 4
  store ptr %a0, ptr %v23, align 8
  store i32 0, ptr %v26, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v23, align 8
  %t1 = load i32, ptr %v26, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 2
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  %t5 = load i16, ptr %t4, align 2
  %t6 = icmp ne i16 %t5, 0
  br i1 %t6, label %L2, label %L3
L2:
  %t7 = load i32, ptr %v26, align 4
  %t8 = add nsw i32 %t7, 1
  store i32 %t8, ptr %v26, align 4
  br label %L1
L3:
  %t9 = load i32, ptr %v26, align 4
  ret i32 %t9
}

$"??$len@_S@@YAHPEB_S@Z" = comdat any

@.str.0 = private unnamed_addr constant [8 x i16] [i16 84, i16 65, i16 114, i16 114, i16 97, i16 121, i16 60, i16 0], align 2

@.str.1 = private unnamed_addr constant [4 x i8] c"abc\00", align 1

@.str.2 = private unnamed_addr constant [3 x i8] c"de\00", align 1

@.str.3 = private unnamed_addr constant [4 x i16] [i16 233, i16 116, i16 233, i16 0], align 2

@.str.4 = private unnamed_addr constant [28 x i16] [i16 81, i16 117, i16 101, i16 114, i16 121, i16 65, i16 99, i16 104, i16 105, i16 101, i16 118, i16 101, i16 109, i16 101, i16 110, i16 116, i16 68, i16 101, i16 102, i16 105, i16 110, i16 105, i16 116, i16 105, i16 111, i16 110, i16 115, i16 0], align 2

@.str.5 = private unnamed_addr constant [7 x i8] c"Other\0A\00", align 1

$"?Name@FOp@@2QB_WB" = comdat any

@"?Name@FOp@@2QB_WB" = linkonce_odr dso_local constant [56 x i8] c"Q\00u\00e\00r\00y\00A\00c\00h\00i\00e\00v\00e\00m\00e\00n\00t\00D\00e\00f\00i\00n\00i\00t\00i\00o\00n\00s\00\00\00", comdat, align 16

$"?Name@FOther@@2QBDB" = comdat any

@"?Name@FOther@@2QBDB" = linkonce_odr dso_local constant [7 x i8] c"Other\0A\00", comdat, align 1

