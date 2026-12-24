target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?x@B@@2HA" = dso_local global i32 3, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v25 = alloca i32, align 4
  store i32 0, ptr %v25, align 4
  call void @"?body@@YAXAEAH@Z"(ptr %v25)
  %t0 = load i32, ptr %v25, align 4
  ret i32 %t0
}

define internal void @"?body@@YAXAEAH@Z"(ptr %a0) {
L0:
  %v20 = alloca ptr, align 8
  %v22 = alloca [8 x i8], align 8
  %v23 = alloca i32, align 4
  store ptr %a0, ptr %v20, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v22, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v20, align 8
  store ptr %t0, ptr %v22, align 8
  %t1 = load i32, ptr @"?x@B@@2HA", align 4
  store i32 %t1, ptr %v23, align 4
  %t2 = load i32, ptr %v23, align 4
  %t3 = load ptr, ptr %v20, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, %t2
  store i32 %t5, ptr %t3, align 4
  %t6 = load ptr, ptr %v20, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t7, 10
  store i32 %t8, ptr %t6, align 4
  %t9 = load i32, ptr %v23, align 4
  %t10 = load ptr, ptr %v20, align 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t11, %t9
  store i32 %t12, ptr %t10, align 4
  call void @"??1D@@QEAA@XZ"(ptr %v22)
  ret void
}

define linkonce_odr dso_local void @"??1D@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 10000
  store i32 %t3, ptr %t1, align 4
  br label %L1
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1D@@QEAA@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

