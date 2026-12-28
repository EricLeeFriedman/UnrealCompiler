target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?x0@@YA?AUA@@PEAU1@@Z"(ptr sret([3 x i8]) align 1 %ret, ptr %a0) {
L0:
  %v52 = alloca ptr, align 8
  store ptr %a0, ptr %v52, align 8
  %t0 = load ptr, ptr %v52, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 %t0, i64 3, i1 false)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = sext i32 10 to i64
  %t1 = mul i64 %t0, 3
  %t2 = add i64 3, %t1
  %t3 = sext i32 100 to i64
  %t4 = mul i64 %t3, 3
  %t5 = add i64 %t2, %t4
  %t6 = trunc i64 %t5 to i32
  ret i32 %t6
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

