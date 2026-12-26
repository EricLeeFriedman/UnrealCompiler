target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"run"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %v44 = alloca [4 x i8], align 4
  %v45 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v44, i8 0, i64 4, i1 false)
  store float 0x4004000000000000, ptr %v44, align 4
  store i32 7, ptr %v45, align 4
  %t0 = load float, ptr %v44, align 4
  %t1 = sitofp i32 10 to float
  %t2 = fmul float %t0, %t1
  %t3 = fptosi float %t2 to i32
  %t4 = mul nsw i32 %t3, 1000
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 9, ptr %m0, align 4
  %t5 = load i32, ptr %m0, align 4
  %t6 = call i32 @"take"(i32 %t5)
  %t7 = mul nsw i32 %t6, 100
  %t8 = add nsw i32 %t4, %t7
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store float 0x400C000000000000, ptr %m1, align 4
  %t9 = load i32, ptr %m1, align 4
  %t10 = call float @"takef"(i32 %t9)
  %t11 = fptosi float %t10 to i32
  %t12 = mul nsw i32 %t11, 10
  %t13 = add nsw i32 %t8, %t12
  call void @llvm.memset.p0.i64(ptr align 8 %m2, i8 0, i64 8, i1 false)
  store ptr %v45, ptr %m2, align 8
  %t14 = load i64, ptr %m2, align 8
  %t15 = call i32 @"first"(i64 %t14)
  %t16 = add nsw i32 %t13, %t15
  call void @llvm.memset.p0.i64(ptr align 8 %m3, i8 0, i64 8, i1 false)
  store ptr null, ptr %m3, align 8
  %t17 = load i64, ptr %m3, align 8
  %t18 = call i32 @"first"(i64 %t17)
  %t19 = add nsw i32 %t16, %t18
  %t20 = call i32 @"structures"()
  %t21 = add nsw i32 %t19, %t20
  ret i32 %t21
}

define internal i32 @"take"(i32 %a0) {
L0:
  %v15 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v15, align 4
  %t0 = load i32, ptr %v15, align 4
  ret i32 %t0
}

define internal float @"takef"(i32 %a0) {
L0:
  %v17 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v17, align 4
  %t0 = load float, ptr %v17, align 4
  ret float %t0
}

define internal i32 @"first"(i64 %a0) {
L0:
  %v23 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %v23, align 8
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr %v23, align 8
  %t3 = load i32, ptr %t2, align 4
  br label %L3
L2:
  %t4 = sub nsw i32 0, 1
  br label %L3
L3:
  %t5 = phi i32 [ %t3, %L1 ], [ %t4, %L2 ]
  ret i32 %t5
}

define internal i32 @"structures"() {
L0:
  %m0 = alloca [12 x i8], align 4
  %m1 = alloca [12 x i8], align 4
  %m2 = alloca [12 x i8], align 4
  %v40 = alloca [12 x i8], align 4
  %v41 = alloca [12 x i8], align 4
  %v42 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v40, i8 0, i64 12, i1 false)
  store i32 1, ptr %v40, align 4
  %t0 = getelementptr inbounds i8, ptr %v40, i64 4
  store i32 2, ptr %t0, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v41, i8 0, i64 12, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v41, ptr align 4 %v40, i64 12, i1 false)
  %t1 = getelementptr inbounds i8, ptr %v41, i64 4
  %t2 = load i32, ptr %t1, align 4
  store i32 %t2, ptr %v42, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 12, i1 false)
  call void @"make"(ptr sret([12 x i8]) align 4 %m0, i32 4)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v41, ptr align 4 %m0, i64 12, i1 false)
  %t3 = load i32, ptr %v42, align 4
  %t4 = load i32, ptr %v41, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t3, %t5
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 12, i1 false)
  call void @"make"(ptr sret([12 x i8]) align 4 %m1, i32 5)
  %t7 = call i32 @"third"(ptr %m1)
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t6, %t8
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 12, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m2, ptr align 4 %v40, i64 12, i1 false)
  %t10 = load i32, ptr %m2, align 4
  %t11 = mul nsw i32 %t10, 1000
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

define internal void @"make"(ptr sret([12 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v34 = alloca i32, align 4
  %v36 = getelementptr inbounds i8, ptr %ret, i64 0
  store i32 %a0, ptr %v34, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v36, i8 0, i64 12, i1 false)
  %t0 = load i32, ptr %v34, align 4
  store i32 %t0, ptr %v36, align 4
  %t1 = getelementptr inbounds i8, ptr %v36, i64 4
  store i32 2, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v36, i64 8
  store i32 3, ptr %t2, align 4
  ret void
}

define internal i32 @"third"(ptr %a0) {
L0:
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

