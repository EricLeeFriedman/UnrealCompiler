target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v23 = alloca [8 x i8], align 4
  %v24 = alloca [8 x i8], align 4
  %v25 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v23, i8 0, i64 8, i1 false)
  store i32 3, ptr %v23, align 4
  %t0 = getelementptr inbounds i8, ptr %v23, i64 4
  store i32 4, ptr %t0, align 4
  %t1 = call i64 @"??$make@UPair@@AEAU1@$$V@@YA?AUPair@@AEAU0@@Z"(ptr %v23)
  store i64 %t1, ptr %v24, align 4
  %t2 = call i64 @"??$make@UPair@@U1@$$V@@YA?AUPair@@$$QEAU0@@Z"(ptr %v24)
  store i64 %t2, ptr %v25, align 4
  %t3 = load i32, ptr %v24, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = getelementptr inbounds i8, ptr %v25, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define linkonce_odr dso_local i64 @"??$make@UPair@@AEAU1@$$V@@YA?AUPair@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v18 = alloca ptr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %v18, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %t0, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 4
  ret i64 %t1
}

$"??$make@UPair@@AEAU1@$$V@@YA?AUPair@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local i64 @"??$make@UPair@@U1@$$V@@YA?AUPair@@$$QEAU0@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v18 = alloca ptr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %v18, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %t0, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 4
  ret i64 %t1
}

$"??$make@UPair@@U1@$$V@@YA?AUPair@@$$QEAU0@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

