target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v25 = alloca [12 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v25, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v25, i8 0, i64 4, i1 false)
  store i32 1, ptr %v25, align 4
  %t0 = getelementptr inbounds i8, ptr %v25, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 4, i1 false)
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v25, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 4, i1 false)
  store i32 3, ptr %t1, align 4
  %t2 = call i32 @"?run@B@@QEAAHXZ"(ptr %v25)
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"?run@B@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"?Get@<unnamed-type-Setup>@B@@QEBAHH@Z"(ptr %t0, i32 3)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = call i32 @"?Twice@<unnamed-type-A>@B@@QEBAHXZ"(ptr %t3)
  %t5 = add nsw i32 %t1, %t4
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 8
  %t8 = call i32 @"?Twice@<unnamed-type-A>@B@@QEBAHXZ"(ptr %t7)
  %t9 = add nsw i32 %t5, %t8
  ret i32 %t9
}

$"?run@B@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?Get@<unnamed-type-Setup>@B@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  %t0 = load i32, ptr %v15, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = sub nsw i32 %t0, %t2
  ret i32 %t3
}

$"?Get@<unnamed-type-Setup>@B@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?Twice@<unnamed-type-A>@B@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

$"?Twice@<unnamed-type-A>@B@@QEBAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

