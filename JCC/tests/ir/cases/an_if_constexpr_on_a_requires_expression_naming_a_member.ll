target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v30 = alloca [4 x i8], align 4
  %v31 = alloca [4 x i8], align 4
  %v32 = alloca [8 x i8], align 8
  %v33 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v30, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v30, i8 0, i64 4, i1 false)
  store i32 0, ptr %v30, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v31, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v31, i8 0, i64 4, i1 false)
  store i32 0, ptr %v31, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v32, i8 0, i64 8, i1 false)
  store ptr %v30, ptr %v32, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v33, i8 0, i64 8, i1 false)
  store ptr %v31, ptr %v33, align 8
  %t0 = call i32 @"?Done@?$Iter@URelaxing@@@@QEAAHXZ"(ptr %v32)
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"?Done@?$Iter@UPlain@@@@QEAAHXZ"(ptr %v33)
  %t3 = add nsw i32 %t1, %t2
  %t4 = load i32, ptr %v30, align 4
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"?Done@?$Iter@URelaxing@@@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  call void @"?Relax@Relaxing@@QEAAXXZ"(ptr %t1)
  ret i32 1
}

$"?Done@?$Iter@URelaxing@@@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?Done@?$Iter@UPlain@@@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"?Done@?$Iter@UPlain@@@@QEAAHXZ" = comdat any

define linkonce_odr dso_local void @"?Relax@Relaxing@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store i32 7, ptr %t0, align 4
  ret void
}

$"?Relax@Relaxing@@QEAAXXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

