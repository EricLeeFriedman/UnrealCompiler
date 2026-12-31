target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?constants@@3QBUS@@B" = internal constant [24 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00", align 16

@"?variables@@3PAUS@@A" = dso_local global [24 x i8] zeroinitializer, align 16

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v39 = alloca i32, align 4
  store i32 15, ptr %v39, align 4
  %t0 = load i32, ptr %v39, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"??$second@$C1?constants@@3QBUS@@B00@@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"??$second@$C1?constants@@3QBUS@@B00@@@YAHXZ"() {
L0:
  %v37 = alloca i8, align 1
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v37, align 1
  %t1 = load i8, ptr %v37, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = getelementptr inbounds i8, ptr @"?constants@@3QBUS@@B", i64 12
  %t4 = load i32, ptr %t3, align 4
  br label %L3
L2:
  %t5 = sub nsw i32 0, 1
  br label %L3
L3:
  %t6 = phi i32 [ %t4, %L1 ], [ %t5, %L2 ]
  ret i32 %t6
}

