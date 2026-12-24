target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v50 = alloca i32, align 4
  %v51 = alloca [1 x i8], align 1
  %v52 = alloca [1 x i8], align 1
  %v53 = alloca [1 x i8], align 1
  %v54 = alloca [1 x i8], align 1
  store i32 0, ptr %v50, align 4
  %t0 = call i32 @"?f@In@?$R@PEAH@@QEAAHXZ"(ptr %v51)
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"?f@In@?$R@PEAN@@QEAAHXZ"(ptr %v52)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i32, ptr @"?s@In@?$R@PEAH@@2HA", align 4
  %t6 = add nsw i32 %t4, %t5
  %t7 = load i32, ptr @"?s@In@?$R@PEAN@@2HA", align 4
  %t8 = add nsw i32 %t6, %t7
  store i32 %t8, ptr %v50, align 4
  %t9 = load i32, ptr %v50, align 4
  %t10 = mul nsw i32 %t9, 10000
  %t11 = call i32 @"?d@Deep@In@?$R@PEAH@@QEAAHXZ"(ptr %v53)
  %t12 = mul nsw i32 %t11, 100
  %t13 = add nsw i32 %t10, %t12
  %t14 = call i32 @"?d@Deep@In@?$R@PEAN@@QEAAHXZ"(ptr %v54)
  %t15 = mul nsw i32 %t14, 10
  %t16 = add nsw i32 %t13, %t15
  %t17 = load i32, ptr @"?g@@3HA", align 4
  %t18 = add nsw i32 %t16, %t17
  ret i32 %t18
}

define linkonce_odr dso_local i32 @"?f@In@?$R@PEAH@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 3
}

$"?f@In@?$R@PEAH@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@In@?$R@PEAN@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 4
}

$"?f@In@?$R@PEAN@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?d@Deep@In@?$R@PEAH@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 7
}

$"?d@Deep@In@?$R@PEAH@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?d@Deep@In@?$R@PEAN@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 8
}

$"?d@Deep@In@?$R@PEAN@@QEAAHXZ" = comdat any

$"?s@In@?$R@PEAH@@2HA" = comdat any

@"?s@In@?$R@PEAH@@2HA" = linkonce_odr dso_local global [4 x i8] c"\05\00\00\00", comdat, align 4

$"?s@In@?$R@PEAN@@2HA" = comdat any

@"?s@In@?$R@PEAN@@2HA" = linkonce_odr dso_local global [4 x i8] c"\06\00\00\00", comdat, align 4

