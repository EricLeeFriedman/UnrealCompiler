target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"?newline@io@@YAAEAUOther@@AEAU2@@Z"(ptr %a0) {
L0:
  %v15 = alloca ptr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %v15, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v15, align 8
  ret ptr %t3
}

define dso_local ptr @"??6@YAAEAUOther@@AEAU0@P6AAEAU0@0@Z@Z"(ptr %a0, ptr %a1) {
L0:
  %v29 = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  store ptr %a1, ptr %v31, align 8
  %t0 = load ptr, ptr %v31, align 8
  %t1 = load ptr, ptr %v29, align 8
  %t2 = call ptr %t0(ptr %t1)
  ret ptr %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v35 = alloca [4 x i8], align 4
  %v36 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v35, i8 0, i64 4, i1 false)
  store i32 0, ptr %v35, align 4
  %t0 = call ptr @"??6Out@@QEAAAEAU0@H@Z"(ptr %v35, i32 1)
  %t1 = call ptr @"??6Out@@QEAAAEAU0@P6AAEAU0@AEAU0@@Z@Z"(ptr %t0, ptr @"??$newline@UOut@@@io@@YAAEAUOut@@AEAU1@@Z")
  %t2 = call ptr @"??6Out@@QEAAAEAU0@H@Z"(ptr %t1, i32 2)
  %t3 = call ptr @"??6Out@@QEAAAEAU0@P6AAEAU0@AEAU0@@Z@Z"(ptr %t2, ptr @"??$newline@UOut@@@io@@YAAEAUOut@@AEAU1@@Z")
  call void @llvm.memset.p0.i64(ptr align 4 %v36, i8 0, i64 4, i1 false)
  store i32 0, ptr %v36, align 4
  %t4 = call ptr @"??6@YAAEAUOther@@AEAU0@P6AAEAU0@0@Z@Z"(ptr %v36, ptr @"?newline@io@@YAAEAUOther@@AEAU2@@Z")
  %t5 = call ptr @"??6@YAAEAUOther@@AEAU0@P6AAEAU0@0@Z@Z"(ptr %t4, ptr @"?newline@io@@YAAEAUOther@@AEAU2@@Z")
  %t6 = load i32, ptr %v35, align 4
  %t7 = load i32, ptr %v36, align 4
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

define linkonce_odr dso_local ptr @"??6Out@@QEAAAEAU0@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v24, align 4
  %t0 = load i32, ptr %v24, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, %t0
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??6Out@@QEAAAEAU0@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??$newline@UOut@@@io@@YAAEAUOut@@AEAU1@@Z"(ptr %a0) comdat {
L0:
  %v18 = alloca ptr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %v18, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 10
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v18, align 8
  ret ptr %t3
}

$"??$newline@UOut@@@io@@YAAEAUOut@@AEAU1@@Z" = comdat any

define linkonce_odr dso_local ptr @"??6Out@@QEAAAEAU0@P6AAEAU0@AEAU0@@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr %t0(ptr %t1)
  ret ptr %t2
}

$"??6Out@@QEAAAEAU0@P6AAEAU0@AEAU0@@Z@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

