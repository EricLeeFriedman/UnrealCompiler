target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"?Load@M@@QEAAAEAUI@@H@Z"(ptr %this, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v23, align 4
  %t0 = load i32, ptr %v23, align 4
  %t1 = mul nsw i32 %t0, 100
  store i32 %t1, ptr @"static.25.0", align 4
  ret ptr @"static.25.0"
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v30 = alloca [4 x i8], align 4
  %v31 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v30, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v30, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %v31, i8 0, i64 1, i1 false)
  %t0 = call i32 @"?Start@Mod@@QEAAHXZ"(ptr %v30)
  %t1 = call ptr @"?Load@M@@QEAAAEAUI@@H@Z"(ptr %v31, i32 5)
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"?Start@Mod@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??$Load@UI@@@M@@SAAEAUI@@H@Z"(i32 3)
  %t1 = load i32, ptr %t0, align 4
  %t2 = call ptr @"??$Load@UI@@@M@@SAAEAUI@@H@Z"(i32 4)
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"?Start@Mod@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$Load@UI@@@M@@SAAEAUI@@H@Z"(i32 %a0) comdat {
L0:
  %v19 = alloca i32, align 4
  store i32 %a0, ptr %v19, align 4
  %t0 = load i32, ptr %v19, align 4
  %t1 = load i32, ptr @"?t@?1???$Load@UI@@@M@@SAAEAUI@@H@Z@4U2@A", align 4
  %t2 = add nsw i32 %t1, %t0
  store i32 %t2, ptr @"?t@?1???$Load@UI@@@M@@SAAEAUI@@H@Z@4U2@A", align 4
  ret ptr @"?t@?1???$Load@UI@@@M@@SAAEAUI@@H@Z@4U2@A"
}

$"??$Load@UI@@@M@@SAAEAUI@@H@Z" = comdat any

@"static.25.0" = internal global [4 x i8] zeroinitializer, align 4

$"?t@?1???$Load@UI@@@M@@SAAEAUI@@H@Z@4U2@A" = comdat any

@"?t@?1???$Load@UI@@@M@@SAAEAUI@@H@Z@4U2@A" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

