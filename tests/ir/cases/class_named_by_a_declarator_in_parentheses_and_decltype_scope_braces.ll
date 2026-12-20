target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?h@@3UHolder@@A" = dso_local global [1 x i8] zeroinitializer, align 1

define dso_local i32 @"?bar@@YA?AUfoo@@H@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v17 = alloca i32, align 4
  %v19 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v17, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v19, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v17, align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr %v19, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v19, i64 4, i1 false)
  %t2 = load i32, ptr %m0, align 4
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v28 = alloca [4 x i8], align 4
  %v29 = alloca [8 x i8], align 4
  %t0 = call i32 @"?bar@@YA?AUfoo@@H@Z"(i32 41)
  store i32 %t0, ptr %v28, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v29, i8 0, i64 8, i1 false)
  %t1 = load i32, ptr %v28, align 4
  store i32 %t1, ptr %v29, align 4
  %t2 = getelementptr inbounds i8, ptr %v29, i64 4
  store i32 5, ptr %t2, align 4
  %t3 = load i32, ptr %v29, align 4
  %t4 = getelementptr inbounds i8, ptr %v29, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

