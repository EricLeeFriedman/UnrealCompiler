target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?pinned_object@@3UPinned@@B" = internal constant [1 x i8] c"\00", align 1

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call zeroext i1 @"?callable_on_const@@YA_NXZ"()
  %t1 = zext i1 %t0 to i32
  %t2 = mul nsw i32 %t1, 1
  %t3 = call zeroext i1 @"?callable_moved_const@@YA_NXZ"()
  %t4 = zext i1 %t3 to i32
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t2, %t5
  %t7 = add nsw i32 %t6, 6
  ret i32 %t7
}

define linkonce_odr dso_local zeroext i1 @"?callable_on_const@@YA_NXZ"() comdat {
L0:
  %v82 = alloca [2 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 1 %v82, i8 0, i64 2, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v82, i64 1
  ret i1 true
}

$"?callable_on_const@@YA_NXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?callable_moved_const@@YA_NXZ"() comdat {
L0:
  %v80 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 1 %v80, i8 0, i64 1, i1 false)
  ret i1 true
}

$"?callable_moved_const@@YA_NXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

