target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"?next@@YAPEAHPEAH0@Z"(ptr %a0, ptr %a1) {
L0:
  %v11 = alloca ptr, align 8
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v11, align 8
  store ptr %a1, ptr %v12, align 8
  %t0 = load ptr, ptr %v11, align 8
  %t1 = load ptr, ptr %v12, align 8
  %t2 = icmp ne ptr %t0, %t1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %v11, align 8
  br label %L3
L2:
  br label %L3
L3:
  %t4 = phi ptr [ %t3, %L1 ], [ null, %L2 ]
  ret ptr %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v15 = alloca [4 x i32], align 4
  %v16 = alloca i32, align 4
  %v17 = alloca ptr, align 8
  %v18 = alloca i32, align 4
  %v19 = alloca ptr, align 8
  %v20 = alloca i32, align 4
  %v21 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v15, i8 0, i64 16, i1 false)
  store i32 3, ptr %v15, align 4
  %t0 = getelementptr inbounds i8, ptr %v15, i64 4
  store i32 5, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v15, i64 8
  store i32 0, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v15, i64 12
  store i32 9, ptr %t2, align 4
  store i32 0, ptr %v16, align 4
  store ptr %v15, ptr %v17, align 8
  store i32 0, ptr %v18, align 4
  br label %L1
L1:
  %t3 = load ptr, ptr %v17, align 8
  %t4 = sext i32 4 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %v15, i64 %t5
  %t7 = call ptr @"?next@@YAPEAHPEAH0@Z"(ptr %t3, ptr %t6)
  store ptr %t7, ptr %v19, align 8
  %t8 = load ptr, ptr %v19, align 8
  %t9 = icmp ne ptr %t8, null
  br i1 %t9, label %L2, label %L4
L2:
  %t10 = load ptr, ptr %v19, align 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = load i32, ptr %v18, align 4
  %t13 = add nsw i32 %t12, 1
  %t14 = mul nsw i32 %t11, %t13
  %t15 = load i32, ptr %v16, align 4
  %t16 = add nsw i32 %t15, %t14
  store i32 %t16, ptr %v16, align 4
  %t17 = load ptr, ptr %v17, align 8
  %t18 = mul i64 1, 4
  %t19 = getelementptr inbounds i8, ptr %t17, i64 %t18
  store ptr %t19, ptr %v17, align 8
  br label %L3
L3:
  %t20 = load i32, ptr %v18, align 4
  %t21 = add nsw i32 %t20, 1
  store i32 %t21, ptr %v18, align 4
  br label %L1
L4:
  store i32 0, ptr %v20, align 4
  br label %L5
L5:
  %t22 = load i32, ptr %v20, align 4
  %t23 = sub nsw i32 3, %t22
  store i32 %t23, ptr %v21, align 4
  %t24 = load i32, ptr %v21, align 4
  %t25 = icmp ne i32 %t24, 0
  br i1 %t25, label %L6, label %L8
L6:
  %t26 = load i32, ptr %v21, align 4
  %t27 = load i32, ptr %v16, align 4
  %t28 = add nsw i32 %t27, %t26
  store i32 %t28, ptr %v16, align 4
  br label %L7
L7:
  %t29 = load i32, ptr %v20, align 4
  %t30 = add nsw i32 %t29, 1
  store i32 %t30, ptr %v20, align 4
  br label %L5
L8:
  %t31 = load i32, ptr %v16, align 4
  ret i32 %t31
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

