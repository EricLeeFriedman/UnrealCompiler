target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?first@@YAHXZ"() {
L0:
  ret i32 400
}

define dso_local i32 @"?second@@YAHH@Z"(i32 %a0) {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = load i32, ptr %v12, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v20 = alloca [4 x i8], align 4
  %v21 = alloca i32, align 4
  store i32 700, ptr %v20, align 4
  %t0 = call i32 @"?second@@YAHH@Z"(i32 902)
  store i32 %t0, ptr %v21, align 4
  %t1 = call i32 @"?first@@YAHXZ"()
  %t2 = icmp eq i32 %t1, 400
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load i32, ptr %v21, align 4
  %t4 = icmp eq i32 %t3, 902
  br label %L2
L2:
  %t5 = phi i1 [ false, %L0 ], [ %t4, %L1 ]
  br i1 %t5, label %L3, label %L4
L3:
  %t6 = load i32, ptr %v20, align 4
  %t7 = icmp eq i32 %t6, 700
  br label %L4
L4:
  %t8 = phi i1 [ false, %L2 ], [ %t7, %L3 ]
  br i1 %t8, label %L5, label %L6
L5:
  %t9 = icmp eq i32 800, 800
  br label %L6
L6:
  %t10 = phi i1 [ false, %L4 ], [ %t9, %L5 ]
  %t11 = zext i1 %t10 to i32
  ret i32 %t11
}

