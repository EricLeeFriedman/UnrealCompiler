target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f@@YAHAEBU?$TP@H@@@Z"(ptr %a0) {
L0:
  %v19 = alloca ptr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %v19, align 8
  %t1 = call ptr @"??B?$TP@H@@QEBAPEAHXZ"(ptr %t0)
  %t2 = sext i32 1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  ret i32 %t5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v22 = alloca [2 x i32], align 4
  %v23 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v22, i8 0, i64 8, i1 false)
  store i32 4, ptr %v22, align 4
  %t0 = getelementptr inbounds i8, ptr %v22, i64 4
  store i32 5, ptr %t0, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v23, i8 0, i64 8, i1 false)
  store ptr %v22, ptr %v23, align 8
  %t1 = call i32 @"?f@@YAHAEBU?$TP@H@@@Z"(ptr %v23)
  %t2 = mul nsw i32 %t1, 10
  %t3 = call i32 @"??A?$TP@H@@QEAAHH@Z"(ptr %v23, i32 1)
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define linkonce_odr dso_local ptr @"??B?$TP@H@@QEBAPEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??B?$TP@H@@QEBAPEAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??A?$TP@H@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v17, align 4
  ret i32 9
}

$"??A?$TP@H@@QEAAHH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

