target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?twice@@YAHH@Z"(i32 %a0) {
L0:
  %v49 = alloca i32, align 4
  store i32 %a0, ptr %v49, align 4
  %t0 = load i32, ptr %v49, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v53 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v53, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v53, i8 0, i64 16, i1 false)
  store ptr @"?twice@@YAHH@Z", ptr %v53, align 8
  %t0 = getelementptr inbounds i8, ptr %v53, i64 8
  store i32 5, ptr %t0, align 4
  %t1 = load ptr, ptr %v53, align 8
  %t2 = call i32 %t1(i32 20)
  %t3 = getelementptr inbounds i8, ptr %v53, i64 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  %t6 = trunc i64 16 to i32
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

