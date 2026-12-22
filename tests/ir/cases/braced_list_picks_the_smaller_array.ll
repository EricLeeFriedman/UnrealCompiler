target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?pick@@YAHAEAY01$$CBH@Z"(ptr %a0) {
L0:
  %v11 = alloca ptr, align 8
  store ptr %a0, ptr %v11, align 8
  ret i32 1
}

define dso_local i32 @"?pick@@YAHAEAY02$$CBH@Z"(ptr %a0) {
L0:
  %v13 = alloca ptr, align 8
  store ptr %a0, ptr %v13, align 8
  ret i32 2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [12 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  %t0 = call i32 @"?pick@@YAHAEAY01$$CBH@Z"(ptr %m0)
  %t1 = mul nsw i32 %t0, 1000
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  store i32 1, ptr %m1, align 4
  %t2 = call i32 @"?pick@@YAHAEAY01$$CBH@Z"(ptr %m1)
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 8, i1 false)
  store i32 1, ptr %m2, align 4
  %t5 = getelementptr inbounds i8, ptr %m2, i64 4
  store i32 2, ptr %t5, align 4
  %t6 = call i32 @"?pick@@YAHAEAY01$$CBH@Z"(ptr %m2)
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t4, %t7
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 12, i1 false)
  store i32 1, ptr %m3, align 4
  %t9 = getelementptr inbounds i8, ptr %m3, i64 4
  store i32 2, ptr %t9, align 4
  %t10 = getelementptr inbounds i8, ptr %m3, i64 8
  store i32 3, ptr %t10, align 4
  %t11 = call i32 @"?pick@@YAHAEAY02$$CBH@Z"(ptr %m3)
  %t12 = add nsw i32 %t8, %t11
  ret i32 %t12
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

