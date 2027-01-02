target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"static.14.0", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"static.14.0", align 4
  ret i32 %t0
}

define dso_local i32 @"?st@C@@SAHXZ"() section ".cls" {
L0:
  ret i32 3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v29 = alloca [1 x i8], align 1
  %v30 = alloca [1 x i8], align 1
  %v31 = alloca [1 x i8], align 1
  %t0 = call i32 @"?f@@YAHXZ"()
  %t1 = call i32 @"?g@@YAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"?in@C@@QEAAHXZ"(ptr %v29)
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"?st@C@@SAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  %t7 = call i32 @"?n@N@C@@QEAAHXZ"(ptr %v30)
  %t8 = add nsw i32 %t6, %t7
  %t9 = call i32 @"?w@?$W@H@@QEAAHXZ"(ptr %v31)
  %t10 = add nsw i32 %t8, %t9
  ret i32 %t10
}

define linkonce_odr dso_local i32 @"?g@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?il@?1??g@@YAHXZ@4HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?il@?1??g@@YAHXZ@4HA", align 4
  ret i32 %t0
}

$"?g@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?in@C@@QEAAHXZ"(ptr %this) section ".cls" comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?in@C@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?n@N@C@@QEAAHXZ"(ptr %this) section ".cls" comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"?n@N@C@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?w@?$W@H@@QEAAHXZ"(ptr %this) section ".tc" comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 4
}

$"?w@?$W@H@@QEAAHXZ" = comdat any

@"static.14.0" = internal global i32 4, section ".mine", align 4

$"?il@?1??g@@YAHXZ@4HA" = comdat any

@"?il@?1??g@@YAHXZ@4HA" = linkonce_odr dso_local global i32 6, section ".mine", comdat, align 4

