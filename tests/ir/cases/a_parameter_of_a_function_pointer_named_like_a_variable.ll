target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f@@YAHN@Z"(double %a0) {
L0:
  %v11 = alloca double, align 8
  %v14 = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store double %a0, ptr %v11, align 8
  store ptr null, ptr %v14, align 8
  store ptr null, ptr %v17, align 8
  %t0 = load ptr, ptr %v14, align 8
  %t1 = icmp eq ptr %t0, null
  %t2 = load ptr, ptr %v17, align 8
  %t3 = icmp eq ptr %t2, null
  %t4 = zext i1 %t1 to i32
  %t5 = zext i1 %t3 to i32
  %t6 = add nsw i32 %t4, %t5
  %t7 = load double, ptr %v11, align 8
  %t8 = fptosi double %t7 to i32
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?f@@YAHN@Z"(double 0x4008000000000000)
  ret i32 %t0
}

