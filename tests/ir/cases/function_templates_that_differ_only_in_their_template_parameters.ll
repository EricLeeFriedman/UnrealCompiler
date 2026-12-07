target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v43 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v43, i8 0, i64 4, i1 false)
  store i32 1, ptr %v43, align 4
  %t0 = call i32 @"??$Get@HX@Store@@QEBAHH@Z"(ptr %v43, i32 5)
  %t1 = trunc i32 2 to i16
  %t2 = call i32 @"??$Get@FX$0A@@Store@@QEBAHF@Z"(ptr %v43, i16 %t1)
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"??$Get@HX@Store@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v39 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v39, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v39, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$Get@HX@Store@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Get@FX$0A@@Store@@QEBAHF@Z"(ptr %this, i16 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca i16, align 2
  store ptr %this, ptr %this.addr, align 8
  store i16 %a0, ptr %v34, align 2
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i16, ptr %v34, align 2
  %t3 = sext i16 %t2 to i32
  %t4 = mul nsw i32 %t3, 100
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

$"??$Get@FX$0A@@Store@@QEBAHF@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

