target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?Arr@?$Spaces@D@@2QBDB" = comdat any

@"?Arr@?$Spaces@D@@2QBDB" = weak_odr dso_local constant [4 x i8] c"abc\00", comdat, align 1

$"?Arr@?$Spaces@_W@@2QB_WB" = comdat any

@"?Arr@?$Spaces@_W@@2QB_WB" = weak_odr dso_local constant [8 x i8] c"x\00y\00z\00\00\00", comdat, align 2

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?Remove@Util@@YAHH@Z"(i32 4)
  %t1 = call zeroext i1 @"?Eval@Util@@YA_NH@Z"(i32 1)
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ 10, %L1 ], [ 0, %L2 ]
  %t3 = add nsw i32 %t0, %t2
  %t4 = call zeroext i1 @"?Eval@Util@@YA_NHH@Z"(i32 5, i32 2)
  br i1 %t4, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t5 = phi i32 [ 100, %L4 ], [ 0, %L5 ]
  %t6 = add nsw i32 %t3, %t5
  %t7 = sext i32 1 to i64
  %t8 = getelementptr inbounds i8, ptr @"?Arr@?$Spaces@D@@2QBDB", i64 %t7
  %t9 = load i8, ptr %t8, align 1
  %t10 = sext i8 %t9 to i32
  %t11 = add nsw i32 %t6, %t10
  %t12 = sext i32 2 to i64
  %t13 = mul i64 %t12, 2
  %t14 = getelementptr inbounds i8, ptr @"?Arr@?$Spaces@_W@@2QB_WB", i64 %t13
  %t15 = load i16, ptr %t14, align 2
  %t16 = zext i16 %t15 to i32
  %t17 = mul nsw i32 %t16, 1000
  %t18 = add nsw i32 %t11, %t17
  ret i32 %t18
}

define internal i32 @"?Remove@Util@@YAHH@Z"(i32 %a0) {
L0:
  %v19 = alloca i32, align 4
  store i32 %a0, ptr %v19, align 4
  %t0 = load i32, ptr %v19, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define internal zeroext i1 @"?Eval@Util@@YA_NH@Z"(i32 %a0) {
L0:
  %v24 = alloca i32, align 4
  store i32 %a0, ptr %v24, align 4
  %t0 = load i32, ptr %v24, align 4
  %t1 = call zeroext i1 @"?Eval@Util@@YA_NHH@Z"(i32 %t0, i32 3)
  ret i1 %t1
}

define internal zeroext i1 @"?Eval@Util@@YA_NHH@Z"(i32 %a0, i32 %a1) {
L0:
  %v21 = alloca i32, align 4
  %v22 = alloca i32, align 4
  store i32 %a0, ptr %v21, align 4
  store i32 %a1, ptr %v22, align 4
  %t0 = load i32, ptr %v21, align 4
  %t1 = load i32, ptr %v22, align 4
  %t2 = icmp slt i32 %t0, %t1
  ret i1 %t2
}

@.str.0 = private unnamed_addr constant [4 x i8] c"abc\00", align 1

@.str.1 = private unnamed_addr constant [4 x i16] [i16 120, i16 121, i16 122, i16 0], align 2

