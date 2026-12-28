target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Name@@3UStr@@B" = dso_local constant [40 x i8] c"visible\00\00\00\00\00\00\00\00\00\07\00\00\00\00\00\00\00\0F\00\00\00\00\00\00\00\03\00\00\00\00\00\00\00", align 8

@"?Lock@@3UMutex@@A" = dso_local global [24 x i8] c"\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\FF\FF\FF\FF\02\00\00\00", align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v57 = alloca i32, align 4
  store i32 0, ptr %v57, align 4
  %t0 = getelementptr inbounds i8, ptr @"?Name@@3UStr@@B", i64 16
  %t1 = load i64, ptr %t0, align 8
  %t2 = sext i32 7 to i64
  %t3 = icmp eq i64 %t1, %t2
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = sext i32 0 to i64
  %t5 = getelementptr inbounds i8, ptr @"?Name@@3UStr@@B", i64 %t4
  %t6 = load i8, ptr %t5, align 1
  %t7 = sext i8 %t6 to i32
  %t8 = sext i8 118 to i32
  %t9 = icmp eq i32 %t7, %t8
  br label %L2
L2:
  %t10 = phi i1 [ false, %L0 ], [ %t9, %L1 ]
  br i1 %t10, label %L3, label %L4
L3:
  %t11 = sext i32 7 to i64
  %t12 = getelementptr inbounds i8, ptr @"?Name@@3UStr@@B", i64 %t11
  %t13 = load i8, ptr %t12, align 1
  %t14 = sext i8 %t13 to i32
  %t15 = icmp eq i32 %t14, 0
  br label %L4
L4:
  %t16 = phi i1 [ false, %L2 ], [ %t15, %L3 ]
  br i1 %t16, label %L5, label %L6
L5:
  %t17 = getelementptr inbounds i8, ptr @"?Name@@3UStr@@B", i64 32
  %t18 = load i32, ptr %t17, align 4
  %t19 = icmp eq i32 %t18, 3
  br label %L6
L6:
  %t20 = phi i1 [ false, %L4 ], [ %t19, %L5 ]
  br i1 %t20, label %L7, label %L8
L7:
  %t21 = load i32, ptr %v57, align 4
  %t22 = or i32 %t21, 1
  store i32 %t22, ptr %v57, align 4
  br label %L8
L8:
  %t23 = getelementptr inbounds i8, ptr @"?Lock@@3UMutex@@A", i64 16
  %t24 = load i32, ptr %t23, align 4
  %t25 = sub nsw i32 0, 1
  %t26 = icmp eq i32 %t24, %t25
  br i1 %t26, label %L9, label %L10
L9:
  %t27 = getelementptr inbounds i8, ptr @"?Lock@@3UMutex@@A", i64 20
  %t28 = load i32, ptr %t27, align 4
  %t29 = icmp eq i32 %t28, 2
  br label %L10
L10:
  %t30 = phi i1 [ false, %L8 ], [ %t29, %L9 ]
  br i1 %t30, label %L11, label %L12
L11:
  %t31 = load i32, ptr %v57, align 4
  %t32 = or i32 %t31, 2
  store i32 %t32, ptr %v57, align 4
  br label %L12
L12:
  %t33 = load i32, ptr %v57, align 4
  ret i32 %t33
}

