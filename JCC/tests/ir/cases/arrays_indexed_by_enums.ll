target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?infos@@3PAHA" = dso_local global [3 x i32] [i32 1, i32 4, i32 16], align 4

define dso_local i32 @"?by@@YAHAEBUDesc@@@Z"(ptr %a0) {
L0:
  %v26 = alloca ptr, align 8
  store ptr %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %v26, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = zext i8 %t1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr @"?infos@@3PAHA", i64 %t3
  %t5 = load i32, ptr %t4, align 4
  ret i32 %t5
}

define dso_local i32 @"?two@@YAHW4Plain@@PEBH@Z"(i32 %a0, ptr %a1) {
L0:
  %v28 = alloca i32, align 4
  %v29 = alloca ptr, align 8
  store i32 %a0, ptr %v28, align 4
  store ptr %a1, ptr %v29, align 8
  %t0 = load ptr, ptr %v29, align 8
  %t1 = load i32, ptr %v28, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  %t6 = load i32, ptr %v28, align 4
  %t7 = load ptr, ptr %v29, align 8
  %t8 = sext i32 %t6 to i64
  %t9 = mul i64 %t8, 4
  %t10 = getelementptr inbounds i8, ptr %t7, i64 %t9
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t5, %t11
  ret i32 %t12
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v32 = alloca [1 x i8], align 1
  %v33 = alloca [2 x i32], align 4
  call void @llvm.memset.p0.i64(ptr align 1 %v32, i8 0, i64 1, i1 false)
  store i8 2, ptr %v32, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v33, i8 0, i64 8, i1 false)
  store i32 30, ptr %v33, align 4
  %t0 = getelementptr inbounds i8, ptr %v33, i64 4
  store i32 500, ptr %t0, align 4
  %t1 = call i32 @"?by@@YAHAEBUDesc@@@Z"(ptr %v32)
  %t2 = call i32 @"?two@@YAHW4Plain@@PEBH@Z"(i32 1, ptr %v33)
  %t3 = add nsw i32 %t1, %t2
  %t4 = sext i32 1 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr @"?infos@@3PAHA", i64 %t5
  %t7 = load i32, ptr %t6, align 4
  %t8 = mul nsw i32 %t7, 10000
  %t9 = add nsw i32 %t3, %t8
  ret i32 %t9
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

