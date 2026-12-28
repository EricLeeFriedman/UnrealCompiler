target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?s@A@@2HA" = dso_local global i32 0, align 4

@"requirement_member_q0" = dso_local constant i32 7, align 4

@"requirement_member_q1" = dso_local constant i32 18, align 4

@"requirement_member_q2" = dso_local constant i32 7, align 4

@"requirement_member_q3" = dso_local constant i32 2, align 4

@"requirement_member_q4" = dso_local constant i32 19, align 4

define dso_local i32 @"?g@A@@QEAAHH@Z"(ptr %this, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v32, align 4
  ret i32 1
}

define dso_local i32 @"?f@A@@SAHH@Z"(i32 %a0) {
L0:
  %v34 = alloca i32, align 4
  store i32 %a0, ptr %v34, align 4
  ret i32 1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"requirement_member_q0", align 4
  %t1 = mul nsw i32 %t0, 64
  %t2 = load i32, ptr @"requirement_member_q1", align 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = mul nsw i32 %t3, 64
  %t5 = load i32, ptr @"requirement_member_q2", align 4
  %t6 = add nsw i32 %t4, %t5
  %t7 = mul nsw i32 %t6, 4
  %t8 = load i32, ptr @"requirement_member_q3", align 4
  %t9 = add nsw i32 %t7, %t8
  %t10 = mul nsw i32 %t9, 32
  %t11 = load i32, ptr @"requirement_member_q4", align 4
  %t12 = add nsw i32 %t10, %t11
  ret i32 %t12
}

