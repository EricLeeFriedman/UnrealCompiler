target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v39 = alloca [4 x i8], align 4
  %v40 = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  %v42 = alloca i32, align 4
  %v43 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v39, i8 0, i64 4, i1 false)
  store i32 21, ptr %v39, align 4
  store ptr %v39, ptr %v40, align 8
  store ptr %v39, ptr %v41, align 8
  store i32 3, ptr %v42, align 4
  call void @llvm.memset.p0.i64(ptr align 1 %v43, i8 0, i64 1, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %v43, i8 0, i64 1, i1 false)
  %t0 = load ptr, ptr %v40, align 8
  %t1 = call i32 @"??$take@X@@YAHAEAUResp@@@Z"(ptr %t0)
  %t2 = load ptr, ptr %v41, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t1, %t4
  %t6 = load i32, ptr %v42, align 4
  %t7 = mul nsw i32 %t6, 1000
  %t8 = add nsw i32 %t5, %t7
  %t9 = call i32 @"?twice@?$Query@X@@QEAAHAEAUResp@@@Z"(ptr %v43, ptr %v39)
  %t10 = mul nsw i32 %t9, 100000
  %t11 = add nsw i32 %t8, %t10
  ret i32 %t11
}

define linkonce_odr dso_local i32 @"??$take@X@@YAHAEAUResp@@@Z"(ptr %a0) comdat {
L0:
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %v35, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??$take@X@@YAHAEAUResp@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?twice@?$Query@X@@QEAAHAEAUResp@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %v29, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

$"?twice@?$Query@X@@QEAAHAEAUResp@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

