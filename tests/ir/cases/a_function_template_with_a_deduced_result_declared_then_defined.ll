target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %v51 = alloca [1 x i8], align 1
  %v52 = alloca [8 x i8], align 8
  store i32 1, ptr %m0, align 4
  call void @"??$pack@HHUConv@@@@YA?A_PAEBH$$QEAUConv@@@Z"(ptr sret([8 x i8]) align 8 %v52, ptr %m0, ptr %m1)
  ret i32 1
}

define linkonce_odr dso_local void @"??$pack@HHUConv@@@@YA?A_PAEBH$$QEAUConv@@@Z"(ptr sret([8 x i8]) align 8 %ret, ptr %a0, ptr %a1) comdat {
L0:
  %v39 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  store ptr %a1, ptr %v40, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v40, align 8
  store ptr %t0, ptr %ret, align 8
  ret void
}

$"??$pack@HHUConv@@@@YA?A_PAEBH$$QEAUConv@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

