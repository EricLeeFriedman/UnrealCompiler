target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?s@?$S@PEAD@@2HA" = comdat any

@"?s@?$S@PEAD@@2HA" = weak_odr dso_local global [4 x i8] c"\07\00\00\00", comdat, align 4

define dso_local i32 @"?f@?$S@PEAD@@QEAAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 5
}

define dso_local i32 @"?g@?$S@PEAD@@QEAAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 6
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v40 = alloca [1 x i8], align 1
  %v41 = alloca [1 x i8], align 1
  %v42 = alloca [4 x i8], align 4
  %v43 = alloca [4 x i8], align 4
  %t0 = sext i8 97 to i64
  %t1 = call ptr @"??0?$G@_J@@QEAA@_J@Z"(ptr %v42, i64 %t0)
  %t2 = call ptr @"??0?$G@D@@QEAA@D@Z"(ptr %v43, i8 98)
  %t3 = call i32 @"?f@?$S@PEAD@@QEAAHXZ"(ptr %v40)
  %t4 = call i32 @"?f@?$S@PEAH@@QEAAHXZ"(ptr %v41)
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?g@?$S@PEAD@@QEAAHXZ"(ptr %v40)
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"?g@?$S@PEAH@@QEAAHXZ"(ptr %v41)
  %t11 = mul nsw i32 %t10, 1000
  %t12 = add nsw i32 %t9, %t11
  %t13 = load i32, ptr @"?s@?$S@PEAD@@2HA", align 4
  %t14 = mul nsw i32 %t13, 10000
  %t15 = add nsw i32 %t12, %t14
  %t16 = load i32, ptr @"?s@?$S@PEAH@@2HA", align 4
  %t17 = mul nsw i32 %t16, 100000
  %t18 = add nsw i32 %t15, %t17
  %t19 = load i32, ptr %v42, align 4
  %t20 = mul nsw i32 %t19, 1000000
  %t21 = add nsw i32 %t18, %t20
  %t22 = load i32, ptr %v43, align 4
  %t23 = mul nsw i32 %t22, 10000000
  %t24 = add nsw i32 %t21, %t23
  ret i32 %t24
}

define linkonce_odr dso_local ptr @"??0?$G@_J@@QEAA@_J@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = trunc i64 8 to i32
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$G@_J@@QEAA@_J@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$G@D@@QEAA@D@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v35, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = trunc i64 1 to i32
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$G@D@@QEAA@D@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@?$S@PEAH@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 3
}

$"?f@?$S@PEAH@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@?$S@PEAH@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"?g@?$S@PEAH@@QEAAHXZ" = comdat any

$"?s@?$S@PEAH@@2HA" = comdat any

@"?s@?$S@PEAH@@2HA" = linkonce_odr dso_local global [4 x i8] c"\03\00\00\00", comdat, align 4

