target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?kind_of@@YAHAEAU?$Box@H@@@Z"(ptr %a0) {
L0:
  %v33 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  ret i32 4
}

define dso_local i32 @"?kind_of@@YAHAEBU?$Box@H@@@Z"(ptr %a0) {
L0:
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v35, align 8
  ret i32 5
}

define dso_local i32 @"?kind_of@@YAHAECU?$Box@H@@@Z"(ptr %a0) {
L0:
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  ret i32 6
}

define dso_local i32 @"?kind_of@@YAHAEDU?$Box@H@@@Z"(ptr %a0) {
L0:
  %v39 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  ret i32 7
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v42 = alloca [4 x i8], align 4
  %v43 = alloca [4 x i8], align 4
  %v44 = alloca [4 x i8], align 4
  %v45 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v42, i8 0, i64 4, i1 false)
  store i32 1, ptr %v42, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v43, ptr align 4 %v42, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v44, ptr align 4 %v42, i64 4, i1 false)
  %t0 = mul nsw i32 1, 100000
  %t1 = mul nsw i32 2, 10000
  %t2 = add nsw i32 %t0, %t1
  store i32 %t2, ptr %v45, align 4
  %t3 = mul nsw i32 3, 1000
  %t4 = mul nsw i32 3, 100
  %t5 = add nsw i32 %t3, %t4
  %t6 = load i32, ptr %v45, align 4
  %t7 = add nsw i32 %t6, %t5
  store i32 %t7, ptr %v45, align 4
  %t8 = load i32, ptr %v45, align 4
  %t9 = call i32 @"?kind_of@@YAHAECU?$Box@H@@@Z"(ptr %v43)
  %t10 = mul nsw i32 %t9, 10
  %t11 = add nsw i32 %t8, %t10
  %t12 = call i32 @"?kind_of@@YAHAEDU?$Box@H@@@Z"(ptr %v44)
  %t13 = add nsw i32 %t11, %t12
  ret i32 %t13
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

