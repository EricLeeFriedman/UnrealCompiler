target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v30 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v30, i8 0, i64 8, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v30, i64 4
  store i32 7, ptr %v30, align 4
  %t1 = call i32 @"?go@S@@QEAAHXZ"(ptr %v30)
  ret i32 %t1
}

define internal void @"lambda.1"(ptr %closure, i32 %a0, ptr %a1) {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  %v24 = alloca i32, align 4
  %v27 = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v22, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 8
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v24, align 4
  store ptr %a1, ptr %v27, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v27, align 8
  %t2 = load i32, ptr %v24, align 4
  %t3 = call ptr %t1(ptr %t0, i32 %t2, i32 2)
  store ptr %t3, ptr %v28, align 8
  %t4 = load ptr, ptr %v28, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = load ptr, ptr %v22, align 8
  store i32 %t5, ptr %t6, align 4
  ret void
}

define linkonce_odr dso_local i32 @"?go@S@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v22 = alloca i32, align 4
  %v23 = alloca [16 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 0, ptr %v22, align 4
  store ptr %v22, ptr %m0, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %t0, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v23, ptr align 8 %m0, i64 16, i1 false)
  call void @"lambda.1"(ptr %v23, i32 5, ptr @"?Create@S@@QEAAPEAUNode@@HH@Z")
  %t2 = load i32, ptr %v22, align 4
  ret i32 %t2
}

$"?go@S@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?Create@S@@QEAAPEAUNode@@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca i32, align 4
  %v19 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v18, align 4
  store i32 %a1, ptr %v19, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v18, align 4
  %t3 = load i32, ptr %v19, align 4
  %t4 = mul nsw i32 %t2, %t3
  %t5 = add nsw i32 %t1, %t4
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 4
  store i32 %t5, ptr %t7, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 4
  ret ptr %t9
}

$"?Create@S@@QEAAPEAUNode@@HH@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

