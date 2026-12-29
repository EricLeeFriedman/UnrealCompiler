target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v20 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v20, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v20, i8 0, i64 4, i1 false)
  store i32 7, ptr %v20, align 4
  %t0 = call ptr @"??CS@@SAPEAUT@@_VAEAU0@@Z"(ptr %v20)
  %t1 = load i32, ptr %t0, align 4
  %t2 = call ptr @"??CS@@SAPEAUT@@_VAEAU0@@Z"(ptr %v20)
  store i32 3, ptr %t2, align 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define linkonce_odr dso_local ptr @"??CS@@SAPEAUT@@_VAEAU0@@Z"(ptr %a0) comdat {
L0:
  %v17 = alloca ptr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %v17, align 8
  ret ptr %t0
}

$"??CS@@SAPEAUT@@_VAEAU0@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

