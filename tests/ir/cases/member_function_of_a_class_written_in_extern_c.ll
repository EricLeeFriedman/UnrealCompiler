target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"plain"(i32 %a0) {
L0:
  %v18 = alloca i32, align 4
  store i32 %a0, ptr %v18, align 4
  %t0 = load i32, ptr %v18, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v21 = alloca [8 x i8], align 4
  %v22 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v21, i8 0, i64 8, i1 false)
  store i32 5, ptr %v21, align 4
  %t0 = getelementptr inbounds i8, ptr %v21, i64 4
  store i32 1, ptr %t0, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v22, i8 0, i64 8, i1 false)
  store i32 7, ptr %v22, align 4
  %t1 = getelementptr inbounds i8, ptr %v22, i64 4
  store i32 0, ptr %t1, align 4
  %t2 = call i32 @"?hint@Stats@@QEBAHXZ"(ptr %v21)
  %t3 = call i32 @"?hint@Stats@@QEBAHXZ"(ptr %v22)
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"plain"(i32 2)
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"?hint@Stats@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = and i32 %t2, 1
  %t4 = icmp ne i32 %t3, 0
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load i32, ptr %t5, align 4
  ret i32 %t6
L2:
  %t7 = sub nsw i32 0, 1
  ret i32 %t7
}

$"?hint@Stats@@QEBAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

