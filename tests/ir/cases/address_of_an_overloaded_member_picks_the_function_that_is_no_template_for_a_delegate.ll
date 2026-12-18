target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v94 = alloca [1 x i8], align 1
  %t0 = call i32 @"?Go@H@@QEAAHXZ"(ptr %v94)
  ret i32 %t0
}

define dso_local void @"?Send@G@@QEAAXAEBH00@Z"(ptr %this, ptr %a0, ptr %a1, ptr %a2) {
L0:
  %this.addr = alloca ptr, align 8
  %v112 = alloca ptr, align 8
  %v113 = alloca ptr, align 8
  %v114 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v112, align 8
  store ptr %a1, ptr %v113, align 8
  store ptr %a2, ptr %v114, align 8
  ret void
}

define dso_local i32 @"?run2@@YAHXZ"() {
L0:
  %v117 = alloca [1 x i8], align 1
  %t0 = call i32 @"?Go@G@@QEAAHXZ"(ptr %v117)
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"?Go@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"??$Create@UH@@$$V@?$Del@$$A6AXAEBH00@Z@@SA?AU0@PEAUH@@P81@EAAXAEBH11@Z@Z"(ptr %t0, ptr @"?Send@H@@QEAAXAEBH00@Z")
  store i32 %t1, ptr %m0, align 4
  %t2 = load i32, ptr %m0, align 4
  ret i32 %t2
}

$"?Go@H@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?Go@G@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"??$Create@UG@@$$V@?$Del@$$A6AXAEBH00@Z@@SA?AU0@PEAUG@@P81@EAAXAEBH11@Z@Z"(ptr %t0, ptr @"?Send@G@@QEAAXAEBH00@Z")
  store i32 %t1, ptr %m0, align 4
  %t2 = load i32, ptr %m0, align 4
  ret i32 %t2
}

$"?Go@G@@QEAAHXZ" = comdat any

define linkonce_odr dso_local void @"?Send@H@@QEAAXAEBH00@Z"(ptr %this, ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v78 = alloca ptr, align 8
  %v79 = alloca ptr, align 8
  %v80 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v78, align 8
  store ptr %a1, ptr %v79, align 8
  store ptr %a2, ptr %v80, align 8
  ret void
}

$"?Send@H@@QEAAXAEBH00@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Create@UH@@$$V@?$Del@$$A6AXAEBH00@Z@@SA?AU0@PEAUH@@P81@EAAXAEBH11@Z@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v60 = alloca ptr, align 8
  %v63 = alloca ptr, align 8
  store ptr %a0, ptr %v60, align 8
  store ptr %a1, ptr %v63, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

$"??$Create@UH@@$$V@?$Del@$$A6AXAEBH00@Z@@SA?AU0@PEAUH@@P81@EAAXAEBH11@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Create@UG@@$$V@?$Del@$$A6AXAEBH00@Z@@SA?AU0@PEAUG@@P81@EAAXAEBH11@Z@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v60 = alloca ptr, align 8
  %v63 = alloca ptr, align 8
  store ptr %a0, ptr %v60, align 8
  store ptr %a1, ptr %v63, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

$"??$Create@UG@@$$V@?$Del@$$A6AXAEBH00@Z@@SA?AU0@PEAUG@@P81@EAAXAEBH11@Z@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

