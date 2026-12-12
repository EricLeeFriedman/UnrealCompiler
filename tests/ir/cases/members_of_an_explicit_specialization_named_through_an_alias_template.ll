target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?Call@?$Helper@U?$PtrBase@UShader@@PEAU1@@@@@SAHH@Z"(i32 %a0) {
L0:
  %v35 = alloca i32, align 4
  store i32 %a0, ptr %v35, align 4
  %t0 = load i32, ptr %v35, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local dllexport ptr @"?Do@?$Helper@U?$PtrBase@UShader@@PEAU1@@@@@SAAEBHXZ"() {
L0:
  ret ptr @"static.38.3"
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?Call@?$Helper@U?$PtrBase@UShader@@PEAU1@@@@@SAHH@Z"(i32 2)
  %t1 = mul nsw i32 %t0, 10
  %t2 = call ptr @"?Do@?$Helper@U?$PtrBase@UShader@@PEAU1@@@@@SAAEBHXZ"()
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = call ptr @"?Do@?$Helper@H@@SAAEBHXZ"()
  %t6 = load i32, ptr %t5, align 4
  %t7 = mul nsw i32 %t6, 100
  %t8 = add nsw i32 %t4, %t7
  ret i32 %t8
}

define linkonce_odr dso_local ptr @"?Do@?$Helper@H@@SAAEBHXZ"() comdat {
L0:
  ret ptr @"?x@?1??Do@?$Helper@H@@SAAEBHXZ@4HA"
}

$"?Do@?$Helper@H@@SAAEBHXZ" = comdat any

@"static.38.3" = internal global i32 5, align 4

$"?x@?1??Do@?$Helper@H@@SAAEBHXZ@4HA" = comdat any

@"?x@?1??Do@?$Helper@H@@SAAEBHXZ@4HA" = linkonce_odr dso_local global i32 1, comdat, align 4

