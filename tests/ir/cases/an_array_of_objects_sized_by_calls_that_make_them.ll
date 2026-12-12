target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 4 @"?Descs@@3PAUDesc@@A", i8 0, i64 32, i1 false)
  call void @"?Make@@YA?AUDesc@@HHI@Z"(ptr sret([16 x i8]) align 4 @"?Descs@@3PAUDesc@@A", i32 1, i32 2, i32 0)
  %t0 = getelementptr inbounds i8, ptr @"?Descs@@3PAUDesc@@A", i64 16
  call void @"?Make@@YA?AUDesc@@HHI@Z"(ptr sret([16 x i8]) align 4 %t0, i32 3, i32 4, i32 1)
  ret void
}

@"?Descs@@3PAUDesc@@A" = internal global [32 x i8] zeroinitializer, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v28 = alloca [16 x i8], align 8
  store ptr @"?Descs@@3PAUDesc@@A", ptr %v28, align 8
  %t0 = udiv i64 32, 16
  %t1 = getelementptr inbounds i8, ptr %v28, i64 8
  %t2 = trunc i64 %t0 to i32
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %v28, i64 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = load ptr, ptr %v28, align 8
  %t6 = sext i32 1 to i64
  %t7 = mul i64 %t6, 16
  %t8 = getelementptr inbounds i8, ptr %t5, i64 %t7
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t4, %t9
  ret i32 %t10
}

define linkonce_odr dso_local void @"?Make@@YA?AUDesc@@HHI@Z"(ptr sret([16 x i8]) align 4 %ret, i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v17 = alloca i32, align 4
  %v18 = alloca i32, align 4
  %v19 = alloca i32, align 4
  %v21 = alloca [16 x i8], align 4
  store i32 %a0, ptr %v17, align 4
  store i32 %a1, ptr %v18, align 4
  store i32 %a2, ptr %v19, align 4
  %t0 = load i32, ptr %v17, align 4
  store i32 %t0, ptr %v21, align 4
  %t1 = load i32, ptr %v18, align 4
  %t2 = getelementptr inbounds i8, ptr %v21, i64 4
  store i32 %t1, ptr %t2, align 4
  %t3 = load i32, ptr %v19, align 4
  %t4 = getelementptr inbounds i8, ptr %v21, i64 8
  store i32 %t3, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %v21, i64 12
  store float 0x47EFF933C0000000, ptr %t5, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %v21, i64 16, i1 false)
  ret void
}

$"?Make@@YA?AUDesc@@HHI@Z" = comdat any

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.0", ptr null }]

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

