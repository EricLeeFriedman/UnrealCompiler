target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  call void @"?Make@@YA?AUV4@@M@Z"(ptr sret([16 x i8]) align 4 @"?g_Coeffs@@3UV4@@B", float 0x4000000000000000)
  ret void
}

$"?g_Coeffs@@3UV4@@B" = comdat any

@"?g_Coeffs@@3UV4@@B" = weak_odr dso_local global [16 x i8] zeroinitializer, comdat, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?g_Coeffs@@3UV4@@B", i64 4
  %t1 = load float, ptr %t0, align 4
  %t2 = fptosi float %t1 to i32
  ret i32 %t2
}

define linkonce_odr dso_local void @"?Make@@YA?AUV4@@M@Z"(ptr sret([16 x i8]) align 4 %ret, float %a0) comdat {
L0:
  %v17 = alloca float, align 4
  store float %a0, ptr %v17, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 16, i1 false)
  %t0 = load float, ptr %v17, align 4
  store float %t0, ptr %ret, align 4
  %t1 = getelementptr inbounds i8, ptr %ret, i64 4
  %t2 = load float, ptr %v17, align 4
  store float %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %ret, i64 8
  %t4 = load float, ptr %v17, align 4
  store float %t4, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %ret, i64 12
  %t6 = load float, ptr %v17, align 4
  store float %t6, ptr %t5, align 4
  ret void
}

$"?Make@@YA?AUV4@@M@Z" = comdat any

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.0", ptr null }]

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

