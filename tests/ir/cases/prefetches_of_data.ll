target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v14 = alloca [4 x i32], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v14, i8 0, i64 16, i1 false)
  store i32 1, ptr %v14, align 4
  %t0 = getelementptr inbounds i8, ptr %v14, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v14, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v14, i64 12
  store i32 4, ptr %t2, align 4
  call void @"?pre@@YAXPEBX@Z"(ptr %v14)
  %t3 = sext i32 1 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %v14, i64 %t4
  call void @llvm.prefetch.p0(ptr %t5, i32 0, i32 3, i32 1)
  %t6 = sext i32 2 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %v14, i64 %t7
  call void @llvm.prefetch.p0(ptr %t8, i32 1, i32 3, i32 1)
  %t9 = sext i32 3 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %v14, i64 %t10
  call void @llvm.prefetch.p0(ptr %t11, i32 0, i32 1, i32 1)
  %t12 = sext i32 1 to i64
  %t13 = mul i64 %t12, 4
  %t14 = getelementptr inbounds i8, ptr %v14, i64 %t13
  %t15 = load i32, ptr %t14, align 4
  ret i32 %t15
}

define linkonce_odr dso_local void @"?pre@@YAXPEBX@Z"(ptr %a0) comdat {
L0:
  %v11 = alloca ptr, align 8
  store ptr %a0, ptr %v11, align 8
  %t0 = load ptr, ptr %v11, align 8
  call void @llvm.prefetch.p0(ptr %t0, i32 0, i32 3, i32 1)
  ret void
}

$"?pre@@YAXPEBX@Z" = comdat any

declare void @llvm.prefetch.p0(ptr, i32, i32, i32)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

