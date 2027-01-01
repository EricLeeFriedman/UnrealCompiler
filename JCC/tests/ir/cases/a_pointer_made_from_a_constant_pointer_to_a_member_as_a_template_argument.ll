target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?vs@@3US@@A" = dso_local global [20 x i8] c"\06\00\00\00\07\00\00\00\01\00\00\00\02\00\00\00\03\00\00\00", align 4

@"?vv@@3PAUS@@A" = dso_local global [40 x i8] c"\01\00\00\00\02\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\03\00\00\00\04\00\00\00\05\00\00\00\06\00\00\00\00\00\00\00", align 16

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$rd@$6C1?vv@@3PAUS@@A0A@@x@@@@YAHXZ"()
  %t1 = call i32 @"??$rd@$C6C1?vv@@3PAUS@@A00@a@@00@@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$rd@$C6C1?vv@@3PAUS@@A00@a@@00@@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$rd@$C6C1?vv@@3PAUS@@A00@a@@0A@@@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"??$rd@$61?vs@@3US@@Ax@@@@YAHXZ"()
  %t11 = mul nsw i32 %t10, 10000
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

define linkonce_odr dso_local i32 @"??$rd@$6C1?vv@@3PAUS@@A0A@@x@@@@YAHXZ"() comdat {
L0:
  %t0 = icmp ne ptr @"?vv@@3PAUS@@A", null
  br i1 %t0, label %L1, label %L2
L1:
  %t1 = load i32, ptr @"?vv@@3PAUS@@A", align 4
  br label %L3
L2:
  %t2 = sub nsw i32 0, 1
  br label %L3
L3:
  %t3 = phi i32 [ %t1, %L1 ], [ %t2, %L2 ]
  ret i32 %t3
}

$"??$rd@$6C1?vv@@3PAUS@@A0A@@x@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$rd@$C6C1?vv@@3PAUS@@A00@a@@00@@@YAHXZ"() comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?vv@@3PAUS@@A", i64 32
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = getelementptr inbounds i8, ptr @"?vv@@3PAUS@@A", i64 32
  %t3 = load i32, ptr %t2, align 4
  br label %L3
L2:
  %t4 = sub nsw i32 0, 1
  br label %L3
L3:
  %t5 = phi i32 [ %t3, %L1 ], [ %t4, %L2 ]
  ret i32 %t5
}

$"??$rd@$C6C1?vv@@3PAUS@@A00@a@@00@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$rd@$C6C1?vv@@3PAUS@@A00@a@@0A@@@@YAHXZ"() comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?vv@@3PAUS@@A", i64 28
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = getelementptr inbounds i8, ptr @"?vv@@3PAUS@@A", i64 28
  %t3 = load i32, ptr %t2, align 4
  br label %L3
L2:
  %t4 = sub nsw i32 0, 1
  br label %L3
L3:
  %t5 = phi i32 [ %t3, %L1 ], [ %t4, %L2 ]
  ret i32 %t5
}

$"??$rd@$C6C1?vv@@3PAUS@@A00@a@@0A@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$rd@$61?vs@@3US@@Ax@@@@YAHXZ"() comdat {
L0:
  %t0 = icmp ne ptr @"?vs@@3US@@A", null
  br i1 %t0, label %L1, label %L2
L1:
  %t1 = load i32, ptr @"?vs@@3US@@A", align 4
  br label %L3
L2:
  %t2 = sub nsw i32 0, 1
  br label %L3
L3:
  %t3 = phi i32 [ %t1, %L1 ], [ %t2, %L2 ]
  ret i32 %t3
}

$"??$rd@$61?vs@@3US@@Ax@@@@YAHXZ" = comdat any

