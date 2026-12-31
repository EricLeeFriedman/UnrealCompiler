target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?tb@@3PAHA" = dso_local global [4 x i32] [i32 1, i32 2, i32 3, i32 4], align 16

@"?pa@@3PAPEAHA" = dso_local global <{ ptr, ptr }> <{ ptr @"?tb@@3PAHA", ptr getelementptr (i8, ptr @"?tb@@3PAHA", i64 4) }>, align 16

@"?sa@@3PAUS@@A" = dso_local global [8 x i8] c"\05\00\00\00\06\00\00\00", align 4

@"?rka@@3AEAY03$$CBHEA" = dso_local constant ptr @"?tb@@3PAHA", align 8

@"?rkp@@3AEAY01QEBHEA" = dso_local constant ptr @"?pa@@3PAPEAHA", align 8

@"?rks@@3AEAY01$$CBUS@@EA" = dso_local constant ptr @"?sa@@3PAUS@@A", align 8

@"?rcv@@3AEAY03$$CDHEA" = dso_local constant ptr @"?tb@@3PAHA", align 8

define internal void @"global.init.0"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?h@@3UH@@A", i8 0, i64 16, i1 false)
  store ptr @"?tb@@3PAHA", ptr @"?h@@3UH@@A", align 8
  %t0 = getelementptr inbounds i8, ptr @"?h@@3UH@@A", i64 8
  store ptr @"?sa@@3PAUS@@A", ptr %t0, align 8
  ret void
}

@"?h@@3UH@@A" = dso_local global [16 x i8] zeroinitializer, align 8

define dso_local i32 @"?f@@YAHAEAY03$$CBH@Z"(ptr %a0) {
L0:
  %v26 = alloca ptr, align 8
  store ptr %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %v26, align 8
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

define dso_local i32 @"?g@@YAHAEAY01QEBH@Z"(ptr %a0) {
L0:
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %v28, align 8
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load ptr, ptr %t3, align 8
  %t5 = load i32, ptr %t4, align 4
  ret i32 %t5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v31 = alloca ptr, align 8
  store ptr @"?tb@@3PAHA", ptr %v31, align 8
  %t0 = load atomic i32, ptr @"static.32.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.32.0.guard")
  %t4 = load atomic i32, ptr @"static.32.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v32 = getelementptr inbounds i8, ptr @"static.32.0", i64 0
  store ptr @"?tb@@3PAHA", ptr %v32, align 8
  call void @_Init_thread_footer(ptr @"static.32.0.guard")
  br label %L3
L3:
  %t6 = load ptr, ptr @"?rka@@3AEAY03$$CBHEA", align 8
  %t7 = sext i32 0 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %t6, i64 %t8
  %t10 = load i32, ptr %t9, align 4
  %t11 = load ptr, ptr @"?rkp@@3AEAY01QEBHEA", align 8
  %t12 = sext i32 1 to i64
  %t13 = mul i64 %t12, 8
  %t14 = getelementptr inbounds i8, ptr %t11, i64 %t13
  %t15 = load ptr, ptr %t14, align 8
  %t16 = load i32, ptr %t15, align 4
  %t17 = mul nsw i32 %t16, 10
  %t18 = add nsw i32 %t10, %t17
  %t19 = load ptr, ptr @"?rks@@3AEAY01$$CBUS@@EA", align 8
  %t20 = sext i32 1 to i64
  %t21 = mul i64 %t20, 4
  %t22 = getelementptr inbounds i8, ptr %t19, i64 %t21
  %t23 = load i32, ptr %t22, align 4
  %t24 = mul nsw i32 %t23, 100
  %t25 = add nsw i32 %t18, %t24
  %t26 = load ptr, ptr @"?h@@3UH@@A", align 8
  %t27 = sext i32 2 to i64
  %t28 = mul i64 %t27, 4
  %t29 = getelementptr inbounds i8, ptr %t26, i64 %t28
  %t30 = load i32, ptr %t29, align 4
  %t31 = mul nsw i32 %t30, 1000
  %t32 = add nsw i32 %t25, %t31
  %t33 = getelementptr inbounds i8, ptr @"?h@@3UH@@A", i64 8
  %t34 = load ptr, ptr %t33, align 8
  %t35 = sext i32 0 to i64
  %t36 = mul i64 %t35, 4
  %t37 = getelementptr inbounds i8, ptr %t34, i64 %t36
  %t38 = load i32, ptr %t37, align 4
  %t39 = mul nsw i32 %t38, 10000
  %t40 = add nsw i32 %t32, %t39
  %t41 = call i32 @"?f@@YAHAEAY03$$CBH@Z"(ptr @"?tb@@3PAHA")
  %t42 = mul nsw i32 %t41, 100000
  %t43 = add nsw i32 %t40, %t42
  %t44 = call i32 @"?g@@YAHAEAY01QEBH@Z"(ptr @"?pa@@3PAPEAHA")
  %t45 = mul nsw i32 %t44, 1000000
  %t46 = add nsw i32 %t43, %t45
  %t47 = load ptr, ptr %v31, align 8
  %t48 = sext i32 3 to i64
  %t49 = mul i64 %t48, 4
  %t50 = getelementptr inbounds i8, ptr %t47, i64 %t49
  %t51 = load i32, ptr %t50, align 4
  %t52 = add nsw i32 %t46, %t51
  %t53 = load ptr, ptr @"static.32.0", align 8
  %t54 = sext i32 2 to i64
  %t55 = mul i64 %t54, 4
  %t56 = getelementptr inbounds i8, ptr %t53, i64 %t55
  %t57 = load i32, ptr %t56, align 4
  %t58 = add nsw i32 %t52, %t57
  %t59 = load ptr, ptr @"?rcv@@3AEAY03$$CDHEA", align 8
  %t60 = sext i32 0 to i64
  %t61 = mul i64 %t60, 4
  %t62 = getelementptr inbounds i8, ptr %t59, i64 %t61
  %t63 = load atomic volatile i32, ptr %t62 acquire, align 4
  %t64 = add nsw i32 %t58, %t63
  ret i32 %t64
}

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

@"static.32.0" = internal global ptr null, align 8

@"static.32.0.guard" = internal global i32 0, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

