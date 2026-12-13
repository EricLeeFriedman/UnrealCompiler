target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v34 = alloca [4 x i8], align 4
  %v35 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v34, i8 0, i64 4, i1 false)
  store i32 7, ptr %v34, align 4
  %t0 = call ptr @"??0?$Base@UQ@@@@QEAA@PEAUQ@@@Z"(ptr %v35, ptr %v34)
  %t1 = call i32 @"?go@Leaf@@QEBAHXZ"(ptr %v35)
  ret i32 %t1
}

define linkonce_odr dso_local ptr @"??0?$Base@UQ@@@@QEAA@PEAUQ@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v17, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 3, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$Base@UQ@@@@QEAA@PEAUQ@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?go@Leaf@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = call i32 @"?twice@?$Mid@UQ@@@@QEBAHXZ"(ptr %t3)
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

$"?go@Leaf@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?twice@?$Mid@UQ@@@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 2
  ret i32 %t3
}

$"?twice@?$Mid@UQ@@@@QEBAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

