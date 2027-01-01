target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?asked@@YAHXZ"() {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 8
  %t2 = zext i1 true to i32
  %t3 = mul nsw i32 %t2, 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 true to i32
  %t6 = mul nsw i32 %t5, 2
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 false to i32
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

define internal void @"lambda.0"(ptr %closure, i1 zeroext %a0) {
L0:
  %v85 = alloca ptr, align 8
  %v87 = alloca i8, align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v85, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v87, align 1
  %t1 = load ptr, ptr %v85, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 2
  %t4 = load i8, ptr %v87, align 1
  %t5 = trunc i8 %t4 to i1
  %t6 = zext i1 %t5 to i32
  %t7 = add nsw i32 %t3, %t6
  %t8 = load ptr, ptr %v85, align 8
  store i32 %t7, ptr %t8, align 4
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v85 = alloca i32, align 4
  %v86 = alloca [8 x i8], align 8
  store i32 0, ptr %v85, align 4
  store ptr %v85, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v86, ptr align 8 %m0, i64 8, i1 false)
  call void @"lambda.0"(ptr %v86, i1 zeroext false)
  call void @"lambda.0"(ptr %v86, i1 zeroext true)
  call void @"lambda.0"(ptr %v86, i1 zeroext true)
  call void @"lambda.0"(ptr %v86, i1 zeroext true)
  call void @"lambda.0"(ptr %v86, i1 zeroext true)
  call void @"lambda.0"(ptr %v86, i1 zeroext false)
  call void @"lambda.0"(ptr %v86, i1 zeroext true)
  call void @"lambda.0"(ptr %v86, i1 zeroext false)
  call void @"lambda.0"(ptr %v86, i1 zeroext true)
  call void @"lambda.0"(ptr %v86, i1 zeroext true)
  call void @"lambda.0"(ptr %v86, i1 zeroext false)
  call void @"lambda.0"(ptr %v86, i1 zeroext false)
  call void @"lambda.0"(ptr %v86, i1 zeroext true)
  call void @"lambda.0"(ptr %v86, i1 zeroext false)
  %t0 = load i32, ptr %v85, align 4
  %t1 = mul nsw i32 %t0, 16
  %t2 = call i32 @"?asked@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

