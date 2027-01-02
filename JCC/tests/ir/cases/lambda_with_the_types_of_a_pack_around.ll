target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$sizes@HH@@YAHHH@Z"(i32 1, i32 2)
  %t1 = call i32 @"??$sizes@D@@YAHD@Z"(i8 97)
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define internal void @"lambda.3"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v15 = alloca ptr, align 8
  %v22 = alloca i32, align 4
  %v23 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v15, align 8
  store i32 %a0, ptr %v22, align 4
  store i32 %a1, ptr %v23, align 4
  %t0 = load ptr, ptr %v15, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = trunc i64 4 to i32
  %t4 = trunc i64 4 to i32
  %t5 = add nsw i32 %t3, %t4
  %t6 = add nsw i32 %t2, %t5
  %t7 = load i32, ptr %v22, align 4
  %t8 = load i32, ptr %v23, align 4
  %t9 = add nsw i32 %t7, %t8
  %t10 = add nsw i32 %t6, %t9
  %t11 = load ptr, ptr %v15, align 8
  store i32 %t10, ptr %t11, align 4
  ret void
}

define internal void @"lambda.1"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v15 = alloca ptr, align 8
  %v22 = alloca i32, align 4
  %v23 = alloca i32, align 4
  %v18 = alloca [8 x i8], align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v15, align 8
  store i32 %a0, ptr %v22, align 4
  store i32 %a1, ptr %v23, align 4
  %t0 = load ptr, ptr %v15, align 8
  store ptr %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v18, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i32, ptr %v23, align 4
  %t2 = load i32, ptr %v22, align 4
  call void @"lambda.3"(ptr %v18, i32 %t2, i32 %t1)
  ret void
}

define internal void @"lambda.6"(ptr %closure, i32 %a0, i32 %a1, i8 %a2) {
L0:
  %v15 = alloca ptr, align 8
  %v22 = alloca i32, align 4
  %v23 = alloca i32, align 4
  %v24 = alloca i8, align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v15, align 8
  store i32 %a0, ptr %v22, align 4
  store i32 %a1, ptr %v23, align 4
  store i8 %a2, ptr %v24, align 1
  %t0 = load ptr, ptr %v15, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = trunc i64 4 to i32
  %t4 = trunc i64 4 to i32
  %t5 = trunc i64 1 to i32
  %t6 = add nsw i32 %t4, %t5
  %t7 = add nsw i32 %t3, %t6
  %t8 = add nsw i32 %t2, %t7
  %t9 = load i32, ptr %v22, align 4
  %t10 = load i32, ptr %v23, align 4
  %t11 = load i8, ptr %v24, align 1
  %t12 = sext i8 %t11 to i32
  %t13 = add nsw i32 %t10, %t12
  %t14 = add nsw i32 %t9, %t13
  %t15 = add nsw i32 %t8, %t14
  %t16 = load ptr, ptr %v15, align 8
  store i32 %t15, ptr %t16, align 4
  ret void
}

define internal void @"lambda.4"(ptr %closure, i32 %a0, i32 %a1, i8 %a2) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v15 = alloca ptr, align 8
  %v22 = alloca i32, align 4
  %v23 = alloca i32, align 4
  %v24 = alloca i8, align 1
  %v18 = alloca [8 x i8], align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v15, align 8
  store i32 %a0, ptr %v22, align 4
  store i32 %a1, ptr %v23, align 4
  store i8 %a2, ptr %v24, align 1
  %t0 = load ptr, ptr %v15, align 8
  store ptr %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v18, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i8, ptr %v24, align 1
  %t2 = load i32, ptr %v23, align 4
  %t3 = load i32, ptr %v22, align 4
  call void @"lambda.6"(ptr %v18, i32 %t3, i32 %t2, i8 %t1)
  ret void
}

define linkonce_odr dso_local i32 @"??$sizes@HH@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v22 = alloca i32, align 4
  %v23 = alloca i32, align 4
  %v15 = alloca i32, align 4
  %v16 = alloca [8 x i8], align 8
  store i32 %a0, ptr %v22, align 4
  store i32 %a1, ptr %v23, align 4
  store i32 0, ptr %v15, align 4
  store ptr %v15, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v16, ptr align 8 %m0, i64 8, i1 false)
  %t0 = load i32, ptr %v23, align 4
  %t1 = load i32, ptr %v22, align 4
  call void @"lambda.1"(ptr %v16, i32 %t1, i32 %t0)
  %t2 = load i32, ptr %v23, align 4
  %t3 = load i32, ptr %v22, align 4
  call void @"lambda.4"(ptr %v16, i32 %t3, i32 %t2, i8 99)
  %t4 = load i32, ptr %v15, align 4
  ret i32 %t4
}

$"??$sizes@HH@@YAHHH@Z" = comdat any

define internal void @"lambda.10"(ptr %closure, i8 %a0) {
L0:
  %v15 = alloca ptr, align 8
  %v22 = alloca i8, align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v15, align 8
  store i8 %a0, ptr %v22, align 1
  %t0 = load ptr, ptr %v15, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = trunc i64 1 to i32
  %t4 = add nsw i32 %t2, %t3
  %t5 = load i8, ptr %v22, align 1
  %t6 = sext i8 %t5 to i32
  %t7 = add nsw i32 %t4, %t6
  %t8 = load ptr, ptr %v15, align 8
  store i32 %t7, ptr %t8, align 4
  ret void
}

define internal void @"lambda.8"(ptr %closure, i8 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v15 = alloca ptr, align 8
  %v22 = alloca i8, align 1
  %v18 = alloca [8 x i8], align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v15, align 8
  store i8 %a0, ptr %v22, align 1
  %t0 = load ptr, ptr %v15, align 8
  store ptr %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v18, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i8, ptr %v22, align 1
  call void @"lambda.10"(ptr %v18, i8 %t1)
  ret void
}

define internal void @"lambda.13"(ptr %closure, i8 %a0, i8 %a1) {
L0:
  %v15 = alloca ptr, align 8
  %v22 = alloca i8, align 1
  %v23 = alloca i8, align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v15, align 8
  store i8 %a0, ptr %v22, align 1
  store i8 %a1, ptr %v23, align 1
  %t0 = load ptr, ptr %v15, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = trunc i64 1 to i32
  %t4 = trunc i64 1 to i32
  %t5 = add nsw i32 %t3, %t4
  %t6 = add nsw i32 %t2, %t5
  %t7 = load i8, ptr %v22, align 1
  %t8 = sext i8 %t7 to i32
  %t9 = load i8, ptr %v23, align 1
  %t10 = sext i8 %t9 to i32
  %t11 = add nsw i32 %t8, %t10
  %t12 = add nsw i32 %t6, %t11
  %t13 = load ptr, ptr %v15, align 8
  store i32 %t12, ptr %t13, align 4
  ret void
}

define internal void @"lambda.11"(ptr %closure, i8 %a0, i8 %a1) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v15 = alloca ptr, align 8
  %v22 = alloca i8, align 1
  %v23 = alloca i8, align 1
  %v18 = alloca [8 x i8], align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v15, align 8
  store i8 %a0, ptr %v22, align 1
  store i8 %a1, ptr %v23, align 1
  %t0 = load ptr, ptr %v15, align 8
  store ptr %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v18, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load i8, ptr %v23, align 1
  %t2 = load i8, ptr %v22, align 1
  call void @"lambda.13"(ptr %v18, i8 %t2, i8 %t1)
  ret void
}

define linkonce_odr dso_local i32 @"??$sizes@D@@YAHD@Z"(i8 %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v22 = alloca i8, align 1
  %v15 = alloca i32, align 4
  %v16 = alloca [8 x i8], align 8
  store i8 %a0, ptr %v22, align 1
  store i32 0, ptr %v15, align 4
  store ptr %v15, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v16, ptr align 8 %m0, i64 8, i1 false)
  %t0 = load i8, ptr %v22, align 1
  call void @"lambda.8"(ptr %v16, i8 %t0)
  %t1 = load i8, ptr %v22, align 1
  call void @"lambda.11"(ptr %v16, i8 %t1, i8 99)
  %t2 = load i32, ptr %v15, align 4
  ret i32 %t2
}

$"??$sizes@D@@YAHD@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

