target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v33 = alloca [4 x i8], align 4
  %v34 = alloca [4 x i8], align 4
  %v35 = alloca [4 x i8], align 4
  %v36 = alloca [1 x i8], align 1
  %v37 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v33, i8 0, i64 4, i1 false)
  store i32 7, ptr %v33, align 4
  call void @"??BV@@QEBA?AUW@@XZ"(ptr %v33, ptr sret([4 x i8]) align 4 %v34)
  call void @"??BV@@QEBA?AUW@@XZ"(ptr %v33, ptr sret([4 x i8]) align 4 %v35)
  call void @"??BYMWD@@QEBA?AUSD@@XZ"(ptr %v36, ptr sret([4 x i8]) align 4 %m1)
  %t0 = call ptr @"??0YMD@@QEAA@AEBUSD@@@Z"(ptr %m0, ptr %m1)
  store ptr %m0, ptr %v37, align 8
  %t1 = load i32, ptr %v34, align 4
  %t2 = mul nsw i32 %t1, 100
  %t3 = load i32, ptr %v35, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t2, %t4
  %t6 = load ptr, ptr %v37, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t5, %t7
  ret i32 %t8
}

define linkonce_odr dso_local void @"??BV@@QEBA?AUW@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call ptr @"??0W@@QEAA@H@Z"(ptr %ret, i32 %t1)
  ret void
}

$"??BV@@QEBA?AUW@@XZ" = comdat any

define linkonce_odr dso_local void @"??BYMWD@@QEBA?AUSD@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  store i32 5, ptr %ret, align 4
  ret void
}

$"??BYMWD@@QEBA?AUSD@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0YMD@@QEAA@AEBUSD@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v16, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0YMD@@QEAA@AEBUSD@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0W@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v26, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v26, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0W@@QEAA@H@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

