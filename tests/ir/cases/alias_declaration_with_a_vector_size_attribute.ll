target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v26 = alloca [1 x i8], align 1
  %t0 = sext i32 16 to i64
  %t1 = icmp ne i64 16, %t0
  br i1 %t1, label %L1, label %L2
L1:
  ret i32 1
L2:
  %t2 = sext i32 16 to i64
  %t3 = icmp ne i64 16, %t2
  br i1 %t3, label %L3, label %L4
L3:
  ret i32 2
L4:
  %t4 = sext i32 16 to i64
  %t5 = icmp ne i64 16, %t4
  br i1 %t5, label %L5, label %L6
L5:
  ret i32 3
L6:
  %t6 = call i32 @"?pr_size@?$S@M@@QEAAHXZ"(ptr %v26)
  %t7 = icmp ne i32 %t6, 16
  br i1 %t7, label %L7, label %L8
L7:
  ret i32 4
L8:
  %t8 = call i32 @"?pr_size2@?$S@M@@QEAAHXZ"(ptr %v26)
  %t9 = icmp ne i32 %t8, 16
  br i1 %t9, label %L9, label %L10
L9:
  ret i32 5
L10:
  ret i32 7
}

define linkonce_odr dso_local i32 @"?pr_size@?$S@M@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = trunc i64 16 to i32
  ret i32 %t0
}

$"?pr_size@?$S@M@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?pr_size2@?$S@M@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = trunc i64 16 to i32
  ret i32 %t0
}

$"?pr_size2@?$S@M@@QEAAHXZ" = comdat any

