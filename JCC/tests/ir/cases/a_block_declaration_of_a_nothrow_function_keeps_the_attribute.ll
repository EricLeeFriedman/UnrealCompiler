target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?inside@@YAHXZ"() {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  ret i32 %t3
}

define dso_local i32 @"?other@n@@YAHXZ"() {
L0:
  %t0 = zext i1 true to i32
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?inside@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 100
  %t2 = zext i1 false to i32
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 true to i32
  %t6 = add nsw i32 %t4, %t5
  %t7 = call i32 @"?other@n@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define dso_local void @"?f@@YAXXZ"() {
L0:
  ret void
}

define dso_local void @"?k@@YAXXZ"() {
L0:
  ret void
}

define dso_local void @"?m@n@@YAXXZ"() {
L0:
  ret void
}

define dso_local i32 @"?others@@YAHXZ"() {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 4
  %t2 = zext i1 false to i32
  %t3 = mul nsw i32 %t2, 2
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 false to i32
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

