target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?others@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %v111 = alloca i32, align 4
  %t0 = call i32 @"?f@In@?$P@PEAH@@QEAAHXZ"(ptr %m0)
  %t1 = mul nsw i32 %t0, 100000
  %t2 = call i32 @"?f@In@?$P@AEAH@@QEAAHXZ"(ptr %m1)
  %t3 = mul nsw i32 %t2, 10000
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr %v111, align 4
  %t5 = call i32 @"?f@In@?$N@PEAH@@QEAAHXZ"(ptr %m2)
  %t6 = mul nsw i32 %t5, 1000
  %t7 = call i32 @"?f@In@?$N@AEAH@@QEAAHXZ"(ptr %m3)
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t6, %t8
  %t10 = load i32, ptr %v111, align 4
  %t11 = add nsw i32 %t10, %t9
  store i32 %t11, ptr %v111, align 4
  %t12 = load i32, ptr %v111, align 4
  %t13 = call i32 @"?f@In@?$C@PEAH@@QEAAHXZ"(ptr %m4)
  %t14 = mul nsw i32 %t13, 10
  %t15 = add nsw i32 %t12, %t14
  %t16 = call i32 @"?f@In@?$C@PEAD@@QEAAHXZ"(ptr %m5)
  %t17 = add nsw i32 %t15, %t16
  ret i32 %t17
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v113 = alloca i32, align 4
  %v114 = alloca [1 x i8], align 1
  %v115 = alloca [1 x i8], align 1
  %v116 = alloca [1 x i8], align 1
  %v117 = alloca [1 x i8], align 1
  store i32 0, ptr %v113, align 4
  %t0 = call i32 @"?f@In@?$R@PEAH@@QEAAHXZ"(ptr %v114)
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"?f@In@?$R@PEAN@@QEAAHXZ"(ptr %v115)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i32, ptr @"?s@In@?$R@PEAH@@2HA", align 4
  %t6 = add nsw i32 %t4, %t5
  %t7 = load i32, ptr @"?s@In@?$R@PEAN@@2HA", align 4
  %t8 = add nsw i32 %t6, %t7
  store i32 %t8, ptr %v113, align 4
  %t9 = load i32, ptr %v113, align 4
  %t10 = mul nsw i32 %t9, 10000
  %t11 = call i32 @"?d@Deep@In@?$R@PEAH@@QEAAHXZ"(ptr %v116)
  %t12 = mul nsw i32 %t11, 100
  %t13 = add nsw i32 %t10, %t12
  %t14 = call i32 @"?d@Deep@In@?$R@PEAN@@QEAAHXZ"(ptr %v117)
  %t15 = mul nsw i32 %t14, 10
  %t16 = add nsw i32 %t13, %t15
  %t17 = load i32, ptr @"?g@@3HA", align 4
  %t18 = add nsw i32 %t16, %t17
  %t19 = call i32 @"?others@@YAHXZ"()
  %t20 = add nsw i32 %t18, %t19
  ret i32 %t20
}

define linkonce_odr dso_local i32 @"?f@In@?$P@PEAH@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?f@In@?$P@PEAH@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@In@?$P@AEAH@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"?f@In@?$P@AEAH@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@In@?$N@PEAH@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 3
}

$"?f@In@?$N@PEAH@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@In@?$N@AEAH@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 4
}

$"?f@In@?$N@AEAH@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@In@?$C@PEAH@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 5
}

$"?f@In@?$C@PEAH@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@In@?$C@PEAD@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 6
}

$"?f@In@?$C@PEAD@@QEAAHXZ" = comdat any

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

