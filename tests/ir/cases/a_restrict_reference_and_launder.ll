target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f1@@YAHPEAUF@@@Z"(ptr %a0) {
L0:
  %v14 = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v14, align 8
  %t0 = load ptr, ptr %v14, align 8
  store ptr %t0, ptr %v16, align 8
  %t1 = load ptr, ptr %v16, align 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define dso_local i32 @"?f2@@YAHPEAUF@@@Z"(ptr %a0) {
L0:
  %v17 = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %v17, align 8
  store ptr %t0, ptr %v19, align 8
  %t1 = load ptr, ptr %v19, align 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define dso_local i32 @"?f3@@YAHPEAUF@@@Z"(ptr %a0) {
L0:
  %v20 = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %v20, align 8
  store ptr %t0, ptr %v22, align 8
  %t1 = load ptr, ptr %v22, align 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v24 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v24, i8 0, i64 4, i1 false)
  store i32 7, ptr %v24, align 4
  %t0 = call i32 @"?f1@@YAHPEAUF@@@Z"(ptr %v24)
  %t1 = call i32 @"?f2@@YAHPEAUF@@@Z"(ptr %v24)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?f3@@YAHPEAUF@@@Z"(ptr %v24)
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

