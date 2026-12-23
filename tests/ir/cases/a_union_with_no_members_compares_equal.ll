target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v16 = alloca [1 x i8], align 1
  %v17 = alloca [1 x i8], align 1
  %t0 = call zeroext i1 @"??8A@@QEBA_NAEBT0@@Z"(ptr %v16, ptr %v17)
  %t1 = zext i1 %t0 to i32
  %t2 = mul nsw i32 %t1, 10
  %t3 = call zeroext i1 @"??8A@@QEBA_NAEBT0@@Z"(ptr %v16, ptr %v17)
  %t4 = xor i1 %t3, true
  %t5 = zext i1 %t4 to i32
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

define linkonce_odr dso_local zeroext i1 @"??8A@@QEBA_NAEBT0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v13 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v13, align 8
  %t0 = load ptr, ptr %v13, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  ret i1 true
L1:
  ret i1 false
}

$"??8A@@QEBA_NAEBT0@@Z" = comdat any

