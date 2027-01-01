target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v35 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$at@H@?$view@D@@QEBA?A_PXZ"(ptr %v35)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"??$both@N@?$view@D@@QEBAHXZ"(ptr %v35)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"??$at@H@?$view@D@@QEBA?A_PXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"??$at@$03@?$view@D@@QEBAHXZ"(ptr %t0)
  ret i32 %t1
}

$"??$at@H@?$view@D@@QEBA?A_PXZ" = comdat any

define linkonce_odr dso_local i32 @"??$both@N@?$view@D@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"??$at@$07@?$view@D@@QEBAHXZ"(ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = call i32 @"??$at@$08@?$view@D@@QEBAHXZ"(ptr %t2)
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"??$both@N@?$view@D@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$at@$03@?$view@D@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sext i32 10 to i64
  %t1 = mul i64 4, %t0
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

$"??$at@$03@?$view@D@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$at@$07@?$view@D@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sext i32 10 to i64
  %t1 = mul i64 8, %t0
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

$"??$at@$07@?$view@D@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$at@$08@?$view@D@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sext i32 10 to i64
  %t1 = mul i64 9, %t0
  %t2 = trunc i64 %t1 to i32
  ret i32 %t2
}

$"??$at@$08@?$view@D@@QEBAHXZ" = comdat any

