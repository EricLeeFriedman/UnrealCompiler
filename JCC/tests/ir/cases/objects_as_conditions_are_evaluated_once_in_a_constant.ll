target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v96 = alloca [17 x i32], align 4
  %v97 = alloca i32, align 4
  %v98 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v96, i8 0, i64 68, i1 false)
  store i32 10, ptr %v96, align 4
  %t0 = getelementptr inbounds i8, ptr %v96, i64 4
  store i32 10, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v96, i64 8
  store i32 201, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v96, i64 12
  store i32 212, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v96, i64 16
  store i32 11, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %v96, i64 20
  store i32 1, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %v96, i64 24
  store i32 20, ptr %t5, align 4
  %t6 = getelementptr inbounds i8, ptr %v96, i64 28
  store i32 30, ptr %t6, align 4
  %t7 = getelementptr inbounds i8, ptr %v96, i64 32
  store i32 3, ptr %t7, align 4
  %t8 = getelementptr inbounds i8, ptr %v96, i64 36
  store i32 21, ptr %t8, align 4
  %t9 = getelementptr inbounds i8, ptr %v96, i64 40
  store i32 12, ptr %t9, align 4
  %t10 = getelementptr inbounds i8, ptr %v96, i64 44
  store i32 11, ptr %t10, align 4
  %t11 = getelementptr inbounds i8, ptr %v96, i64 48
  store i32 13, ptr %t11, align 4
  %t12 = getelementptr inbounds i8, ptr %v96, i64 52
  store i32 33, ptr %t12, align 4
  %t13 = getelementptr inbounds i8, ptr %v96, i64 56
  store i32 4294967288, ptr %t13, align 4
  %t14 = getelementptr inbounds i8, ptr %v96, i64 60
  store i32 122, ptr %t14, align 4
  %t15 = getelementptr inbounds i8, ptr %v96, i64 64
  store i32 30, ptr %t15, align 4
  store i32 0, ptr %v97, align 4
  store ptr %v96, ptr %m0, align 8
  %t16 = getelementptr inbounds i8, ptr %v96, i64 68
  store ptr %t16, ptr %m1, align 8
  br label %L1
L1:
  %t17 = load ptr, ptr %m0, align 8
  %t18 = load ptr, ptr %m1, align 8
  %t19 = icmp ne ptr %t17, %t18
  br i1 %t19, label %L2, label %L4
L2:
  %t20 = load ptr, ptr %m0, align 8
  %t21 = load i32, ptr %t20, align 4
  store i32 %t21, ptr %v98, align 4
  %t22 = load i32, ptr %v97, align 4
  %t23 = mul nsw i32 %t22, 3
  %t24 = load i32, ptr %v98, align 4
  %t25 = add nsw i32 %t23, %t24
  store i32 %t25, ptr %v97, align 4
  br label %L3
L3:
  %t26 = load ptr, ptr %m0, align 8
  %t27 = getelementptr inbounds i8, ptr %t26, i64 4
  store ptr %t27, ptr %m0, align 8
  br label %L1
L4:
  %t28 = load i32, ptr %v97, align 4
  ret i32 %t28
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

