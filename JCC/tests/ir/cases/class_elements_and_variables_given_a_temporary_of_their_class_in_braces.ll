target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??0N@@QEAA@H@Z"(ptr @"?a@K@@3UN@@B", i32 7)
  ret void
}

@"?a@K@@3UN@@B" = internal global [4 x i8] zeroinitializer, align 4

define dso_local i32 @"?run2@@YAHXZ"() {
L0:
  %t0 = call i32 @"?more@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?arrays@@YAHXZ"()
  %t1 = call i32 @"?run2@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 1000000
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define linkonce_odr dso_local ptr @"??0N@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v14, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0N@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"?more@@YAHXZ"() comdat {
L0:
  %v31 = alloca [4 x i8], align 4
  %v32 = alloca [4 x i8], align 4
  %v33 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0N@@QEAA@H@Z"(ptr %v31, i32 4)
  %t1 = call ptr @"??0N@@QEAA@H@Z"(ptr %v32, i32 5)
  %t2 = call ptr @"??0M@@QEAA@HH@Z"(ptr %v33, i32 1, i32 2)
  %t3 = load i32, ptr %v31, align 4
  %t4 = load i32, ptr %v32, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t3, %t5
  %t7 = getelementptr inbounds i8, ptr %v33, i64 4
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul nsw i32 %t8, 100
  %t10 = add nsw i32 %t6, %t9
  ret i32 %t10
}

$"?more@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?arrays@@YAHXZ"() comdat {
L0:
  %v22 = alloca [2 x [2 x [4 x i8]]], align 4
  %t0 = load atomic i32, ptr @"?$TSS0@?1??arrays@@YAHXZ@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1??arrays@@YAHXZ@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1??arrays@@YAHXZ@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v21 = getelementptr inbounds i8, ptr @"?remap@?1??arrays@@YAHXZ@4QAY01$$CBUN@@A", i64 0
  call void @llvm.memset.p0.i64(ptr align 4 %v21, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v21, i8 0, i64 8, i1 false)
  %t6 = call ptr @"??0N@@QEAA@H@Z"(ptr %v21, i32 1)
  %t7 = getelementptr inbounds i8, ptr %v21, i64 4
  %t8 = call ptr @"??0N@@QEAA@AEBU0@@Z"(ptr %t7, ptr @"?a@K@@3UN@@B")
  %t9 = getelementptr inbounds i8, ptr %v21, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t9, i8 0, i64 8, i1 false)
  %t10 = call ptr @"??0N@@QEAA@H@Z"(ptr %t9, i32 2)
  %t11 = getelementptr inbounds i8, ptr %t9, i64 4
  %t12 = call ptr @"??0N@@QEAA@H@Z"(ptr %t11, i32 3)
  call void @_Init_thread_footer(ptr @"?$TSS0@?1??arrays@@YAHXZ@4HA")
  br label %L3
L3:
  call void @llvm.memset.p0.i64(ptr align 4 %v22, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v22, i8 0, i64 8, i1 false)
  %t13 = call ptr @"??0N@@QEAA@H@Z"(ptr %v22, i32 4)
  %t14 = getelementptr inbounds i8, ptr %v22, i64 4
  %t15 = call ptr @"??0N@@QEAA@AEBU0@@Z"(ptr %t14, ptr @"?a@K@@3UN@@B")
  %t16 = getelementptr inbounds i8, ptr %v22, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t16, i8 0, i64 8, i1 false)
  %t17 = call ptr @"??0N@@QEAA@H@Z"(ptr %t16, i32 5)
  %t18 = getelementptr inbounds i8, ptr %t16, i64 4
  %t19 = call ptr @"??0N@@QEAA@H@Z"(ptr %t18, i32 6)
  %t20 = sext i32 0 to i64
  %t21 = mul i64 %t20, 8
  %t22 = getelementptr inbounds i8, ptr @"?remap@?1??arrays@@YAHXZ@4QAY01$$CBUN@@A", i64 %t21
  %t23 = sext i32 0 to i64
  %t24 = mul i64 %t23, 4
  %t25 = getelementptr inbounds i8, ptr %t22, i64 %t24
  %t26 = load i32, ptr %t25, align 4
  %t27 = sext i32 0 to i64
  %t28 = mul i64 %t27, 8
  %t29 = getelementptr inbounds i8, ptr @"?remap@?1??arrays@@YAHXZ@4QAY01$$CBUN@@A", i64 %t28
  %t30 = sext i32 1 to i64
  %t31 = mul i64 %t30, 4
  %t32 = getelementptr inbounds i8, ptr %t29, i64 %t31
  %t33 = load i32, ptr %t32, align 4
  %t34 = mul nsw i32 %t33, 10
  %t35 = add nsw i32 %t26, %t34
  %t36 = sext i32 1 to i64
  %t37 = mul i64 %t36, 8
  %t38 = getelementptr inbounds i8, ptr @"?remap@?1??arrays@@YAHXZ@4QAY01$$CBUN@@A", i64 %t37
  %t39 = sext i32 1 to i64
  %t40 = mul i64 %t39, 4
  %t41 = getelementptr inbounds i8, ptr %t38, i64 %t40
  %t42 = load i32, ptr %t41, align 4
  %t43 = mul nsw i32 %t42, 100
  %t44 = add nsw i32 %t35, %t43
  %t45 = sext i32 0 to i64
  %t46 = mul i64 %t45, 8
  %t47 = getelementptr inbounds i8, ptr %v22, i64 %t46
  %t48 = sext i32 1 to i64
  %t49 = mul i64 %t48, 4
  %t50 = getelementptr inbounds i8, ptr %t47, i64 %t49
  %t51 = load i32, ptr %t50, align 4
  %t52 = mul nsw i32 %t51, 1000
  %t53 = add nsw i32 %t44, %t52
  %t54 = sext i32 1 to i64
  %t55 = mul i64 %t54, 8
  %t56 = getelementptr inbounds i8, ptr %v22, i64 %t55
  %t57 = sext i32 0 to i64
  %t58 = mul i64 %t57, 4
  %t59 = getelementptr inbounds i8, ptr %t56, i64 %t58
  %t60 = load i32, ptr %t59, align 4
  %t61 = mul nsw i32 %t60, 10000
  %t62 = add nsw i32 %t53, %t61
  ret i32 %t62
}

$"?arrays@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0M@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca i32, align 4
  %v28 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v27, align 4
  store i32 %a1, ptr %v28, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v27, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load i32, ptr %v28, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0M@@QEAA@HH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0N@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v16, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0N@@QEAA@AEBU0@@Z" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

$"?remap@?1??arrays@@YAHXZ@4QAY01$$CBUN@@A" = comdat any

@"?remap@?1??arrays@@YAHXZ@4QAY01$$CBUN@@A" = linkonce_odr dso_local global [16 x i8] zeroinitializer, comdat, align 16

$"?$TSS0@?1??arrays@@YAHXZ@4HA" = comdat any

@"?$TSS0@?1??arrays@@YAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

