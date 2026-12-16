target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"?hex@@YAAEAUIos@@AEAU1@@Z"(ptr %a0) {
L0:
  %v14 = alloca ptr, align 8
  store ptr %a0, ptr %v14, align 8
  %t0 = load ptr, ptr %v14, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = or i32 %t1, 16
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v14, align 8
  ret ptr %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v45 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v45, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v45, i8 0, i64 8, i1 false)
  %t0 = call ptr @"??6?$Sstream@DUTraits@@@@QEAAAEAU0@P6AAEAUIos@@AEAU1@@Z@Z"(ptr %v45, ptr @"?hex@@YAAEAUIos@@AEAU1@@Z")
  %t1 = call ptr @"??6?$Sstream@DUTraits@@@@QEAAAEAU0@H@Z"(ptr %t0, i32 5)
  %t2 = load i32, ptr %v45, align 4
  %t3 = getelementptr inbounds i8, ptr %v45, i64 4
  %t4 = load i8, ptr %t3, align 1
  %t5 = sext i8 %t4 to i32
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

define linkonce_odr dso_local ptr @"??6?$Sstream@DUTraits@@@@QEAAAEAU0@P6AAEAUIos@@AEAU1@@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %v28, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr %t0(ptr %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??6?$Sstream@DUTraits@@@@QEAAAEAU0@P6AAEAUIos@@AEAU1@@Z@Z" = comdat any

define linkonce_odr dso_local ptr @"??6?$Sstream@DUTraits@@@@QEAAAEAU0@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v30, align 4
  %t0 = load i32, ptr %v30, align 4
  %t1 = trunc i32 %t0 to i8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  store i8 %t1, ptr %t3, align 1
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??6?$Sstream@DUTraits@@@@QEAAAEAU0@H@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

