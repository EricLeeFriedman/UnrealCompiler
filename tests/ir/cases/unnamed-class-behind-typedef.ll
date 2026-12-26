target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v30 = alloca [1 x i32], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v30, i8 0, i64 4, i1 false)
  store i32 7, ptr %v30, align 4
  %t0 = call i32 @"?twice@@YAHPEAU<unnamed-type-BP>@?A0x74C3D617@@@Z"(ptr %v30)
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"?local@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?twice@@YAHPEAU<unnamed-type-BP>@?A0x74C3D617@@@Z"(ptr %a0) {
L0:
  %v20 = alloca ptr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %v20, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

define internal i32 @"?local@@YAHXZ"() {
L0:
  %v26 = alloca [1 x i32], align 4
  %v27 = alloca [1 x i8], align 1
  %v28 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v26, i8 0, i64 4, i1 false)
  store i32 5, ptr %v26, align 4
  store ptr %v26, ptr %v28, align 8
  %t0 = load ptr, ptr %v28, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call i32 @"?get@?$A@PEAU<unnamed-type-BP>@?A0x74C3D617@@@@QEAAHPEAU<unnamed-type-BP>@?A0x74C3D617@@@Z"(ptr %v27, ptr %v26)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"?get@?$A@PEAU<unnamed-type-BP>@?A0x74C3D617@@@@QEAAHPEAU<unnamed-type-BP>@?A0x74C3D617@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %v18, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

$"?get@?$A@PEAU<unnamed-type-BP>@?A0x74C3D617@@@@QEAAHPEAU<unnamed-type-BP>@?A0x74C3D617@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

