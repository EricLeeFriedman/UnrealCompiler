target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [12 x i8], align 4
  %m1 = alloca [12 x i8], align 4
  %v17 = alloca i32, align 4
  %v18 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 12, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = call i32 @"?sum@@YAHPEBHH@Z"(ptr %m0, i32 3)
  store i32 %t2, ptr %v17, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 12, i1 false)
  store i32 4, ptr %m1, align 4
  %t3 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 5, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %m1, i64 8
  store i32 6, ptr %t4, align 4
  %t5 = sext i32 2 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %m1, i64 %t6
  %t8 = load i32, ptr %t7, align 4
  store i32 %t8, ptr %v18, align 4
  %t9 = load i32, ptr %v17, align 4
  %t10 = mul nsw i32 %t9, 10
  %t11 = load i32, ptr %v18, align 4
  %t12 = add nsw i32 %t10, %t11
  ret i32 %t12
}

define internal i32 @"?sum@@YAHPEBHH@Z"(ptr %a0, i32 %a1) {
L0:
  %v11 = alloca ptr, align 8
  %v12 = alloca i32, align 4
  %v14 = alloca i32, align 4
  %v15 = alloca i32, align 4
  store ptr %a0, ptr %v11, align 8
  store i32 %a1, ptr %v12, align 4
  store i32 0, ptr %v14, align 4
  store i32 0, ptr %v15, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v15, align 4
  %t1 = load i32, ptr %v12, align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load ptr, ptr %v11, align 8
  %t4 = load i32, ptr %v15, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %t3, i64 %t6
  %t8 = load i32, ptr %t7, align 4
  %t9 = load i32, ptr %v14, align 4
  %t10 = add nsw i32 %t9, %t8
  store i32 %t10, ptr %v14, align 4
  br label %L3
L3:
  %t11 = load i32, ptr %v15, align 4
  %t12 = add nsw i32 %t11, 1
  store i32 %t12, ptr %v15, align 4
  br label %L1
L4:
  %t13 = load i32, ptr %v14, align 4
  ret i32 %t13
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

