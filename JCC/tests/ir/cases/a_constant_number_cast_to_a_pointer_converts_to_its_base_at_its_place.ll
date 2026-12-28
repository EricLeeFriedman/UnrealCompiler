target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?one@@3PEAUB@@EA" = dso_local global [8 x i8] c"\14\00\00\00\00\00\00\00", align 8

@"?first@@3PEAUA@@EA" = dso_local global [8 x i8] c"\10\00\00\00\00\00\00\00", align 8

@"?several@@3PAPEAUB@@A" = dso_local global [16 x i8] c"4\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", align 16

@"?held@@3US@@A" = dso_local global [8 x i8] c"T\00\00\00\00\00\00\00", align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?one@@3PEAUB@@EA", align 8
  %t1 = ptrtoint ptr %t0 to i64
  %t2 = trunc i64 %t1 to i32
  %t3 = load ptr, ptr @"?first@@3PEAUA@@EA", align 8
  %t4 = ptrtoint ptr %t3 to i64
  %t5 = trunc i64 %t4 to i32
  %t6 = mul nsw i32 %t5, 100
  %t7 = add nsw i32 %t2, %t6
  %t8 = sext i32 0 to i64
  %t9 = mul i64 %t8, 8
  %t10 = getelementptr inbounds i8, ptr @"?several@@3PAPEAUB@@A", i64 %t9
  %t11 = load ptr, ptr %t10, align 8
  %t12 = ptrtoint ptr %t11 to i64
  %t13 = trunc i64 %t12 to i32
  %t14 = mul nsw i32 %t13, 10000
  %t15 = add nsw i32 %t7, %t14
  %t16 = sext i32 1 to i64
  %t17 = mul i64 %t16, 8
  %t18 = getelementptr inbounds i8, ptr @"?several@@3PAPEAUB@@A", i64 %t17
  %t19 = load ptr, ptr %t18, align 8
  %t20 = icmp eq ptr %t19, null
  %t21 = zext i1 %t20 to i32
  %t22 = mul nsw i32 %t21, 1000000
  %t23 = add nsw i32 %t15, %t22
  %t24 = load ptr, ptr @"?held@@3US@@A", align 8
  %t25 = ptrtoint ptr %t24 to i64
  %t26 = trunc i64 %t25 to i32
  %t27 = mul nsw i32 %t26, 2000000
  %t28 = add nsw i32 %t23, %t27
  ret i32 %t28
}

