target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f@@YAHZZ"(...) {
L0:
  ret i32 3
}

define dso_local i32 @"?g@@YAHZZ"(...) {
L0:
  ret i32 3
}

define dso_local i32 @"?h@@YAHZZ"(...) {
L0:
  ret i32 3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v52 = alloca [1 x i8], align 1
  %v53 = alloca i32, align 4
  %v54 = alloca [4 x i8], align 4
  store i32 5, ptr %v53, align 4
  store i32 0, ptr %v54, align 4
  %t0 = call ptr @"??6?$BOs@DU?$Tr@D@@@@QEAAAEAU0@PEBX@Z"(ptr %v54, ptr %v53)
  %t1 = call ptr @"??$?6DU?$Tr@D@@@@YAAEAU?$BOs@DU?$Tr@D@@@@AEAU0@PEBD@Z"(ptr %v54, ptr @.str.0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v52, i64 1, i1 false)
  %t2 = load i8, ptr %m0, align 1
  %t3 = call i32 (...) @"?f@@YAHZZ"(i8 %t2, ptr %v53)
  %t4 = mul nsw i32 %t3, 1000
  %t5 = sext i8 99 to i32
  %t6 = call i32 (...) @"?g@@YAHZZ"(ptr %v53, i32 %t5)
  %t7 = mul nsw i32 %t6, 100
  %t8 = add nsw i32 %t4, %t7
  %t9 = sext i8 99 to i32
  %t10 = call i32 (...) @"?h@@YAHZZ"(i32 %t9, ptr %v53)
  %t11 = mul nsw i32 %t10, 10
  %t12 = add nsw i32 %t8, %t11
  %t13 = load i32, ptr %v54, align 4
  %t14 = add nsw i32 %t12, %t13
  ret i32 %t14
}

define linkonce_odr dso_local ptr @"??6?$BOs@DU?$Tr@D@@@@QEAAAEAU0@PEBX@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v43, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store i32 3, ptr %t0, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  ret ptr %t1
}

$"??6?$BOs@DU?$Tr@D@@@@QEAAAEAU0@PEBX@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?6DU?$Tr@D@@@@YAAEAU?$BOs@DU?$Tr@D@@@@AEAU0@PEBD@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v47 = alloca ptr, align 8
  %v48 = alloca ptr, align 8
  store ptr %a0, ptr %v47, align 8
  store ptr %a1, ptr %v48, align 8
  %t0 = load ptr, ptr %v47, align 8
  store i32 9, ptr %t0, align 4
  %t1 = load ptr, ptr %v47, align 8
  ret ptr %t1
}

$"??$?6DU?$Tr@D@@@@YAAEAU?$BOs@DU?$Tr@D@@@@AEAU0@PEBD@Z" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"s\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

