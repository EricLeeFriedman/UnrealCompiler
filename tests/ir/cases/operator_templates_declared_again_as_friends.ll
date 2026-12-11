target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v41 = alloca [4 x i8], align 4
  %v42 = alloca [8 x i8], align 8
  %v43 = alloca [8 x i8], align 8
  %v44 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v41, i8 0, i64 4, i1 false)
  store i32 1, ptr %v41, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v42, i8 0, i64 8, i1 false)
  store ptr %v41, ptr %v42, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v43, i8 0, i64 8, i1 false)
  store ptr %v41, ptr %v43, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v44, i8 0, i64 8, i1 false)
  store ptr null, ptr %v44, align 8
  %t0 = call zeroext i1 @"??$?8UP@@U0@@@YA_NAEBU?$WP@UP@@@@0@Z"(ptr %v42, ptr %v43)
  %t1 = call zeroext i1 @"??$?8UP@@U0@@@YA_NAEBU?$WP@UP@@@@0@Z"(ptr %v42, ptr %v44)
  %t2 = zext i1 %t1 to i32
  %t3 = mul nsw i32 %t2, 10
  %t4 = zext i1 %t0 to i32
  %t5 = add nsw i32 %t4, %t3
  %t6 = call zeroext i1 @"??$?8UP@@U0@@@YA_NAEBU?$WP@UP@@@@0@Z"(ptr %v42, ptr %v44)
  %t7 = xor i1 %t6, true
  %t8 = zext i1 %t7 to i32
  %t9 = mul nsw i32 %t8, 100
  %t10 = add nsw i32 %t5, %t9
  ret i32 %t10
}

define linkonce_odr dso_local zeroext i1 @"??$?8UP@@U0@@@YA_NAEBU?$WP@UP@@@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v33 = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  store ptr %a1, ptr %v34, align 8
  %t0 = load ptr, ptr %v33, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %v34, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = icmp eq ptr %t1, %t3
  ret i1 %t4
}

$"??$?8UP@@U0@@@YA_NAEBU?$WP@UP@@@@0@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

