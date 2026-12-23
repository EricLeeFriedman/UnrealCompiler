target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = call i32 @"?digits@@YAHH@Z"(i32 2)
  store i32 %t0, ptr @"?known@@3HB", align 4
  ret void
}

@"?known@@3HB" = internal global [4 x i8] zeroinitializer, align 4

@"?seed@@3HA" = dso_local global i32 3, align 4

define internal void @"global.init.1"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 4 @"?made@@3PAHA", i8 0, i64 8, i1 false)
  %t0 = load i32, ptr @"?seed@@3HA", align 4
  store i32 %t0, ptr @"?made@@3PAHA", align 4
  %t1 = getelementptr inbounds i8, ptr @"?made@@3PAHA", i64 4
  store i32 7, ptr %t1, align 4
  ret void
}

@"?made@@3PAHA" = dso_local global [8 x i8] zeroinitializer, align 4

define internal void @"global.init.2"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 4 @"?sized@@3PAHA", i8 0, i64 12, i1 false)
  %t0 = load i32, ptr @"?seed@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?sized@@3PAHA", align 4
  ret void
}

@"?sized@@3PAHA" = dso_local global [12 x i8] zeroinitializer, align 4

define internal void @"global.init.3"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 4 @"?from_call@@3PAHA", i8 0, i64 8, i1 false)
  %t0 = call i32 @"?digits@@YAHH@Z"(i32 1)
  store i32 %t0, ptr @"?from_call@@3PAHA", align 4
  %t1 = getelementptr inbounds i8, ptr @"?from_call@@3PAHA", i64 4
  store i32 5, ptr %t1, align 4
  ret void
}

@"?from_call@@3PAHA" = dso_local global [8 x i8] zeroinitializer, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?digits@@YAHH@Z"(i32 2)
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr @"?made@@3PAHA", i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t0, %t5
  %t7 = sext i32 1 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr @"?made@@3PAHA", i64 %t8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t6, %t10
  %t12 = trunc i64 8 to i32
  %t13 = mul nsw i32 %t12, 100
  %t14 = add nsw i32 %t11, %t13
  %t15 = sext i32 0 to i64
  %t16 = mul i64 %t15, 4
  %t17 = getelementptr inbounds i8, ptr @"?sized@@3PAHA", i64 %t16
  %t18 = load i32, ptr %t17, align 4
  %t19 = add nsw i32 %t14, %t18
  %t20 = sext i32 2 to i64
  %t21 = mul i64 %t20, 4
  %t22 = getelementptr inbounds i8, ptr @"?sized@@3PAHA", i64 %t21
  %t23 = load i32, ptr %t22, align 4
  %t24 = add nsw i32 %t19, %t23
  %t25 = sext i32 0 to i64
  %t26 = mul i64 %t25, 4
  %t27 = getelementptr inbounds i8, ptr @"?from_call@@3PAHA", i64 %t26
  %t28 = load i32, ptr %t27, align 4
  %t29 = add nsw i32 %t24, %t28
  %t30 = sext i32 1 to i64
  %t31 = mul i64 %t30, 4
  %t32 = getelementptr inbounds i8, ptr @"?from_call@@3PAHA", i64 %t31
  %t33 = load i32, ptr %t32, align 4
  %t34 = add nsw i32 %t29, %t33
  ret i32 %t34
}

define linkonce_odr dso_local i32 @"?digits@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v11 = alloca i32, align 4
  %v13 = alloca [4 x i32], align 4
  %v14 = alloca i32, align 4
  %v15 = alloca i32, align 4
  store i32 %a0, ptr %v11, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v13, i8 0, i64 16, i1 false)
  %t0 = load i32, ptr %v11, align 4
  store i32 %t0, ptr %v13, align 4
  %t1 = getelementptr inbounds i8, ptr %v13, i64 4
  %t2 = load i32, ptr %v11, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %t1, align 4
  store i32 0, ptr %v14, align 4
  store ptr %v13, ptr %m0, align 8
  %t4 = getelementptr inbounds i8, ptr %v13, i64 16
  store ptr %t4, ptr %m1, align 8
  br label %L1
L1:
  %t5 = load ptr, ptr %m0, align 8
  %t6 = load ptr, ptr %m1, align 8
  %t7 = icmp ne ptr %t5, %t6
  br i1 %t7, label %L2, label %L4
L2:
  %t8 = load ptr, ptr %m0, align 8
  %t9 = load i32, ptr %t8, align 4
  store i32 %t9, ptr %v15, align 4
  %t10 = load i32, ptr %v14, align 4
  %t11 = mul nsw i32 %t10, 10
  %t12 = load i32, ptr %v15, align 4
  %t13 = add nsw i32 %t11, %t12
  store i32 %t13, ptr %v14, align 4
  br label %L3
L3:
  %t14 = load ptr, ptr %m0, align 8
  %t15 = getelementptr inbounds i8, ptr %t14, i64 4
  store ptr %t15, ptr %m0, align 8
  br label %L1
L4:
  %t16 = load i32, ptr %v14, align 4
  ret i32 %t16
}

$"?digits@@YAHH@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  call void @"global.init.2"()
  call void @"global.init.3"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

