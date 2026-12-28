target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f1@@YAHAEAUBase@@@Z"(ptr %a0) {
L0:
  %v68 = alloca ptr, align 8
  store ptr %a0, ptr %v68, align 8
  %t0 = load ptr, ptr %v68, align 8
  %t1 = call ptr @"?Fn@?$Helper@UBase@@X@@SA@AEAUBase@@@Z"(ptr %t0)
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define dso_local i32 @"?f2@@YAHAEAUAdaptor@@@Z"(ptr %a0) {
L0:
  %v70 = alloca ptr, align 8
  store ptr %a0, ptr %v70, align 8
  %t0 = load ptr, ptr %v70, align 8
  %t1 = call ptr @"?Fn@?$Helper@UAdaptor@@X@@SA@AEAUAdaptor@@@Z"(ptr %t0)
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define dso_local i32 @"?f3@@YAHAEAUAdaptor@@@Z"(ptr %a0) {
L0:
  %v72 = alloca ptr, align 8
  store ptr %a0, ptr %v72, align 8
  %t0 = load ptr, ptr %v72, align 8
  %t1 = call ptr @"??$Outermost@UAdaptor@@@@YA?A_TAEAUAdaptor@@@Z"(ptr %t0)
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define dso_local i32 @"?f4@@YAHAEAUBase@@@Z"(ptr %a0) {
L0:
  %v74 = alloca ptr, align 8
  store ptr %a0, ptr %v74, align 8
  %t0 = load ptr, ptr %v74, align 8
  %t1 = call ptr @"??$Outermost@UBase@@@@YA?A_TAEAUBase@@@Z"(ptr %t0)
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define dso_local ptr @"?DA@@YA@AEAUBase@@@Z"(ptr %a0) {
L0:
  %v76 = alloca ptr, align 8
  store ptr %a0, ptr %v76, align 8
  %t0 = load ptr, ptr %v76, align 8
  ret ptr %t0
}

define dso_local ptr @"?DC@@YA@AEAH@Z"(ptr %a0) {
L0:
  %v78 = alloca ptr, align 8
  store ptr %a0, ptr %v78, align 8
  %t0 = load ptr, ptr %v78, align 8
  ret ptr %t0
}

define dso_local i32 @"?DD@@YA@UBase@@@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v80 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v80, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v80, i64 4, i1 false)
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v83 = alloca [4 x i8], align 4
  %v84 = alloca [4 x i8], align 4
  %v85 = alloca i32, align 4
  store i32 3, ptr %v83, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v84, i8 0, i64 4, i1 false)
  store i32 5, ptr %v84, align 4
  store i32 6, ptr %v85, align 4
  %t0 = call ptr @"?DC@@YA@AEAH@Z"(ptr %v85)
  store i32 7, ptr %t0, align 4
  %t1 = call ptr @"?DA@@YA@AEAUBase@@@Z"(ptr %v84)
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %t1, align 4
  %t4 = call i32 @"?f1@@YAHAEAUBase@@@Z"(ptr %v84)
  %t5 = call i32 @"?f3@@YAHAEAUAdaptor@@@Z"(ptr %v83)
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  %t8 = load i32, ptr %v85, align 4
  %t9 = mul nsw i32 %t8, 100
  %t10 = add nsw i32 %t7, %t9
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v84, i64 4, i1 false)
  %t11 = load i32, ptr %m0, align 4
  %t12 = call i32 @"?DD@@YA@UBase@@@Z"(i32 %t11)
  store i32 %t12, ptr %m1, align 4
  %t13 = load i32, ptr %m1, align 4
  %t14 = mul nsw i32 %t13, 1000
  %t15 = add nsw i32 %t10, %t14
  ret i32 %t15
}

define linkonce_odr dso_local ptr @"?Fn@?$Helper@UBase@@X@@SA@AEAUBase@@@Z"(ptr %a0) comdat {
L0:
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %v35, align 8
  ret ptr %t0
}

$"?Fn@?$Helper@UBase@@X@@SA@AEAUBase@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?Fn@?$Helper@UAdaptor@@X@@SA@AEAUAdaptor@@@Z"(ptr %a0) comdat {
L0:
  %v41 = alloca ptr, align 8
  store ptr %a0, ptr %v41, align 8
  %t0 = load ptr, ptr %v41, align 8
  %t1 = call ptr @"?outer_allocator@Adaptor@@QEAAAEAUBase@@XZ"(ptr %t0)
  %t2 = call ptr @"?Fn@?$Helper@AEAUBase@@X@@SA@AEAUBase@@@Z"(ptr %t1)
  ret ptr %t2
}

$"?Fn@?$Helper@UAdaptor@@X@@SA@AEAUAdaptor@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$Outermost@UAdaptor@@@@YA?A_TAEAUAdaptor@@@Z"(ptr %a0) comdat {
L0:
  %v44 = alloca ptr, align 8
  store ptr %a0, ptr %v44, align 8
  %t0 = load ptr, ptr %v44, align 8
  %t1 = call ptr @"?Fn@?$Helper@UAdaptor@@X@@SA@AEAUAdaptor@@@Z"(ptr %t0)
  ret ptr %t1
}

$"??$Outermost@UAdaptor@@@@YA?A_TAEAUAdaptor@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$Outermost@UBase@@@@YA?A_TAEAUBase@@@Z"(ptr %a0) comdat {
L0:
  %v44 = alloca ptr, align 8
  store ptr %a0, ptr %v44, align 8
  %t0 = load ptr, ptr %v44, align 8
  %t1 = call ptr @"?Fn@?$Helper@UBase@@X@@SA@AEAUBase@@@Z"(ptr %t0)
  ret ptr %t1
}

$"??$Outermost@UBase@@@@YA?A_TAEAUBase@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?outer_allocator@Adaptor@@QEAAAEAUBase@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?outer_allocator@Adaptor@@QEAAAEAUBase@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?Fn@?$Helper@AEAUBase@@X@@SA@AEAUBase@@@Z"(ptr %a0) comdat {
L0:
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %v35, align 8
  ret ptr %t0
}

$"?Fn@?$Helper@AEAUBase@@X@@SA@AEAUBase@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

