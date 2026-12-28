target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?twice@@YAHH@Z"(i32 %a0) {
L0:
  %v11 = alloca i32, align 4
  store i32 %a0, ptr %v11, align 4
  %t0 = load i32, ptr %v11, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v15 = alloca ptr, align 8
  %v17 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v15, align 8
  store i32 %a0, ptr %v17, align 4
  %t0 = load ptr, ptr %v15, align 8
  %t1 = load i32, ptr %v17, align 4
  %t2 = call i32 %t0(i32 %t1)
  %t3 = add nsw i32 %t2, 1
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v15 = alloca ptr, align 8
  %v16 = alloca [8 x i8], align 8
  store ptr @"?twice@@YAHH@Z", ptr %v15, align 8
  %t0 = load ptr, ptr %v15, align 8
  store ptr %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v16, ptr align 8 %m0, i64 8, i1 false)
  %t1 = call i32 @"lambda.0"(ptr %v16, i32 20)
  ret i32 %t1
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

