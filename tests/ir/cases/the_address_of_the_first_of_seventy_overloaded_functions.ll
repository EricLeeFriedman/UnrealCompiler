target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v295 = alloca ptr, align 8
  %v297 = alloca ptr, align 8
  store ptr null, ptr %v295, align 8
  store ptr @"?Get@Params@@SAHUId0@1@@Z", ptr %v295, align 8
  store ptr @"?Get@Params@@SAHUId5@1@@Z", ptr %v297, align 8
  %t0 = load ptr, ptr %v295, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 1, i1 false)
  %t1 = load i8, ptr %m0, align 1
  %t2 = call i32 %t0(i8 %t1)
  %t3 = load ptr, ptr %v297, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %m1, i8 0, i64 1, i1 false)
  %t4 = load i8, ptr %m1, align 1
  %t5 = call i32 %t3(i8 %t4)
  %t6 = mul nsw i32 %t5, 100
  %t7 = add nsw i32 %t2, %t6
  ret i32 %t7
}

define linkonce_odr dso_local i32 @"?Get@Params@@SAHUId0@1@@Z"(i8 %a0) comdat {
L0:
  %v15 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v15, align 1
  ret i32 0
}

$"?Get@Params@@SAHUId0@1@@Z" = comdat any

define linkonce_odr dso_local i32 @"?Get@Params@@SAHUId5@1@@Z"(i8 %a0) comdat {
L0:
  %v35 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v35, align 1
  ret i32 5
}

$"?Get@Params@@SAHUId5@1@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

