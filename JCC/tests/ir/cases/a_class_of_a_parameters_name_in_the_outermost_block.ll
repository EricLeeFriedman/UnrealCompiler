target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?of_struct@@YAHH@Z"(i32 %a0) {
L0:
  %v11 = alloca i32, align 4
  %v16 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v11, align 4
  %t0 = load i32, ptr %v11, align 4
  store i32 %t0, ptr %v16, align 4
  %t1 = load i32, ptr %v11, align 4
  %t2 = load i32, ptr %v16, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?of_enum@@YAHH@Z"(i32 %a0) {
L0:
  %v17 = alloca i32, align 4
  store i32 %a0, ptr %v17, align 4
  %t0 = load i32, ptr %v17, align 4
  %t1 = add nsw i32 %t0, 5
  store i32 %t1, ptr %v17, align 4
  %t2 = load i32, ptr %v17, align 4
  ret i32 %t2
}

define dso_local i32 @"?inner@@YAHH@Z"(i32 %a0) {
L0:
  %v21 = alloca i32, align 4
  store i32 %a0, ptr %v21, align 4
  %t0 = load i32, ptr %v21, align 4
  %t1 = icmp ne i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = trunc i64 9 to i32
  ret i32 %t2
L2:
  %t3 = load i32, ptr %v21, align 4
  ret i32 %t3
}

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v36 = alloca i32, align 4
  %v40 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v36, align 4
  %t0 = load i32, ptr %v36, align 4
  store i32 %t0, ptr %v40, align 4
  %t1 = load i32, ptr %v36, align 4
  %t2 = load i32, ptr %v40, align 4
  %t3 = mul nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v35 = alloca [1 x i8], align 1
  %t0 = call i32 @"?of_struct@@YAHH@Z"(i32 4)
  %t1 = icmp ne i32 %t0, 8
  br i1 %t1, label %L1, label %L2
L1:
  ret i32 1
L2:
  %t2 = call i32 @"?of_enum@@YAHH@Z"(i32 2)
  %t3 = icmp ne i32 %t2, 7
  br i1 %t3, label %L3, label %L4
L3:
  ret i32 2
L4:
  %t4 = call i32 @"?inner@@YAHH@Z"(i32 1)
  %t5 = icmp ne i32 %t4, 9
  br i1 %t5, label %L5, label %L6
L5:
  ret i32 3
L6:
  %t6 = call i32 @"?f@S@@QEAAHH@Z"(ptr %m0, i32 6)
  %t7 = icmp ne i32 %t6, 12
  br i1 %t7, label %L7, label %L8
L7:
  ret i32 4
L8:
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v35, ptr align 1 %m1, i64 1, i1 false)
  %t8 = call i32 @"lambda.0"(ptr %v35, i32 3)
  %t9 = icmp eq i32 %t8, 9
  br i1 %t9, label %L9, label %L10
L9:
  br label %L11
L10:
  br label %L11
L11:
  %t10 = phi i32 [ 0, %L9 ], [ 5, %L10 ]
  ret i32 %t10
}

define linkonce_odr dso_local i32 @"?f@S@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca i32, align 4
  %v33 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v28, align 4
  %t0 = load i32, ptr %v28, align 4
  store i32 %t0, ptr %v33, align 4
  %t1 = load i32, ptr %v33, align 4
  %t2 = load i32, ptr %v28, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"?f@S@@QEAAHH@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

