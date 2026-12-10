target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?width@@YAHAEBURoot@@@Z"(ptr %a0) {
L0:
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %v35, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?inner@@YAHAEAUInner@@@Z"(ptr %a0) {
L0:
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?from_stream@@YAHAEBUStream@@@Z"(ptr %a0) {
L0:
  %v39 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  %t0 = load ptr, ptr %v39, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %t0, i64 %t4
  %t6 = call i32 @"?width@@YAHAEBURoot@@@Z"(ptr %t5)
  ret i32 %t6
}

define dso_local i32 @"?from_both@@YAHAEAUBoth@@@Z"(ptr %a0) {
L0:
  %v41 = alloca ptr, align 8
  store ptr %a0, ptr %v41, align 8
  %t0 = load ptr, ptr %v41, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %t0, i64 %t4
  %t6 = call i32 @"?width@@YAHAEBURoot@@@Z"(ptr %t5)
  ret i32 %t6
}

define dso_local i32 @"?from_deep@@YAHAEAUDeep@@@Z"(ptr %a0) {
L0:
  %v43 = alloca ptr, align 8
  store ptr %a0, ptr %v43, align 8
  %t0 = load ptr, ptr %v43, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %t0, i64 %t4
  %t6 = call i32 @"?inner@@YAHAEAUInner@@@Z"(ptr %t5)
  ret i32 %t6
}

define dso_local i32 @"?bound@@YAHAEAUStream@@@Z"(ptr %a0) {
L0:
  %v45 = alloca ptr, align 8
  %v47 = alloca ptr, align 8
  store ptr %a0, ptr %v45, align 8
  %t0 = load ptr, ptr %v45, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %t0, i64 %t4
  store ptr %t5, ptr %v47, align 8
  %t6 = load ptr, ptr %v47, align 8
  %t7 = load i32, ptr %t6, align 4
  ret i32 %t7
}

define dso_local i32 @"?member@@YAHPEAUBoth@@@Z"(ptr %a0) {
L0:
  %v48 = alloca ptr, align 8
  store ptr %a0, ptr %v48, align 8
  %t0 = load ptr, ptr %v48, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %t0, i64 %t4
  %t6 = load i32, ptr %t5, align 4
  %t7 = load ptr, ptr %v48, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t6, %t9
  ret i32 %t10
}

define dso_local i32 @"?deep_member@@YAHAEBUDeep@@@Z"(ptr %a0) {
L0:
  %v50 = alloca ptr, align 8
  store ptr %a0, ptr %v50, align 8
  %t0 = load ptr, ptr %v50, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %t0, i64 %t4
  %t6 = load i32, ptr %t5, align 4
  %t7 = mul nsw i32 %t6, 2
  %t8 = load ptr, ptr %v50, align 8
  %t9 = load ptr, ptr %t8, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 4
  %t11 = load i32, ptr %t10, align 4
  %t12 = sext i32 %t11 to i64
  %t13 = getelementptr inbounds i8, ptr %t8, i64 %t12
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t7, %t14
  ret i32 %t15
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v54 = alloca [64 x i8], align 1
  %v55 = alloca ptr, align 8
  %v56 = alloca i32, align 4
  %v57 = alloca i32, align 4
  %v58 = alloca i32, align 4
  %t0 = load atomic i32, ptr @"static.53.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"static.53.0.guard")
  %t4 = load atomic i32, ptr @"static.53.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v53 = getelementptr inbounds i8, ptr @"static.53.0", i64 0
  call void @llvm.memset.p0.i64(ptr align 4 %v53, i8 0, i64 16, i1 false)
  store i32 0, ptr %v53, align 4
  %t6 = getelementptr inbounds i8, ptr %v53, i64 4
  store i32 8, ptr %t6, align 4
  %t7 = getelementptr inbounds i8, ptr %v53, i64 8
  store i32 16, ptr %t7, align 4
  %t8 = getelementptr inbounds i8, ptr %v53, i64 12
  store i32 24, ptr %t8, align 4
  call void @_Init_thread_footer(ptr @"static.53.0.guard")
  br label %L3
L3:
  call void @llvm.memset.p0.i64(ptr align 1 %v54, i8 0, i64 64, i1 false)
  store ptr @"static.53.0", ptr %v55, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr %v54, ptr %v55, i64 8, i1 false)
  store i32 2, ptr %v56, align 4
  br label %L4
L4:
  %t9 = load i32, ptr %v56, align 4
  %t10 = icmp slt i32 %t9, 16
  br i1 %t10, label %L5, label %L7
L5:
  %t11 = load i32, ptr %v56, align 4
  %t12 = mul nsw i32 %t11, 3
  %t13 = add nsw i32 %t12, 1
  store i32 %t13, ptr %v57, align 4
  %t14 = load i32, ptr %v56, align 4
  %t15 = mul nsw i32 %t14, 4
  %t16 = sext i32 %t15 to i64
  %t17 = getelementptr inbounds i8, ptr %v54, i64 %t16
  call void @llvm.memcpy.p0.p0.i64(ptr %t17, ptr %v57, i64 4, i1 false)
  br label %L6
L6:
  %t18 = load i32, ptr %v56, align 4
  %t19 = add nsw i32 %t18, 1
  store i32 %t19, ptr %v56, align 4
  br label %L4
L7:
  %t20 = call i32 @"?from_stream@@YAHAEBUStream@@@Z"(ptr %v54)
  store i32 %t20, ptr %v58, align 4
  %t21 = call i32 @"?from_both@@YAHAEAUBoth@@@Z"(ptr %v54)
  %t22 = mul nsw i32 %t21, 100
  %t23 = load i32, ptr %v58, align 4
  %t24 = add nsw i32 %t23, %t22
  store i32 %t24, ptr %v58, align 4
  %t25 = call i32 @"?from_deep@@YAHAEAUDeep@@@Z"(ptr %v54)
  %t26 = mul nsw i32 %t25, 10000
  %t27 = load i32, ptr %v58, align 4
  %t28 = add nsw i32 %t27, %t26
  store i32 %t28, ptr %v58, align 4
  %t29 = call i32 @"?bound@@YAHAEAUStream@@@Z"(ptr %v54)
  %t30 = mul nsw i32 %t29, 1000000
  %t31 = load i32, ptr %v58, align 4
  %t32 = add nsw i32 %t31, %t30
  store i32 %t32, ptr %v58, align 4
  %t33 = call i32 @"?member@@YAHPEAUBoth@@@Z"(ptr %v54)
  %t34 = mul nsw i32 %t33, 3
  %t35 = load i32, ptr %v58, align 4
  %t36 = add nsw i32 %t35, %t34
  store i32 %t36, ptr %v58, align 4
  %t37 = call i32 @"?deep_member@@YAHAEBUDeep@@@Z"(ptr %v54)
  %t38 = mul nsw i32 %t37, 7
  %t39 = load i32, ptr %v58, align 4
  %t40 = add nsw i32 %t39, %t38
  store i32 %t40, ptr %v58, align 4
  %t41 = load i32, ptr %v58, align 4
  ret i32 %t41
}

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@"static.53.0" = internal global [16 x i8] zeroinitializer, align 4

@"static.53.0.guard" = internal global i32 0, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

