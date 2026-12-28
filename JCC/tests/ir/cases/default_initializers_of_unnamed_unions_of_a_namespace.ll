target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"anonymous.union.11", align 4
  %t1 = icmp ne i32 %t0, 7
  br i1 %t1, label %L2, label %L1
L1:
  %t2 = getelementptr inbounds i8, ptr @"anonymous.union.13", i64 4
  %t3 = load i16, ptr %t2, align 2
  %t4 = sext i16 %t3 to i32
  %t5 = icmp ne i32 %t4, 5
  br label %L2
L2:
  %t6 = phi i1 [ true, %L0 ], [ %t5, %L1 ]
  br i1 %t6, label %L4, label %L3
L3:
  %t7 = load i32, ptr @"anonymous.union.13", align 4
  %t8 = icmp ne i32 %t7, 0
  br label %L4
L4:
  %t9 = phi i1 [ true, %L2 ], [ %t8, %L3 ]
  br i1 %t9, label %L6, label %L5
L5:
  %t10 = load i8, ptr @"anonymous.union.19", align 1
  %t11 = sext i8 %t10 to i32
  %t12 = sext i8 113 to i32
  %t13 = icmp ne i32 %t11, %t12
  br label %L6
L6:
  %t14 = phi i1 [ true, %L4 ], [ %t13, %L5 ]
  br i1 %t14, label %L7, label %L8
L7:
  call void @"abort"()
  br label %L8
L8:
  ret i32 0
}

@"anonymous.union.11" = internal global [4 x i8] c"\07\00\00\00", align 4

@"anonymous.union.13" = internal global [8 x i8] c"\00\00\00\00\05\00\00\00", align 4

@"anonymous.union.19" = internal global [4 x i8] c"\71\00\00\00", align 4

declare dso_local void @"abort"()

