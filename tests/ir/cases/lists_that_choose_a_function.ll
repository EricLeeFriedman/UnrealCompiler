target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v129 = alloca ptr, align 8
  %v130 = alloca ptr, align 8
  %v132 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v129, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v130, align 8
  store i32 %a0, ptr %v132, align 4
  %t0 = load i32, ptr %v132, align 4
  %t1 = load ptr, ptr %v130, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = shl i32 %t0, %t2
  %t4 = load ptr, ptr %v129, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, %t3
  store i32 %t6, ptr %t4, align 4
  %t7 = load ptr, ptr %v130, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t8, 2
  store i32 %t9, ptr %t7, align 4
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %v126 = alloca i32, align 4
  %v127 = alloca i32, align 4
  %v128 = alloca ptr, align 8
  %v129 = alloca i32, align 4
  %v130 = alloca i32, align 4
  %v131 = alloca [16 x i8], align 8
  store i32 1, ptr %v126, align 4
  store i32 1, ptr %v127, align 4
  store ptr %v126, ptr %v128, align 8
  store i32 0, ptr %v129, align 4
  store i32 0, ptr %v130, align 4
  store ptr %v129, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v130, ptr %t0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v131, ptr align 8 %m0, i64 16, i1 false)
  %t1 = trunc i64 1 to i32
  call void @"lambda.0"(ptr %v131, i32 %t1)
  %t2 = trunc i64 1 to i32
  call void @"lambda.0"(ptr %v131, i32 %t2)
  %t3 = trunc i64 1 to i32
  call void @"lambda.0"(ptr %v131, i32 %t3)
  %t4 = trunc i64 2 to i32
  call void @"lambda.0"(ptr %v131, i32 %t4)
  %t5 = trunc i64 2 to i32
  call void @"lambda.0"(ptr %v131, i32 %t5)
  %t6 = trunc i64 2 to i32
  call void @"lambda.0"(ptr %v131, i32 %t6)
  %t7 = trunc i64 2 to i32
  call void @"lambda.0"(ptr %v131, i32 %t7)
  %t8 = trunc i64 1 to i32
  call void @"lambda.0"(ptr %v131, i32 %t8)
  %t9 = trunc i64 2 to i32
  call void @"lambda.0"(ptr %v131, i32 %t9)
  %t10 = trunc i64 1 to i32
  call void @"lambda.0"(ptr %v131, i32 %t10)
  %t11 = trunc i64 1 to i32
  call void @"lambda.0"(ptr %v131, i32 %t11)
  %t12 = trunc i64 1 to i32
  call void @"lambda.0"(ptr %v131, i32 %t12)
  %t13 = trunc i64 1 to i32
  call void @"lambda.0"(ptr %v131, i32 %t13)
  %t14 = zext i1 false to i32
  %t15 = shl i32 %t14, 26
  %t16 = zext i1 false to i32
  %t17 = shl i32 %t16, 27
  %t18 = or i32 %t15, %t17
  %t19 = load i32, ptr %v129, align 4
  %t20 = xor i32 %t19, %t18
  store i32 %t20, ptr %v129, align 4
  %t21 = zext i1 false to i32
  %t22 = shl i32 %t21, 28
  %t23 = zext i1 true to i32
  %t24 = shl i32 %t23, 29
  %t25 = or i32 %t22, %t24
  %t26 = load i32, ptr %v129, align 4
  %t27 = xor i32 %t26, %t25
  store i32 %t27, ptr %v129, align 4
  %t28 = load i32, ptr %v129, align 4
  ret i32 %t28
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

