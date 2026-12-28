target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v22 = alloca [4 x i8], align 4
  store i32 4, ptr %v22, align 4
  call void @"?Activate@?$Sub@UQueue@@@@QEAAXXZ"(ptr %v22)
  call void @"?Activate@?$Sub@UQueue@@@@QEAAXXZ"(ptr %v22)
  %t0 = load ptr, ptr @"?Instance@?$Sub@UQueue@@@@2PEAUQueue@@EA", align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr @"?Count@?$Sub@UQueue@@@@2HA", align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define linkonce_odr dso_local void @"?Activate@?$Sub@UQueue@@@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr @"?Instance@?$Sub@UQueue@@@@2PEAUQueue@@EA", align 8
  %t1 = load i32, ptr @"?Count@?$Sub@UQueue@@@@2HA", align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr @"?Count@?$Sub@UQueue@@@@2HA", align 4
  ret void
}

$"?Activate@?$Sub@UQueue@@@@QEAAXXZ" = comdat any

$"?Instance@?$Sub@UQueue@@@@2PEAUQueue@@EA" = comdat any

@"?Instance@?$Sub@UQueue@@@@2PEAUQueue@@EA" = linkonce_odr dso_local global ptr zeroinitializer, comdat, align 8

$"?Count@?$Sub@UQueue@@@@2HA" = comdat any

@"?Count@?$Sub@UQueue@@@@2HA" = linkonce_odr dso_local global i32 zeroinitializer, comdat, align 4

