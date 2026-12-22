target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$by_value@$2Uwrapper@@H0CK@@@@YAHXZ"()
  %t1 = call i32 @"??$pair_value@$2Upair_of@@H00H01@@@YAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"??$by_value@$2Uwrapper@@H0CK@@@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$by_reference@$1??__N2Uwrapper@@H0CK@@@@@YAHXZ"()
  %t1 = call i32 @"??$by_pointer@$1??__N2Uwrapper@@H0CK@@@@@YAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

$"??$by_value@$2Uwrapper@@H0CK@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$pair_value@$2Upair_of@@H00H01@@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$pair_reference@$1??__N2Upair_of@@H00H01@@@@YAHXZ"()
  ret i32 %t0
}

$"??$pair_value@$2Upair_of@@H00H01@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$by_reference@$1??__N2Uwrapper@@H0CK@@@@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @.str.0, align 4
  ret i32 %t0
}

$"??$by_reference@$1??__N2Uwrapper@@H0CK@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$by_pointer@$1??__N2Uwrapper@@H0CK@@@@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @.str.1, align 4
  ret i32 %t0
}

$"??$by_pointer@$1??__N2Uwrapper@@H0CK@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$pair_reference@$1??__N2Upair_of@@H00H01@@@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @.str.2, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = getelementptr inbounds i8, ptr @.str.3, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"??$pair_reference@$1??__N2Upair_of@@H00H01@@@@YAHXZ" = comdat any

@.str.0 = private unnamed_addr constant [4 x i8] c"*\00\00\00", align 4

@.str.1 = private unnamed_addr constant [4 x i8] c"*\00\00\00", align 4

@.str.2 = private unnamed_addr constant [8 x i8] c"\01\00\00\00\02\00\00\00", align 4

@.str.3 = private unnamed_addr constant [8 x i8] c"\01\00\00\00\02\00\00\00", align 4

