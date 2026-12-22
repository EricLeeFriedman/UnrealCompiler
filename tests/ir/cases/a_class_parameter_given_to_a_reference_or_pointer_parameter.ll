target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$by_value@$2Uwrapper@@H0CK@@@@YAHXZ"()
  %t1 = call i32 @"??$pair_value@$2Upair_of@@H00H01@@@YAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  %t3 = call zeroext i1 @"??$same_object@$2Uwrapper@@H0CK@@@@YA_NXZ"()
  br i1 %t3, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t4 = phi i32 [ 100, %L1 ], [ 0, %L2 ]
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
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

define linkonce_odr dso_local zeroext i1 @"??$same_object@$2Uwrapper@@H0CK@@@@YA_NXZ"() comdat {
L0:
  %t0 = call ptr @"??$address_of_reference@$1??__N2Uwrapper@@H0CK@@@@@YAPEBUwrapper@@XZ"()
  %t1 = call ptr @"??$address_of_pointer@$1??__N2Uwrapper@@H0CK@@@@@YAPEBUwrapper@@XZ"()
  %t2 = icmp eq ptr %t0, %t1
  ret i1 %t2
}

$"??$same_object@$2Uwrapper@@H0CK@@@@YA_NXZ" = comdat any

define linkonce_odr dso_local i32 @"??$by_reference@$1??__N2Uwrapper@@H0CK@@@@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"??__N2Uwrapper@@H0CK@@@", align 4
  ret i32 %t0
}

$"??$by_reference@$1??__N2Uwrapper@@H0CK@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$by_pointer@$1??__N2Uwrapper@@H0CK@@@@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"??__N2Uwrapper@@H0CK@@@", align 4
  ret i32 %t0
}

$"??$by_pointer@$1??__N2Uwrapper@@H0CK@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$pair_reference@$1??__N2Upair_of@@H00H01@@@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"??__N2Upair_of@@H00H01@@", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = getelementptr inbounds i8, ptr @"??__N2Upair_of@@H00H01@@", i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"??$pair_reference@$1??__N2Upair_of@@H00H01@@@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$address_of_reference@$1??__N2Uwrapper@@H0CK@@@@@YAPEBUwrapper@@XZ"() comdat {
L0:
  ret ptr @"??__N2Uwrapper@@H0CK@@@"
}

$"??$address_of_reference@$1??__N2Uwrapper@@H0CK@@@@@YAPEBUwrapper@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$address_of_pointer@$1??__N2Uwrapper@@H0CK@@@@@YAPEBUwrapper@@XZ"() comdat {
L0:
  ret ptr @"??__N2Uwrapper@@H0CK@@@"
}

$"??$address_of_pointer@$1??__N2Uwrapper@@H0CK@@@@@YAPEBUwrapper@@XZ" = comdat any

$"??__N2Uwrapper@@H0CK@@@" = comdat any

@"??__N2Uwrapper@@H0CK@@@" = linkonce_odr dso_local constant [4 x i8] c"\2A\00\00\00", comdat, align 4

$"??__N2Upair_of@@H00H01@@" = comdat any

@"??__N2Upair_of@@H00H01@@" = linkonce_odr dso_local constant [8 x i8] c"\01\00\00\00\02\00\00\00", comdat, align 4

