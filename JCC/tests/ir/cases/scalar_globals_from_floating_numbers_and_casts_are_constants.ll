target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = call i32 @"?read_early@@YAHXZ"()
  store i32 %t0, ptr @"?early@@3HA", align 4
  ret void
}

@"?early@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

@"?interval@@3HA" = dso_local global [4 x i8] c"\05\00\00\00", align 4

@"?port@@3GA" = dso_local global [2 x i8] c"\07\00", align 2

@"?on@@3_NA" = dso_local global [1 x i8] c"\01", align 1

@"?inf@@3NA" = dso_local global [8 x i8] c"\00\00\00\00\00\00\F0\7F", align 8

@"?inf_f@@3MA" = dso_local global [4 x i8] c"\00\00\80\7F", align 4

@"?nan_d@@3NA" = dso_local global [8 x i8] c"\00\00\00\00\00\00\F8\7F", align 8

@"?invalid@@3PEAXEA" = dso_local global [8 x i8] c"\FF\FF\FF\FF\FF\FF\FF\FF", align 8

@"?T@Tol@@2NB" = dso_local constant double 0x3FE0000000000000, align 8

@"?P@Tol@@2NB" = dso_local constant [8 x i8] c"333333\E3?", align 8

define dso_local i32 @"?read_early@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?interval@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10000000
  %t2 = load i16, ptr @"?port@@3GA", align 2
  %t3 = zext i16 %t2 to i32
  %t4 = mul nsw i32 %t3, 100000
  %t5 = add nsw i32 %t1, %t4
  %t6 = load i8, ptr @"?on@@3_NA", align 1
  %t7 = trunc i8 %t6 to i1
  %t8 = zext i1 %t7 to i32
  %t9 = mul nsw i32 %t8, 10000
  %t10 = add nsw i32 %t5, %t9
  %t11 = load double, ptr @"?inf@@3NA", align 8
  %t12 = fcmp ogt double %t11, 0x7FE1CCF385EBC8A0
  %t13 = zext i1 %t12 to i32
  %t14 = mul nsw i32 %t13, 1000
  %t15 = add nsw i32 %t10, %t14
  %t16 = load float, ptr @"?inf_f@@3MA", align 4
  %t17 = fcmp ogt float %t16, 0x47D2CED320000000
  %t18 = zext i1 %t17 to i32
  %t19 = mul nsw i32 %t18, 100
  %t20 = add nsw i32 %t15, %t19
  %t21 = load double, ptr @"?nan_d@@3NA", align 8
  %t22 = load double, ptr @"?nan_d@@3NA", align 8
  %t23 = fcmp une double %t21, %t22
  %t24 = zext i1 %t23 to i32
  %t25 = mul nsw i32 %t24, 10
  %t26 = add nsw i32 %t20, %t25
  %t27 = load ptr, ptr @"?invalid@@3PEAXEA", align 8
  %t28 = sub nsw i32 0, 1
  %t29 = sext i32 %t28 to i64
  %t30 = inttoptr i64 %t29 to ptr
  %t31 = icmp eq ptr %t27, %t30
  %t32 = zext i1 %t31 to i32
  %t33 = add nsw i32 %t26, %t32
  %t34 = load double, ptr @"?P@Tol@@2NB", align 8
  %t35 = fcmp ogt double %t34, 0x3FE199999999999A
  br i1 %t35, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t36 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t37 = mul nsw i32 %t36, 100000000
  %t38 = add nsw i32 %t33, %t37
  ret i32 %t38
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?early@@3HA", align 4
  ret i32 %t0
}

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

