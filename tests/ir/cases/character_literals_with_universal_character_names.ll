target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = trunc i32 1643 to i16
  %t1 = call i32 @"?separator@@YAH_W@Z"(i16 %t0)
  %t2 = icmp ne i32 %t1, 1
  br i1 %t2, label %L2, label %L1
L1:
  %t3 = trunc i32 1644 to i16
  %t4 = call i32 @"?separator@@YAH_W@Z"(i16 %t3)
  %t5 = icmp ne i32 %t4, 2
  br label %L2
L2:
  %t6 = phi i1 [ true, %L0 ], [ %t5, %L1 ]
  br i1 %t6, label %L4, label %L3
L3:
  %t7 = trunc i32 1536 to i16
  %t8 = call i32 @"?separator@@YAH_W@Z"(i16 %t7)
  %t9 = icmp ne i32 %t8, 3
  br label %L4
L4:
  %t10 = phi i1 [ true, %L2 ], [ %t9, %L3 ]
  br i1 %t10, label %L5, label %L6
L5:
  ret i32 1
L6:
  %t11 = zext i16 233 to i32
  %t12 = icmp ne i32 %t11, 233
  br i1 %t12, label %L8, label %L7
L7:
  %t13 = zext i16 8364 to i32
  %t14 = icmp ne i32 %t13, 8364
  br label %L8
L8:
  %t15 = phi i1 [ true, %L6 ], [ %t14, %L7 ]
  br i1 %t15, label %L10, label %L9
L9:
  %t16 = icmp ne i32 8364, 8364
  br label %L10
L10:
  %t17 = phi i1 [ true, %L8 ], [ %t16, %L9 ]
  br i1 %t17, label %L11, label %L12
L11:
  ret i32 2
L12:
  %t18 = call i32 @"?separator@@YAH_W@Z"(i16 117)
  %t19 = icmp eq i32 %t18, 0
  br i1 %t19, label %L13, label %L14
L13:
  br label %L15
L14:
  br label %L15
L15:
  %t20 = phi i32 [ 0, %L13 ], [ 3, %L14 ]
  ret i32 %t20
}

define internal i32 @"?separator@@YAH_W@Z"(i16 %a0) {
L0:
  %v11 = alloca i16, align 2
  store i16 %a0, ptr %v11, align 2
  %t0 = load i16, ptr %v11, align 2
  %t1 = zext i16 %t0 to i32
  switch i32 %t1, label %L5 [
    i32 1643, label %L2
    i32 1644, label %L3
    i32 1536, label %L4
  ]
L2:
  ret i32 1
L3:
  ret i32 2
L4:
  ret i32 3
L5:
  ret i32 0
L1:
  unreachable
}

