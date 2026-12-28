target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v22 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v22, i8 0, i64 8, i1 false)
  %t0 = trunc i32 5 to i16
  store i16 %t0, ptr %v22, align 2
  %t1 = getelementptr inbounds i8, ptr %v22, i64 4
  store i32 4, ptr %t1, align 4
  %t2 = call i32 @"?me@Rec@@QEAAHXZ"(ptr %v22)
  %t3 = load i16, ptr %v22, align 2
  %t4 = zext i16 %t3 to i32
  %t5 = add nsw i32 %t2, %t4
  %t6 = getelementptr inbounds i8, ptr %v22, i64 4
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t5, %t7
  ret i32 %t8
}

define linkonce_odr dso_local i32 @"?me@Rec@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i16, ptr %t0, align 2
  %t2 = zext i16 %t1 to i32
  ret i32 %t2
}

$"?me@Rec@@QEAAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

