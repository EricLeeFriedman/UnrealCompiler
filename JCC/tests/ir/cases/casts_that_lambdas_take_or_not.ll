target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"lambda.0"(ptr %closure) {
L0:
  ret void
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v33 = alloca i32, align 4
  store i32 %a0, ptr %v33, align 4
  %t0 = load i32, ptr %v33, align 4
  ret i32 %t0
}

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %v30 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v30, align 8
  %t0 = load ptr, ptr %v30, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %v30 = alloca i32, align 4
  %v31 = alloca [1 x i8], align 1
  %v32 = alloca [1 x i8], align 1
  %v34 = alloca [4 x i8], align 4
  %v35 = alloca [1 x i8], align 1
  %v37 = alloca [1 x i8], align 1
  %v39 = alloca [1 x i8], align 1
  %v43 = alloca [6 x i32], align 4
  %v44 = alloca [6 x i32], align 4
  %v45 = alloca i32, align 4
  store i32 0, ptr %v30, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v31, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v32, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i32, ptr %v30, align 4
  store i32 %t0, ptr %m2, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v34, ptr align 4 %m2, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v35, ptr align 1 %m3, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v37, ptr align 1 %m4, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v39, ptr align 1 %m5, i64 1, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v43, i8 0, i64 24, i1 false)
  store i32 487431, ptr %v43, align 4
  %t1 = getelementptr inbounds i8, ptr %v43, i64 4
  store i32 487536, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v43, i64 8
  store i32 0, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v43, i64 12
  store i32 112, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %v43, i64 16
  store i32 1904, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %v43, i64 20
  store i32 1792, ptr %t5, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v44, i8 0, i64 24, i1 false)
  store i32 487431, ptr %v44, align 4
  %t6 = getelementptr inbounds i8, ptr %v44, i64 4
  store i32 487536, ptr %t6, align 4
  %t7 = getelementptr inbounds i8, ptr %v44, i64 8
  store i32 0, ptr %t7, align 4
  %t8 = getelementptr inbounds i8, ptr %v44, i64 12
  store i32 112, ptr %t8, align 4
  %t9 = getelementptr inbounds i8, ptr %v44, i64 16
  store i32 1904, ptr %t9, align 4
  %t10 = getelementptr inbounds i8, ptr %v44, i64 20
  store i32 1792, ptr %t10, align 4
  store i32 0, ptr %v45, align 4
  br label %L1
L1:
  %t11 = load i32, ptr %v45, align 4
  %t12 = icmp slt i32 %t11, 6
  br i1 %t12, label %L2, label %L4
L2:
  %t13 = load i32, ptr %v45, align 4
  %t14 = sext i32 %t13 to i64
  %t15 = mul i64 %t14, 4
  %t16 = getelementptr inbounds i8, ptr %v43, i64 %t15
  %t17 = load i32, ptr %t16, align 4
  %t18 = load i32, ptr %v45, align 4
  %t19 = sext i32 %t18 to i64
  %t20 = mul i64 %t19, 4
  %t21 = getelementptr inbounds i8, ptr %v44, i64 %t20
  %t22 = load i32, ptr %t21, align 4
  %t23 = icmp ne i32 %t17, %t22
  br i1 %t23, label %L5, label %L6
L5:
  %t24 = load i32, ptr %v45, align 4
  %t25 = add nsw i32 %t24, 1
  ret i32 %t25
L6:
  br label %L3
L3:
  %t26 = load i32, ptr %v45, align 4
  %t27 = add nsw i32 %t26, 1
  store i32 %t27, ptr %v45, align 4
  br label %L1
L4:
  ret i32 0
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

