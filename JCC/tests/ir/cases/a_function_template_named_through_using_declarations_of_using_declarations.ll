target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?twice@s@@YAHH@Z"(i32 %a0) {
L0:
  %v17 = alloca i32, align 4
  store i32 %a0, ptr %v17, align 4
  %t0 = load i32, ptr %v17, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %v36 = alloca [16 x i8], align 1
  %v37 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %v36, i8 0, i64 16, i1 false)
  %t0 = call ptr @"??$first@H@@YAPEAHAEAUMem@@@Z"(ptr %v36)
  store ptr %t0, ptr %v37, align 8
  %t1 = load ptr, ptr %v37, align 8
  store i32 7, ptr %t1, align 4
  store double 0x400C000000000000, ptr %m0, align 8
  %t2 = call i32 @"??$cast@HN@s@@YAHAEBN@Z"(ptr %m0)
  store double 0x4004000000000000, ptr %m1, align 8
  %t3 = call i32 @"??$cast@HN@s@@YAHAEBN@Z"(ptr %m1)
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t2, %t4
  store double 0x3FF8000000000000, ptr %m2, align 8
  %t6 = call i32 @"??$cast@HN@s@@YAHAEBN@Z"(ptr %m2)
  %t7 = mul nsw i32 %t6, 100
  %t8 = add nsw i32 %t5, %t7
  %t9 = call i32 @"?twice@s@@YAHH@Z"(i32 4)
  %t10 = mul nsw i32 %t9, 1000
  %t11 = add nsw i32 %t8, %t10
  %t12 = load ptr, ptr %v37, align 8
  %t13 = load i32, ptr %t12, align 4
  %t14 = mul nsw i32 %t13, 10000
  %t15 = add nsw i32 %t11, %t14
  ret i32 %t15
}

define linkonce_odr dso_local ptr @"??$first@H@@YAPEAHAEAUMem@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %v32, align 8
  %t1 = call ptr @"?get@Mem@@QEAAPEAXXZ"(ptr %t0)
  store ptr %t1, ptr %m0, align 8
  %t2 = call ptr @"??$cast@PEAHPEAX@s@@YAPEAHAEBQEAX@Z"(ptr %m0)
  ret ptr %t2
}

$"??$first@H@@YAPEAHAEAUMem@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$cast@HN@s@@YAHAEBN@Z"(ptr %a0) comdat {
L0:
  %v14 = alloca ptr, align 8
  store ptr %a0, ptr %v14, align 8
  %t0 = load ptr, ptr %v14, align 8
  %t1 = load double, ptr %t0, align 8
  %t2 = fptosi double %t1 to i32
  ret i32 %t2
}

$"??$cast@HN@s@@YAHAEBN@Z" = comdat any

define linkonce_odr dso_local ptr @"?get@Mem@@QEAAPEAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?get@Mem@@QEAAPEAXXZ" = comdat any

define linkonce_odr dso_local ptr @"??$cast@PEAHPEAX@s@@YAPEAHAEBQEAX@Z"(ptr %a0) comdat {
L0:
  %v14 = alloca ptr, align 8
  store ptr %a0, ptr %v14, align 8
  %t0 = load ptr, ptr %v14, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??$cast@PEAHPEAX@s@@YAPEAHAEBQEAX@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

