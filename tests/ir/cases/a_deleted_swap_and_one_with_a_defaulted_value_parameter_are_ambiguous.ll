target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?swap@lib@@YAXAEAUOwn@1@0@Z"(ptr %a0, ptr %a1) {
L0:
  %v39 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  store ptr %a1, ptr %v40, align 8
  %t0 = load ptr, ptr %v40, align 8
  store i32 3, ptr %t0, align 4
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v39, align 8
  store i32 %t1, ptr %t2, align 4
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v70 = alloca [1 x i8], align 1
  %v71 = alloca [4 x i8], align 4
  %v72 = alloca [4 x i8], align 4
  %v73 = alloca [4 x i8], align 4
  %v74 = alloca [4 x i8], align 4
  %v75 = alloca [4 x i8], align 4
  %v76 = alloca [4 x i8], align 4
  %v77 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v71, i8 0, i64 4, i1 false)
  store i32 1, ptr %v71, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v72, i8 0, i64 4, i1 false)
  store i32 2, ptr %v72, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v73, i8 0, i64 4, i1 false)
  store i32 4, ptr %v73, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v74, i8 0, i64 4, i1 false)
  store i32 5, ptr %v74, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v75, i8 0, i64 4, i1 false)
  store i32 6, ptr %v75, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v76, i8 0, i64 4, i1 false)
  store i32 7, ptr %v76, align 4
  %t0 = call i32 @"??$?RUPlain@lib@@@Exchange@detail@lib@@QEBAHAEAUPlain@2@0@Z"(ptr %v70, ptr %v71, ptr %v72)
  %t1 = call i32 @"??$?RU?$Generic@H@lib@@@Exchange@detail@lib@@QEBAHAEAU?$Generic@H@2@0@Z"(ptr %v70, ptr %v73, ptr %v74)
  %t2 = mul nsw i32 10, %t1
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$?RAEAUOwn@lib@@AEAU01@@Exchange@detail@lib@@QEBAHAEAUOwn@2@0@Z"(ptr %v70, ptr %v75, ptr %v76)
  %t5 = mul nsw i32 100, %t4
  %t6 = add nsw i32 %t3, %t5
  store i32 %t6, ptr %v77, align 4
  %t7 = load i32, ptr %v77, align 4
  %t8 = mul nsw i32 %t7, 100
  %t9 = load i32, ptr %v71, align 4
  %t10 = mul nsw i32 %t9, 10
  %t11 = add nsw i32 %t8, %t10
  %t12 = load i32, ptr %v73, align 4
  %t13 = add nsw i32 %t11, %t12
  %t14 = load i32, ptr %v75, align 4
  %t15 = add nsw i32 %t13, %t14
  ret i32 %t15
}

define linkonce_odr dso_local i32 @"??$?RUPlain@lib@@@Exchange@detail@lib@@QEBAHAEAUPlain@2@0@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v64 = alloca ptr, align 8
  %v65 = alloca ptr, align 8
  %v68 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v64, align 8
  store ptr %a1, ptr %v65, align 8
  %t0 = load ptr, ptr %v64, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v68, ptr align 4 %t0, i64 4, i1 false)
  %t1 = load ptr, ptr %v65, align 8
  %t2 = load ptr, ptr %v64, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t2, ptr align 4 %t1, i64 4, i1 false)
  %t3 = load ptr, ptr %v65, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t3, ptr align 4 %v68, i64 4, i1 false)
  ret i32 2
}

$"??$?RUPlain@lib@@@Exchange@detail@lib@@QEBAHAEAUPlain@2@0@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?RU?$Generic@H@lib@@@Exchange@detail@lib@@QEBAHAEAU?$Generic@H@2@0@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v64 = alloca ptr, align 8
  %v65 = alloca ptr, align 8
  %v68 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v64, align 8
  store ptr %a1, ptr %v65, align 8
  %t0 = load ptr, ptr %v64, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v68, ptr align 4 %t0, i64 4, i1 false)
  %t1 = load ptr, ptr %v65, align 8
  %t2 = load ptr, ptr %v64, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t2, ptr align 4 %t1, i64 4, i1 false)
  %t3 = load ptr, ptr %v65, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t3, ptr align 4 %v68, i64 4, i1 false)
  ret i32 2
}

$"??$?RU?$Generic@H@lib@@@Exchange@detail@lib@@QEBAHAEAU?$Generic@H@2@0@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?RAEAUOwn@lib@@AEAU01@@Exchange@detail@lib@@QEBAHAEAUOwn@2@0@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v59 = alloca ptr, align 8
  %v60 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v59, align 8
  store ptr %a1, ptr %v60, align 8
  %t0 = load ptr, ptr %v59, align 8
  %t1 = load ptr, ptr %v60, align 8
  call void @"?swap@lib@@YAXAEAUOwn@1@0@Z"(ptr %t0, ptr %t1)
  ret i32 1
}

$"??$?RAEAUOwn@lib@@AEAU01@@Exchange@detail@lib@@QEBAHAEAUOwn@2@0@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

