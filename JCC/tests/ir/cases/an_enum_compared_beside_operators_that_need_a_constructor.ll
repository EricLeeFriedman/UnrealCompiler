target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local zeroext i1 @"?T1@@YA_NW4EV@@@Z"(i8 %a0) {
L0:
  %v44 = alloca i8, align 1
  store i8 %a0, ptr %v44, align 1
  %t0 = load i8, ptr %v44, align 1
  %t1 = zext i8 %t0 to i32
  %t2 = zext i8 1 to i32
  %t3 = icmp ne i32 %t1, %t2
  ret i1 %t3
}

define dso_local zeroext i1 @"?T2@@YA_NW4EV@@@Z"(i8 %a0) {
L0:
  %v46 = alloca i8, align 1
  store i8 %a0, ptr %v46, align 1
  %t0 = load i8, ptr %v46, align 1
  %t1 = zext i8 %t0 to i32
  %t2 = zext i8 1 to i32
  %t3 = icmp eq i32 %t1, %t2
  ret i1 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call zeroext i1 @"?T1@@YA_NW4EV@@@Z"(i8 3)
  br i1 %t0, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ 10, %L1 ], [ 0, %L2 ]
  %t2 = call zeroext i1 @"?T2@@YA_NW4EV@@@Z"(i8 1)
  br i1 %t2, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t3 = phi i32 [ 1, %L4 ], [ 0, %L5 ]
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

