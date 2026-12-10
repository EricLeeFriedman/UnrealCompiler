target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v58 = alloca [24 x i8], align 4
  %v59 = alloca [4 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v58, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v58, i8 0, i64 24, i1 false)
  %t0 = sext i32 5 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr %v58, i64 %t1
  store i32 7, ptr %t2, align 4
  call void @llvm.memset.p0.i64(ptr align 1 %v59, i8 0, i64 4, i1 false)
  %t3 = call i32 @"?last@?$Plain@UVec@@@@QEBAHXZ"(ptr %v58)
  %t4 = trunc i64 24 to i32
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t3, %t5
  %t7 = mul nsw i32 3, 1000
  %t8 = add nsw i32 %t6, %t7
  %t9 = mul nsw i32 4, 10000
  %t10 = add nsw i32 %t8, %t9
  %t11 = trunc i64 4 to i32
  %t12 = mul nsw i32 %t11, 100000
  %t13 = add nsw i32 %t10, %t12
  ret i32 %t13
}

define linkonce_odr dso_local i32 @"?last@?$Plain@UVec@@@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = sub nsw i32 6, 1
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  ret i32 %t5
}

$"?last@?$Plain@UVec@@@@QEBAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

