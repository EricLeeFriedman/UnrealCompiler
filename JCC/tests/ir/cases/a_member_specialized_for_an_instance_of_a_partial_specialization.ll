target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?value@?$Info@PEAUA@@X@@2HA" = comdat any

@"?value@?$Info@PEAUA@@X@@2HA" = weak_odr dso_local global [4 x i8] c"\03\00\00\00", comdat, align 4

$"?value@?$Info@PEAUB@@X@@2HA" = comdat any

@"?value@?$Info@PEAUB@@X@@2HA" = weak_odr dso_local global [4 x i8] c"\05\00\00\00", comdat, align 4

define dso_local i32 @"?made@?$Info@PEAUA@@X@@SAHXZ"() {
L0:
  ret i32 7
}

define dso_local i32 @"?made@?$Info@PEAUB@@X@@SAHXZ"() {
L0:
  ret i32 11
}

define dso_local i32 @"?plus@?$Info@PEAUB@@X@@QEAAHH@Z"(ptr %this, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v31, align 4
  %t0 = load i32, ptr %v31, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = load i32, ptr @"?value@?$Info@PEAUA@@X@@2HA", align 4
  %t1 = load i32, ptr @"?value@?$Info@PEAUB@@X@@2HA", align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?made@?$Info@PEAUA@@X@@SAHXZ"()
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?made@?$Info@PEAUB@@X@@SAHXZ"()
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"?plus@?$Info@PEAUB@@X@@QEAAHH@Z"(ptr %m0, i32 1)
  %t11 = mul nsw i32 %t10, 100000
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

