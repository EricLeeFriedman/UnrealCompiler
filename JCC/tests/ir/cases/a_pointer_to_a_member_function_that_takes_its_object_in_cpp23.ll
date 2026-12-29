target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v19 = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  %v21 = alloca [4 x i8], align 4
  store ptr @"?f@S@@SAH_VAEAU1@@Z", ptr %v19, align 8
  store ptr @"?f@S@@SAH_VAEAU1@@Z", ptr %v20, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v21, i8 0, i64 4, i1 false)
  store i32 42, ptr %v21, align 4
  %t0 = load ptr, ptr %v19, align 8
  %t1 = call i32 %t0(ptr %v21)
  %t2 = load ptr, ptr %v20, align 8
  %t3 = call i32 %t2(ptr %v21)
  %t4 = add nsw i32 %t1, %t3
  %t5 = sub nsw i32 %t4, 84
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"?f@S@@SAH_VAEAU1@@Z"(ptr %a0) comdat {
L0:
  %v14 = alloca ptr, align 8
  store ptr %a0, ptr %v14, align 8
  %t0 = load ptr, ptr %v14, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?f@S@@SAH_VAEAU1@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

