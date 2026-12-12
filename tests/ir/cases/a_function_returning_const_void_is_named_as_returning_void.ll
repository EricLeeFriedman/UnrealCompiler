target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?A@@YAXH@Z"(i32 %a0) {
L0:
  %v11 = alloca i32, align 4
  store i32 %a0, ptr %v11, align 4
  ret void
}

define dso_local i32 @"?B@@YA?BHH@Z"(i32 %a0) {
L0:
  %v13 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  %t0 = load i32, ptr %v13, align 4
  ret i32 %t0
}

define dso_local zeroext i1 @"?C@@YA?B_NH@Z"(i32 %a0) {
L0:
  %v15 = alloca i32, align 4
  store i32 %a0, ptr %v15, align 4
  %t0 = load i32, ptr %v15, align 4
  %t1 = icmp ne i32 %t0, 0
  ret i1 %t1
}

define dso_local void @"?D@@YAXXZ"() {
L0:
  ret void
}

define dso_local i32 @"?F@@YA?BW4E@@XZ"() {
L0:
  ret i32 0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  call void @"?A@@YAXH@Z"(i32 1)
  call void @"?D@@YAXXZ"()
  %t0 = call i32 @"?B@@YA?BHH@Z"(i32 2)
  %t1 = call zeroext i1 @"?C@@YA?B_NH@Z"(i32 3)
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?F@@YA?BW4E@@XZ"()
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

