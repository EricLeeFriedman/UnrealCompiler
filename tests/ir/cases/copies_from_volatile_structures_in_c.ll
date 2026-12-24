target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i64 @"given"(ptr %a0) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v20 = alloca ptr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %v20, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %t0, i64 8, i1 true)
  %t1 = load i64, ptr %m0, align 4
  ret i64 %t1
}

define dso_local i32 @"taken"(i64 %a0) {
L0:
  %v22 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v22, align 4
  %t0 = load atomic volatile i32, ptr %v22 acquire, align 4
  %t1 = getelementptr inbounds i8, ptr %v22, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define dso_local i32 @"argument"(ptr %a0) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v24 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %v24, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %t0, i64 8, i1 true)
  %t1 = load i64, ptr %m0, align 4
  %t2 = call i32 @"taken"(i64 %t1)
  ret i32 %t2
}

define dso_local i64 @"initialized"(ptr %a0) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v26 = alloca ptr, align 8
  %v28 = alloca [8 x i8], align 4
  store ptr %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %v26, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v28, ptr align 4 %t0, i64 8, i1 true)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v28, i64 8, i1 true)
  %t1 = load i64, ptr %m0, align 4
  ret i64 %t1
}

define dso_local i32 @"twice"(i64 %a0) {
L0:
  %v29 = alloca [8 x i8], align 4
  %v31 = alloca [8 x i8], align 4
  %v32 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v29, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v31, ptr align 4 %v29, i64 8, i1 true)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v32, ptr align 4 %v31, i64 8, i1 true)
  %t0 = load atomic volatile i32, ptr %v32 acquire, align 4
  %t1 = getelementptr inbounds i8, ptr %v32, i64 4
  %t2 = load atomic volatile i32, ptr %t1 acquire, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define dso_local void @"assigned"(ptr %a0, ptr %a1) {
L0:
  %v33 = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  store ptr %a1, ptr %v34, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = load ptr, ptr %v33, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t1, ptr align 4 %t0, i64 8, i1 true)
  ret void
}

define dso_local i32 @"plain"(ptr %a0) {
L0:
  %v36 = alloca ptr, align 8
  %v38 = alloca [12 x i8], align 4
  store ptr %a0, ptr %v36, align 8
  %t0 = load ptr, ptr %v36, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v38, ptr align 4 %t0, i64 12, i1 true)
  %t1 = load i32, ptr %v38, align 4
  %t2 = getelementptr inbounds i8, ptr %v38, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t1, %t4
  %t6 = getelementptr inbounds i8, ptr %v38, i64 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t5, %t8
  ret i32 %t9
}

define dso_local i32 @"run"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [8 x i8], align 4
  %v40 = alloca [8 x i8], align 4
  %v41 = alloca [12 x i8], align 4
  %v42 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v40, i8 0, i64 8, i1 false)
  store i32 1, ptr %v40, align 4
  %t0 = getelementptr inbounds i8, ptr %v40, i64 4
  store i32 2, ptr %t0, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v41, i8 0, i64 12, i1 false)
  store i32 3, ptr %v41, align 4
  %t1 = getelementptr inbounds i8, ptr %v41, i64 4
  store i32 4, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v41, i64 8
  store i32 5, ptr %t2, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v42, i8 0, i64 8, i1 false)
  store i32 0, ptr %v42, align 4
  %t3 = getelementptr inbounds i8, ptr %v42, i64 4
  store i32 0, ptr %t3, align 4
  call void @"assigned"(ptr %v42, ptr %v40)
  %t4 = call i64 @"given"(ptr %v40)
  store i64 %t4, ptr %m0, align 4
  %t5 = load atomic volatile i32, ptr %m0 acquire, align 4
  %t6 = call i32 @"argument"(ptr %v40)
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t5, %t7
  %t9 = call i64 @"initialized"(ptr %v40)
  store i64 %t9, ptr %m1, align 4
  %t10 = getelementptr inbounds i8, ptr %m1, i64 4
  %t11 = load i32, ptr %t10, align 4
  %t12 = mul nsw i32 %t11, 100
  %t13 = add nsw i32 %t8, %t12
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m2, ptr align 4 %v42, i64 8, i1 true)
  %t14 = load i64, ptr %m2, align 4
  %t15 = call i32 @"twice"(i64 %t14)
  %t16 = mul nsw i32 %t15, 1000
  %t17 = add nsw i32 %t13, %t16
  %t18 = call i32 @"plain"(ptr %v41)
  %t19 = mul nsw i32 %t18, 10000
  %t20 = add nsw i32 %t17, %t19
  ret i32 %t20
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

