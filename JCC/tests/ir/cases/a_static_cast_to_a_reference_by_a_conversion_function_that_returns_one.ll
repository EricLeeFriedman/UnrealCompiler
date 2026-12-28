target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v30 = alloca [4 x i8], align 4
  %v31 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v30, i8 0, i64 4, i1 false)
  store i32 3, ptr %v30, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v31, i8 0, i64 8, i1 false)
  store ptr %v30, ptr %v31, align 8
  call void @"??$g@UO@@@@YAXAEAU?$P@UO@@@@@Z"(ptr %v31)
  %t0 = load ptr, ptr %v31, align 8
  %t1 = icmp eq ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ 5, %L1 ], [ 1, %L2 ]
  ret i32 %t2
}

define linkonce_odr dso_local void @"??$g@UO@@@@YAXAEAU?$P@UO@@@@@Z"(ptr %a0) comdat {
L0:
  %v26 = alloca ptr, align 8
  store ptr %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %v26, align 8
  %t1 = call ptr @"??B?$P@UO@@@@QEAAAEAPEAUO@@XZ"(ptr %t0)
  call void @"??$h@UO@@@@YAXAEAPEAUO@@@Z"(ptr %t1)
  ret void
}

$"??$g@UO@@@@YAXAEAU?$P@UO@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??B?$P@UO@@@@QEAAAEAPEAUO@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??B?$P@UO@@@@QEAAAEAPEAUO@@XZ" = comdat any

define linkonce_odr dso_local void @"??$h@UO@@@@YAXAEAPEAUO@@@Z"(ptr %a0) comdat {
L0:
  %v22 = alloca ptr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %v22, align 8
  store ptr null, ptr %t0, align 8
  ret void
}

$"??$h@UO@@@@YAXAEAPEAUO@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

