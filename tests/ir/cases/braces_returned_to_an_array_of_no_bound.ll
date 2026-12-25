target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?c_u@@3PAUc_a@@A" = dso_local global [8 x i8] c"\00\00\00\00\00\00\00\00", align 4

define dso_local ptr @"?c_get@@YAAEAY0A@Uc_a@@XZ"() {
L0:
  ret ptr @"?c_u@@3PAUc_a@@A"
}

define dso_local ptr @"?c_other@@YAAEAY0A@Uc_a@@XZ"() {
L0:
  ret ptr @"?c_u@@3PAUc_a@@A"
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call ptr @"?c_get@@YAAEAY0A@Uc_a@@XZ"()
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = sext i32 0 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr @"?c_u@@3PAUc_a@@A", i64 %t5
  %t7 = icmp eq ptr %t3, %t6
  %t8 = zext i1 %t7 to i32
  %t9 = call ptr @"?c_other@@YAAEAY0A@Uc_a@@XZ"()
  %t10 = sext i32 1 to i64
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr %t9, i64 %t11
  %t13 = sext i32 1 to i64
  %t14 = mul i64 %t13, 4
  %t15 = getelementptr inbounds i8, ptr @"?c_u@@3PAUc_a@@A", i64 %t14
  %t16 = icmp eq ptr %t12, %t15
  %t17 = zext i1 %t16 to i32
  %t18 = mul nsw i32 %t17, 10
  %t19 = add nsw i32 %t8, %t18
  ret i32 %t19
}

