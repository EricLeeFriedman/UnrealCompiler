target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v25 = alloca [8 x i8], align 4
  %v26 = alloca [12 x i8], align 4
  %v27 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v25, i8 0, i64 8, i1 false)
  %t0 = call ptr @"??0Base@@QEAA@XZ"(ptr %v25)
  call void @llvm.memset.p0.i64(ptr align 4 %v26, i8 0, i64 12, i1 false)
  %t1 = call ptr @"??0Base@@QEAA@XZ"(ptr %v26)
  call void @llvm.memset.p0.i64(ptr align 4 %v27, i8 0, i64 4, i1 false)
  %t2 = load i32, ptr %v25, align 4
  %t3 = mul nsw i32 %t2, 1000
  %t4 = getelementptr inbounds i8, ptr %v25, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t5, 100
  %t7 = add nsw i32 %t3, %t6
  %t8 = load i32, ptr %v26, align 4
  %t9 = mul nsw i32 %t8, 10
  %t10 = add nsw i32 %t7, %t9
  %t11 = getelementptr inbounds i8, ptr %v26, i64 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t10, %t12
  %t14 = load i32, ptr %v27, align 4
  %t15 = add nsw i32 %t13, %t14
  ret i32 %t15
}

define linkonce_odr dso_local ptr @"??0Base@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 4, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Base@@QEAA@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

