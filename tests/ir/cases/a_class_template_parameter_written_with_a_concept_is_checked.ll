target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %v50 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v50, i8 0, i64 4, i1 false)
  store i32 3, ptr %v50, align 4
  %t0 = load i32, ptr %v50, align 4
  %t1 = call i32 @"??$pick@H@@YAHH@Z"(i32 %t0)
  %t2 = mul nsw i32 %t1, 1000
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  %t3 = load i64, ptr %m0, align 4
  %t4 = call i32 @"??$pick@UBig@@@@YAHUBig@@@Z"(i64 %t3)
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t2, %t5
  %t7 = call i32 @"??$pick2@H@@YAHH@Z"(i32 1)
  %t8 = add nsw i32 %t6, %t7
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  %t9 = load i64, ptr %m1, align 4
  %t10 = call i32 @"??$pick2@UBig@@@@YAHUBig@@@Z"(i64 %t9)
  %t11 = add nsw i32 %t8, %t10
  ret i32 %t11
}

define linkonce_odr dso_local i32 @"??$pick@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v30 = alloca i32, align 4
  store i32 %a0, ptr %v30, align 4
  ret i32 1
}

$"??$pick@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$pick@UBig@@@@YAHUBig@@@Z"(i64 %a0) comdat {
L0:
  %v34 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v34, align 4
  ret i32 2
}

$"??$pick@UBig@@@@YAHUBig@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$pick2@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v38 = alloca i32, align 4
  store i32 %a0, ptr %v38, align 4
  ret i32 10
}

$"??$pick2@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$pick2@UBig@@@@YAHUBig@@@Z"(i64 %a0) comdat {
L0:
  %v42 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v42, align 4
  ret i32 20
}

$"??$pick2@UBig@@@@YAHUBig@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

