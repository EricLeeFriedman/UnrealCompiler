target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"lambda.0"(ptr %closure, ptr %a0) {
L0:
  %v81 = alloca ptr, align 8
  %v83 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v81, align 8
  store ptr %a0, ptr %v83, align 8
  %t0 = load ptr, ptr %v83, align 8
  %t1 = load ptr, ptr %v81, align 8
  ret void
}

define internal void @"lambda.1"(ptr %closure, ptr %a0) {
L0:
  %v85 = alloca ptr, align 8
  store ptr %a0, ptr %v85, align 8
  %t0 = load ptr, ptr %v85, align 8
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %v81 = alloca i32, align 4
  %v82 = alloca [8 x i8], align 8
  %v84 = alloca [1 x i8], align 1
  store i32 1, ptr %v81, align 4
  store ptr %v81, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v82, ptr align 8 %m0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v84, ptr align 1 %m1, i64 1, i1 false)
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 100000
  %t2 = zext i1 false to i32
  %t3 = mul nsw i32 %t2, 1000000
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 false to i32
  %t6 = mul nsw i32 %t5, 1
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 false to i32
  %t9 = mul nsw i32 %t8, 10
  %t10 = add nsw i32 %t7, %t9
  %t11 = zext i1 false to i32
  %t12 = mul nsw i32 %t11, 100
  %t13 = add nsw i32 %t10, %t12
  %t14 = zext i1 true to i32
  %t15 = mul nsw i32 %t14, 1000
  %t16 = add nsw i32 %t13, %t15
  %t17 = zext i1 true to i32
  %t18 = mul nsw i32 %t17, 10000
  %t19 = add nsw i32 %t16, %t18
  ret i32 %t19
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

