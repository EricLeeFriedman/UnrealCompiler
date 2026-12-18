target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v25 = alloca [4 x i8], align 4
  %v26 = alloca [4 x i8], align 4
  %v27 = alloca [4 x i8], align 4
  %v28 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v25, i8 0, i64 4, i1 false)
  store i32 1, ptr %v25, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v26, i8 0, i64 4, i1 false)
  store i32 2, ptr %v26, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v27, i8 0, i64 4, i1 false)
  store i32 3, ptr %v27, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v28, i8 0, i64 4, i1 false)
  store i32 4, ptr %v28, align 4
  %t0 = call i32 @"??$lock_free@H@@YAHPEBU?$A@H@@@Z"(ptr %v25)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"??$lock_free@H@@YAHPEDU?$A@H@@@Z"(ptr %v26)
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"??$lock_free@H@@YAHPEBU?$A@H@@@Z"(ptr %v27)
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"??$lock_free@H@@YAHPEDU?$A@H@@@Z"(ptr %v28)
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"??$lock_free@H@@YAHPEBU?$A@H@@@Z"(ptr %a0) comdat {
L0:
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v21, align 8
  ret i32 2
}

$"??$lock_free@H@@YAHPEBU?$A@H@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$lock_free@H@@YAHPEDU?$A@H@@@Z"(ptr %a0) comdat {
L0:
  %v17 = alloca ptr, align 8
  store ptr %a0, ptr %v17, align 8
  ret i32 1
}

$"??$lock_free@H@@YAHPEDU?$A@H@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

