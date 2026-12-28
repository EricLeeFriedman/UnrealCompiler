target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v33 = alloca [4 x i8], align 4
  %v34 = alloca i32, align 4
  %v35 = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v33, i8 0, i64 4, i1 false)
  store i32 1, ptr %v33, align 4
  call void @"?wait_one@@YAXAEAUTask@@@Z"(ptr %v33)
  call void @"?wait_all@@YAXAEAUTask@@@Z"(ptr %v33)
  store i32 2, ptr %v34, align 4
  call void @"?bump@@YAXAEAH@Z"(ptr %v34)
  call void @"?add@@YAXAEAH@Z"(ptr %v34)
  store ptr %v34, ptr %v35, align 8
  %t0 = load ptr, ptr %v35, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 100
  store i32 %t2, ptr %t0, align 4
  store ptr %v33, ptr %v36, align 8
  %t3 = load ptr, ptr %v36, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, 1000
  store i32 %t5, ptr %t3, align 4
  %t6 = load i32, ptr %v33, align 4
  %t7 = call i32 @"?read_one@@YAHAEBUTask@@@Z"(ptr %v33)
  %t8 = mul nsw i32 %t7, 0
  %t9 = add nsw i32 %t6, %t8
  %t10 = load i32, ptr %v34, align 4
  %t11 = mul nsw i32 %t10, 10000
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

define linkonce_odr dso_local void @"?wait_one@@YAXAEAUTask@@@Z"(ptr %a0) comdat {
L0:
  %v15 = alloca ptr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %v15, align 8
  call void @"?Wait@Task@@QEAAXXZ"(ptr %t0)
  ret void
}

$"?wait_one@@YAXAEAUTask@@@Z" = comdat any

define linkonce_odr dso_local void @"?wait_all@@YAXAEAUTask@@@Z"(ptr %a0) comdat {
L0:
  %v22 = alloca ptr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %v22, align 8
  call void @"?Wait@Task@@QEAAXXZ"(ptr %t0)
  ret void
}

$"?wait_all@@YAXAEAUTask@@@Z" = comdat any

define linkonce_odr dso_local void @"?bump@@YAXAEAH@Z"(ptr %a0) comdat {
L0:
  %v26 = alloca ptr, align 8
  store ptr %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %v26, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 3
  store i32 %t2, ptr %t0, align 4
  ret void
}

$"?bump@@YAXAEAH@Z" = comdat any

define linkonce_odr dso_local void @"?add@@YAXAEAH@Z"(ptr %a0) comdat {
L0:
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %v30, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 7
  store i32 %t2, ptr %t0, align 4
  ret void
}

$"?add@@YAXAEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"?read_one@@YAHAEBUTask@@@Z"(ptr %a0) comdat {
L0:
  %v24 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?read_one@@YAHAEBUTask@@@Z" = comdat any

define linkonce_odr dso_local void @"?Wait@Task@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 10
  store i32 %t2, ptr %t0, align 4
  ret void
}

$"?Wait@Task@@QEAAXXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

