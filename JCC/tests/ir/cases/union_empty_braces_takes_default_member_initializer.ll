target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?c1@@3TA@@A" = dso_local global [4 x i8] c"\D6\FF\FF\FF", align 4

@"?c2@@3TA@@A" = dso_local global [4 x i8] c"\04\00\00\00", align 4

@"?c3@@3UB@@A" = dso_local global [4 x i8] c"\0A\00\00\00", align 4

@"?c4@@3UB@@A" = dso_local global [4 x i8] c"\09\00\00\00", align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?c1@@3TA@@A", align 4
  %t1 = sub nsw i32 0, 42
  %t2 = icmp eq i32 %t0, %t1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load i8, ptr @"?c2@@3TA@@A", align 1
  %t4 = sext i8 %t3 to i32
  %t5 = icmp eq i32 %t4, 4
  br label %L2
L2:
  %t6 = phi i1 [ false, %L0 ], [ %t5, %L1 ]
  br i1 %t6, label %L3, label %L4
L3:
  %t7 = load i8, ptr @"?c3@@3UB@@A", align 1
  %t8 = sext i8 %t7 to i32
  %t9 = icmp eq i32 %t8, 10
  br label %L4
L4:
  %t10 = phi i1 [ false, %L2 ], [ %t9, %L3 ]
  br i1 %t10, label %L5, label %L6
L5:
  %t11 = load i8, ptr @"?c4@@3UB@@A", align 1
  %t12 = sext i8 %t11 to i32
  %t13 = icmp eq i32 %t12, 9
  br label %L6
L6:
  %t14 = phi i1 [ false, %L4 ], [ %t13, %L5 ]
  br i1 %t14, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t15 = phi i32 [ 7, %L7 ], [ 1, %L8 ]
  ret i32 %t15
}

