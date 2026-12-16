target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v44 = alloca [8 x i8], align 4
  %v45 = alloca [8 x i8], align 8
  %v46 = alloca ptr, align 8
  %v47 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v44, i8 0, i64 8, i1 false)
  store i32 7, ptr %v44, align 4
  %t0 = getelementptr inbounds i8, ptr %v44, i64 4
  store i32 9, ptr %t0, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v45, i8 0, i64 8, i1 false)
  store ptr %v44, ptr %v45, align 8
  %t1 = call ptr @"??D?$Iter@AEAU?$Pair2@HH@@@@QEBA@XZ"(ptr %v45)
  store ptr %t1, ptr %v46, align 8
  %t2 = load ptr, ptr %v46, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 4
  store i32 %t4, ptr %t2, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v47, i8 0, i64 8, i1 false)
  store ptr %v44, ptr %v47, align 8
  %t5 = load i32, ptr %v44, align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = call i32 @"??D?$Iter@U?$Pair2@HH@@@@QEBA@XZ"(ptr %v47)
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

define linkonce_odr dso_local ptr @"??D?$Iter@AEAU?$Pair2@HH@@@@QEBA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??D?$Iter@AEAU?$Pair2@HH@@@@QEBA@XZ" = comdat any

define linkonce_odr dso_local i32 @"??D?$Iter@U?$Pair2@HH@@@@QEBA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"??D?$Iter@U?$Pair2@HH@@@@QEBA@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

