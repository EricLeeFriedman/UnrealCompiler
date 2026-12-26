target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f@H@@YAHH@Z"(i32 1)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"??$f@D@@YAHD@Z"(i8 97)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %v17 = alloca i32, align 4
  store i32 %a0, ptr %v17, align 4
  %t0 = load i32, ptr %v17, align 4
  %t1 = trunc i64 4 to i32
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define internal i32 @"lambda.3"(ptr %closure, ptr %a0) {
L0:
  %v20 = alloca ptr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %v20, align 8
  %t1 = icmp eq ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ 3, %L1 ], [ 4, %L2 ]
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"??$f@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v12 = alloca i32, align 4
  %v15 = alloca [1 x i8], align 1
  %v18 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v12, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v15, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v18, ptr align 1 %m1, i64 1, i1 false)
  %t0 = call i32 @"lambda.2"(ptr %v15, i32 0)
  %t1 = mul nsw i32 %t0, 100
  %t2 = load i32, ptr %v12, align 4
  %t3 = call i32 @"lambda.2"(ptr %v15, i32 %t2)
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"lambda.3"(ptr %v18, ptr null)
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

$"??$f@H@@YAHH@Z" = comdat any

define internal i32 @"lambda.6"(ptr %closure, i8 %a0) {
L0:
  %v17 = alloca i8, align 1
  store i8 %a0, ptr %v17, align 1
  %t0 = load i8, ptr %v17, align 1
  %t1 = sext i8 %t0 to i32
  %t2 = trunc i64 1 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"lambda.7"(ptr %closure, ptr %a0) {
L0:
  %v20 = alloca ptr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %v20, align 8
  %t1 = icmp eq ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ 3, %L1 ], [ 4, %L2 ]
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"??$f@D@@YAHD@Z"(i8 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v12 = alloca i8, align 1
  %v15 = alloca [1 x i8], align 1
  %v18 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v12, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v15, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v18, ptr align 1 %m1, i64 1, i1 false)
  %t0 = call i32 @"lambda.6"(ptr %v15, i8 0)
  %t1 = mul nsw i32 %t0, 100
  %t2 = load i8, ptr %v12, align 1
  %t3 = call i32 @"lambda.6"(ptr %v15, i8 %t2)
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"lambda.7"(ptr %v18, ptr null)
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

$"??$f@D@@YAHD@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

