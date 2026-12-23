target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?u1@@3W4<unnamed-type-u1>@?A0x74C3D617@@A" = internal global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v19 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v19, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr @"?u1@@3W4<unnamed-type-u1>@?A0x74C3D617@@A", align 4
  %t1 = load i32, ptr %v19, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

