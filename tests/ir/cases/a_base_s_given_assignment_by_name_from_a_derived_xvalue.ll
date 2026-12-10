target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v21 = alloca [12 x i8], align 4
  %v22 = alloca [12 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v21, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v21, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v22, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v22, i8 0, i64 8, i1 false)
  store i32 3, ptr %v22, align 4
  %t0 = getelementptr inbounds i8, ptr %v22, i64 4
  store i32 5, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v22, i64 8
  store i32 4, ptr %t1, align 4
  %t2 = call ptr @"??4Derived@@QEAAAEAU0@$$QEAU0@@Z"(ptr %v21, ptr %v22)
  %t3 = load i32, ptr %v21, align 4
  %t4 = getelementptr inbounds i8, ptr %v21, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t3, %t6
  %t8 = getelementptr inbounds i8, ptr %v21, i64 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = mul nsw i32 %t9, 100
  %t11 = add nsw i32 %t7, %t10
  ret i32 %t11
}

define linkonce_odr dso_local ptr @"??4Derived@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v18, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t0, ptr align 4 %t1, i64 8, i1 false)
  %t2 = load ptr, ptr %v18, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 2
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 8
  store i32 %t5, ptr %t7, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??4Derived@@QEAAAEAU0@$$QEAU0@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

