target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v72 = alloca [4 x i8], align 4
  %v73 = alloca [24 x i8], align 8
  %v74 = alloca [24 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v72, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v72, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v73, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v74, i8 0, i64 24, i1 false)
  %t0 = call ptr @"??$?6U?$UP@U?$Arr@HUAl@@@@@@UAl@@@@YAAEAUCAr@@AEAU0@AEAU?$Arr@U?$UP@U?$Arr@HUAl@@@@@@UAl@@@@@Z"(ptr %v72, ptr %v73)
  %t1 = call ptr @"??$?6UObj@@UAl@@@@YAAEAUCAr@@AEAU0@AEAU?$Arr@U?$UP@UObj@@@@UAl@@@@@Z"(ptr %v72, ptr %v74)
  %t2 = load i32, ptr %v72, align 4
  ret i32 %t2
}

define linkonce_odr dso_local ptr @"??$?6U?$UP@U?$Arr@HUAl@@@@@@UAl@@@@YAAEAUCAr@@AEAU0@AEAU?$Arr@U?$UP@U?$Arr@HUAl@@@@@@UAl@@@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v59 = alloca ptr, align 8
  %v60 = alloca ptr, align 8
  store ptr %a0, ptr %v59, align 8
  store ptr %a1, ptr %v60, align 8
  %t0 = load ptr, ptr %v59, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 10
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v59, align 8
  ret ptr %t3
}

$"??$?6U?$UP@U?$Arr@HUAl@@@@@@UAl@@@@YAAEAUCAr@@AEAU0@AEAU?$Arr@U?$UP@U?$Arr@HUAl@@@@@@UAl@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?6UObj@@UAl@@@@YAAEAUCAr@@AEAU0@AEAU?$Arr@U?$UP@UObj@@@@UAl@@@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v65 = alloca ptr, align 8
  %v66 = alloca ptr, align 8
  store ptr %a0, ptr %v65, align 8
  store ptr %a1, ptr %v66, align 8
  %t0 = load ptr, ptr %v65, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 100
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v65, align 8
  ret ptr %t3
}

$"??$?6UObj@@UAl@@@@YAAEAUCAr@@AEAU0@AEAU?$Arr@U?$UP@UObj@@@@UAl@@@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

