target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v45 = alloca [4 x i8], align 4
  %v46 = alloca [8 x i8], align 8
  %v47 = alloca [8 x i8], align 8
  %v48 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v45, i8 0, i64 4, i1 false)
  store i32 4, ptr %v45, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v46, i8 0, i64 8, i1 false)
  store ptr %v45, ptr %v46, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v47, i8 0, i64 8, i1 false)
  store ptr %v45, ptr %v47, align 8
  %t0 = call ptr @"??$?CUA@@$0A@@?$Ptr@UA@@@@QEBAPEAUA@@XZ"(ptr %v47)
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v48, i8 0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v48, ptr align 8 %v47, i64 8, i1 false)
  %t3 = call ptr @"??$?C$$CBUA@@$0A@@?$Ptr@$$CBUA@@@@QEBAPEBUA@@XZ"(ptr %v46)
  %t4 = call i32 @"?Get@A@@QEBAHXZ"(ptr %t3)
  %t5 = mul nsw i32 %t4, 100
  %t6 = call ptr @"??$?CUA@@$0A@@?$Ptr@UA@@@@QEBAPEAUA@@XZ"(ptr %v47)
  %t7 = load i32, ptr %t6, align 4
  %t8 = mul nsw i32 %t7, 10
  %t9 = add nsw i32 %t5, %t8
  %t10 = call ptr @"??COuter@@QEBAAEBU?$Ptr@UA@@@@XZ"(ptr %v48)
  %t11 = call ptr @"??$?CUA@@$0A@@?$Ptr@UA@@@@QEBAPEAUA@@XZ"(ptr %t10)
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t9, %t12
  ret i32 %t13
}

define linkonce_odr dso_local ptr @"??$?CUA@@$0A@@?$Ptr@UA@@@@QEBAPEAUA@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??$?CUA@@$0A@@?$Ptr@UA@@@@QEBAPEAUA@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?C$$CBUA@@$0A@@?$Ptr@$$CBUA@@@@QEBAPEBUA@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??$?C$$CBUA@@$0A@@?$Ptr@$$CBUA@@@@QEBAPEBUA@@XZ" = comdat any

define linkonce_odr dso_local i32 @"?Get@A@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

$"?Get@A@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??COuter@@QEBAAEBU?$Ptr@UA@@@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??COuter@@QEBAAEBU?$Ptr@UA@@@@XZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

