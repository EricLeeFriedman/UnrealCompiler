target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v21 = alloca [1 x i8], align 1
  %v22 = alloca i32, align 4
  %v23 = alloca [4 x i8], align 4
  %t0 = call i32 @"??BM@@QEAAIXZ"(ptr %v21)
  store i32 %t0, ptr %v22, align 4
  call void @"??BM@@QEBA?AUP@N@@XZ"(ptr %v21, ptr sret([4 x i8]) align 4 %v23)
  %t1 = load i32, ptr %v22, align 4
  %t2 = load i32, ptr %v23, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define linkonce_odr dso_local i32 @"??BM@@QEAAIXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 7
}

$"??BM@@QEAAIXZ" = comdat any

define linkonce_odr dso_local void @"??BM@@QEBA?AUP@N@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  store i32 5, ptr %ret, align 4
  ret void
}

$"??BM@@QEBA?AUP@N@@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

