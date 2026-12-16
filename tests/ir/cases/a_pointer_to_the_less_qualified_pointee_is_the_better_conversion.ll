target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?pick@@YAHPEDH@Z"(ptr %a0) {
L0:
  %v24 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = load atomic volatile i32, ptr %t0 acquire, align 4
  %t2 = add nsw i32 %t1, 10
  ret i32 %t2
}

define dso_local i32 @"?pick@@YAHPEBH@Z"(ptr %a0) {
L0:
  %v26 = alloca ptr, align 8
  store ptr %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %v26, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 20
  ret i32 %t2
}

define dso_local i32 @"?pick2@@YAHPECH@Z"(ptr %a0) {
L0:
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %v28, align 8
  %t1 = load atomic volatile i32, ptr %t0 acquire, align 4
  %t2 = add nsw i32 %t1, 30
  ret i32 %t2
}

define dso_local i32 @"?pick2@@YAHPEDH@Z"(ptr %a0) {
L0:
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %v30, align 8
  %t1 = load atomic volatile i32, ptr %t0 acquire, align 4
  %t2 = add nsw i32 %t1, 40
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v33 = alloca [4 x i8], align 4
  %v34 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v33, i8 0, i64 4, i1 false)
  store i32 2, ptr %v33, align 4
  store i32 3, ptr %v34, align 4
  %t0 = call i32 @"??$load@H@@YAHPEBU?$Box@H@@@Z"(ptr %v33)
  %t1 = call i32 @"?pick@@YAHPEBH@Z"(ptr %v34)
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"?pick2@@YAHPECH@Z"(ptr %v34)
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define linkonce_odr dso_local i32 @"??$load@H@@YAHPEBU?$Box@H@@@Z"(ptr %a0) comdat {
L0:
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %v21, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

$"??$load@H@@YAHPEBU?$Box@H@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

