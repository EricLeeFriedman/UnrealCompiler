target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 4 @"?Invalid@@3UDesc@@A", i8 0, i64 4, i1 false)
  store i32 4294967295, ptr @"?Invalid@@3UDesc@@A", align 4
  ret void
}

@"?Invalid@@3UDesc@@A" = internal global [4 x i8] zeroinitializer, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v21 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v21, i8 0, i64 4, i1 false)
  store i32 74565, ptr %v21, align 4
  %t0 = load i32, ptr @"?Invalid@@3UDesc@@A", align 4
  %t1 = lshr i32 %t0, 28
  %t2 = load i16, ptr %v21, align 1
  %t3 = zext i16 %t2 to i32
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

