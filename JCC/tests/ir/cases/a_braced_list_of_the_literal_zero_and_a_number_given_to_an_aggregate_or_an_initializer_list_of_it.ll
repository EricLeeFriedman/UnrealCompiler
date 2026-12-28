target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %v45 = alloca [1 x i8], align 1
  %v46 = alloca i32, align 4
  store i32 3, ptr %v46, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 0, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  %t1 = load i32, ptr %v46, align 4
  store i32 %t1, ptr %t0, align 4
  %t2 = call i32 @"?put@Bag@@QEAAH$$QEAUElem@@@Z"(ptr %v45, ptr %m0)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  %t3 = load i32, ptr %v46, align 4
  store i32 %t3, ptr %m1, align 4
  %t4 = getelementptr inbounds i8, ptr %m1, i64 4
  %t5 = load i32, ptr %v46, align 4
  store i32 %t5, ptr %t4, align 4
  %t6 = call i32 @"?put@Bag@@QEAAH$$QEAUElem@@@Z"(ptr %v45, ptr %m1)
  %t7 = add nsw i32 %t2, %t6
  ret i32 %t7
}

define linkonce_odr dso_local i32 @"?put@Bag@@QEAAH$$QEAUElem@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v40, align 8
  %t0 = load ptr, ptr %v40, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 10
  ret i32 %t3
}

$"?put@Bag@@QEAAH$$QEAUElem@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

