target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"??__L@YAHUZ@@@Z"(i8 %a0) {
L0:
  %v21 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v21, align 1
  ret i32 1
}

define dso_local i8 @"??__LN@@YAD$$QEAUW@0@@Z"(ptr %a0) {
L0:
  %v26 = alloca ptr, align 8
  store ptr %a0, ptr %v26, align 8
  %t0 = trunc i32 1 to i8
  ret i8 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v41 = alloca [1 x i8], align 1
  %v42 = alloca [1 x i8], align 1
  %v43 = alloca [1 x i8], align 1
  %t0 = call i32 @"??__LY@@QEAAHXZ"(ptr %v41)
  %t1 = load i8, ptr %m0, align 1
  %t2 = call i32 @"??__L@YAHUZ@@@Z"(i8 %t1)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t0, %t3
  %t5 = call i8 @"??__LN@@YAD$$QEAUW@0@@Z"(ptr %v43)
  %t6 = sext i8 %t5 to i32
  %t7 = mul nsw i32 %t6, 100
  %t8 = add nsw i32 %t4, %t7
  %t9 = sext i32 1000 to i64
  %t10 = mul i64 4, %t9
  %t11 = sext i32 %t8 to i64
  %t12 = add i64 %t11, %t10
  %t13 = trunc i64 %t12 to i32
  ret i32 %t13
}

define linkonce_odr dso_local i32 @"??__LY@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 0
}

$"??__LY@@QEAAHXZ" = comdat any

