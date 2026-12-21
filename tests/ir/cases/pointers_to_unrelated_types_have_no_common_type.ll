target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v41 = alloca [4 x i8], align 4
  %v42 = alloca i32, align 4
  %v43 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v41, i8 0, i64 4, i1 false)
  store i32 1, ptr %v41, align 4
  store i32 0, ptr %v42, align 4
  store i32 0, ptr %v43, align 4
  %t0 = call i32 @"??$pick@PEAUA@@@@YAHPEAUA@@@Z"(ptr %v41)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"??$pick@PEAH@@YAHPEAH@Z"(ptr %v42)
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"??$pick@PEAJ@@YAHPEAJ@Z"(ptr %v43)
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"??$pick2@PEAUA@@@@YAHPEAUA@@@Z"(ptr %v41)
  %t9 = add nsw i32 %t7, %t8
  %t10 = call i32 @"??$pick2@PEAUB@@@@YAHPEAUB@@@Z"(ptr null)
  %t11 = add nsw i32 %t9, %t10
  ret i32 %t11
}

define linkonce_odr dso_local i32 @"??$pick@PEAUA@@@@YAHPEAUA@@@Z"(ptr %a0) comdat {
L0:
  %v29 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  ret i32 2
}

$"??$pick@PEAUA@@@@YAHPEAUA@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$pick@PEAH@@YAHPEAH@Z"(ptr %a0) comdat {
L0:
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  ret i32 1
}

$"??$pick@PEAH@@YAHPEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$pick@PEAJ@@YAHPEAJ@Z"(ptr %a0) comdat {
L0:
  %v29 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  ret i32 2
}

$"??$pick@PEAJ@@YAHPEAJ@Z" = comdat any

define linkonce_odr dso_local i32 @"??$pick2@PEAUA@@@@YAHPEAUA@@@Z"(ptr %a0) comdat {
L0:
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  ret i32 20
}

$"??$pick2@PEAUA@@@@YAHPEAUA@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$pick2@PEAUB@@@@YAHPEAUB@@@Z"(ptr %a0) comdat {
L0:
  %v33 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  ret i32 10
}

$"??$pick2@PEAUB@@@@YAHPEAUB@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

