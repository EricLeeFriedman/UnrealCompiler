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
  %v54 = alloca [64 x i8], align 8
  %v55 = alloca ptr, align 8
  %v56 = alloca i32, align 4
  %v57 = alloca i32, align 4
  %v58 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 1 %v54, i8 0, i64 64, i1 false)
  store ptr @"static.53.0", ptr %v55, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr %v54, ptr %v55, i64 8, i1 false)
  store i32 2, ptr %v56, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v56, align 4
  %t1 = icmp slt i32 %t0, 16
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load i32, ptr %v56, align 4
  %t3 = mul nsw i32 %t2, 3
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %v57, align 4
  %t5 = load i32, ptr %v56, align 4
  %t6 = mul nsw i32 %t5, 4
  %t7 = sext i32 %t6 to i64
  %t8 = getelementptr inbounds i8, ptr %v54, i64 %t7
  call void @llvm.memcpy.p0.p0.i64(ptr %t8, ptr %v57, i64 4, i1 false)
  br label %L3
L3:
  %t9 = load i32, ptr %v56, align 4
  %t10 = add nsw i32 %t9, 1
  store i32 %t10, ptr %v56, align 4
  br label %L1
L4:
  %t11 = call i32 @"?from_stream@@YAHAEBUStream@@@Z"(ptr %v54)
  store i32 %t11, ptr %v58, align 4
  %t12 = call i32 @"?from_both@@YAHAEAUBoth@@@Z"(ptr %v54)
  %t13 = mul nsw i32 %t12, 100
  %t14 = load i32, ptr %v58, align 4
  %t15 = add nsw i32 %t14, %t13
  store i32 %t15, ptr %v58, align 4
  %t16 = call i32 @"?from_deep@@YAHAEAUDeep@@@Z"(ptr %v54)
  %t17 = mul nsw i32 %t16, 10000
  %t18 = load i32, ptr %v58, align 4
  %t19 = add nsw i32 %t18, %t17
  store i32 %t19, ptr %v58, align 4
  %t20 = call i32 @"?bound@@YAHAEAUStream@@@Z"(ptr %v54)
  %t21 = mul nsw i32 %t20, 1000000
  %t22 = load i32, ptr %v58, align 4
  %t23 = add nsw i32 %t22, %t21
  store i32 %t23, ptr %v58, align 4
  %t24 = call i32 @"?member@@YAHPEAUBoth@@@Z"(ptr %v54)
  %t25 = mul nsw i32 %t24, 3
  %t26 = load i32, ptr %v58, align 4
  %t27 = add nsw i32 %t26, %t25
  store i32 %t27, ptr %v58, align 4
  %t28 = call i32 @"?deep_member@@YAHAEBUDeep@@@Z"(ptr %v54)
  %t29 = mul nsw i32 %t28, 7
  %t30 = load i32, ptr %v58, align 4
  %t31 = add nsw i32 %t30, %t29
  store i32 %t31, ptr %v58, align 4
  %t32 = load i32, ptr %v58, align 4
  ret i32 %t32
}

@"static.53.0" = internal constant [16 x i8] c"\00\00\00\00\08\00\00\00\10\00\00\00\18\00\00\00", align 16

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

