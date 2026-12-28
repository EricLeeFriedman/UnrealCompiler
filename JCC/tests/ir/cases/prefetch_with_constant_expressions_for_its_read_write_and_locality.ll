target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?data@@3PAHA" = dso_local global [4 x i32] zeroinitializer, align 16

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v13 = alloca ptr, align 8
  store ptr @"?data@@3PAHA", ptr %v13, align 8
  %t0 = load ptr, ptr %v13, align 8
  call void @llvm.prefetch.p0(ptr %t0, i32 0, i32 0, i32 1)
  %t1 = load ptr, ptr %v13, align 8
  call void @llvm.prefetch.p0(ptr %t1, i32 1, i32 3, i32 1)
  %t2 = load ptr, ptr %v13, align 8
  call void @llvm.prefetch.p0(ptr %t2, i32 0, i32 3, i32 1)
  %t3 = load ptr, ptr %v13, align 8
  call void @llvm.prefetch.p0(ptr %t3, i32 1, i32 3, i32 1)
  ret i32 0
}

declare void @llvm.prefetch.p0(ptr, i32, i32, i32)

