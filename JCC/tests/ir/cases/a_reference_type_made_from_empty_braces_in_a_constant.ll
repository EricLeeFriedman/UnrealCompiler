target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v24 = alloca i32, align 4
  %t0 = call i32 @"??$f@$02@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"??R?$IC@$02@@QEBAHXZ"(ptr %m0)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"??$f@$02@@YAHXZ"() comdat {
L0:
  %t0 = add nsw i32 3, 1
  ret i32 %t0
}

$"??$f@$02@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??R?$IC@$02@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 3
}

$"??R?$IC@$02@@QEBAHXZ" = comdat any

