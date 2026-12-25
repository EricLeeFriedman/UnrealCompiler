target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?run0@n0@@YAHXZ"()
  %t1 = call i32 (ptr, ...) @"printf"(ptr @.str.0, i32 %t0)
  %t2 = call i32 @"?run1@n1@@YAHXZ"()
  %t3 = call i32 (ptr, ...) @"printf"(ptr @.str.1, i32 %t2)
  %t4 = call i32 @"?run2@n2@@YAHXZ"()
  %t5 = call i32 (ptr, ...) @"printf"(ptr @.str.2, i32 %t4)
  %t6 = call i32 @"?run3@n3@@YAHXZ"()
  %t7 = call i32 (ptr, ...) @"printf"(ptr @.str.3, i32 %t6)
  %t8 = call i32 @"?run4@n4@@YAHXZ"()
  %t9 = call i32 (ptr, ...) @"printf"(ptr @.str.4, i32 %t8)
  %t10 = call i32 @"?run5@n5@@YAHXZ"()
  %t11 = call i32 (ptr, ...) @"printf"(ptr @.str.5, i32 %t10)
  ret i32 0
}

define internal void @"lambda.1"(ptr %closure, ptr sret([12 x i8]) align 4 %ret, i32 %a0, i32 %a1, i32 %a2) {
L0:
  %m0 = alloca [12 x i8], align 4
  %v86 = alloca i32, align 4
  %v87 = alloca i32, align 4
  %v88 = alloca i32, align 4
  store i32 %a0, ptr %v86, align 4
  store i32 %a1, ptr %v87, align 4
  store i32 %a2, ptr %v88, align 4
  %t0 = load i32, ptr %v86, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i32, ptr %v87, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  %t4 = load i32, ptr %v88, align 4
  store i32 %t4, ptr %t3, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 12, i1 false)
  ret void
}

define internal i32 @"lambda.3"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v86 = alloca ptr, align 8
  %v87 = alloca ptr, align 8
  %v88 = alloca ptr, align 8
  %v182 = alloca i32, align 4
  %v19 = alloca [5 x i32], align 4
  %v20 = alloca i32, align 4
  %v21 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v86, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v87, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c2, ptr %v88, align 8
  store i32 %a0, ptr %v182, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v19, i8 0, i64 20, i1 false)
  store i32 0, ptr %v19, align 4
  %t0 = getelementptr inbounds i8, ptr %v19, i64 4
  %t1 = load ptr, ptr %v86, align 8
  %t2 = load i32, ptr %t1, align 4
  store i32 %t2, ptr %t0, align 4
  %t3 = getelementptr inbounds i8, ptr %v19, i64 8
  %t4 = load ptr, ptr %v87, align 8
  %t5 = load i32, ptr %t4, align 4
  store i32 %t5, ptr %t3, align 4
  %t6 = getelementptr inbounds i8, ptr %v19, i64 12
  %t7 = load ptr, ptr %v88, align 8
  %t8 = load i32, ptr %t7, align 4
  store i32 %t8, ptr %t6, align 4
  %t9 = getelementptr inbounds i8, ptr %v19, i64 16
  %t10 = load i32, ptr %v182, align 4
  store i32 %t10, ptr %t9, align 4
  store i32 0, ptr %v20, align 4
  store ptr %v19, ptr %m0, align 8
  %t11 = getelementptr inbounds i8, ptr %v19, i64 20
  store ptr %t11, ptr %m1, align 8
  br label %L1
L1:
  %t12 = load ptr, ptr %m0, align 8
  %t13 = load ptr, ptr %m1, align 8
  %t14 = icmp ne ptr %t12, %t13
  br i1 %t14, label %L2, label %L4
L2:
  %t15 = load ptr, ptr %m0, align 8
  %t16 = load i32, ptr %t15, align 4
  store i32 %t16, ptr %v21, align 4
  %t17 = load i32, ptr %v20, align 4
  %t18 = mul nsw i32 %t17, 7
  %t19 = load i32, ptr %v21, align 4
  %t20 = add nsw i32 %t18, %t19
  store i32 %t20, ptr %v20, align 4
  br label %L3
L3:
  %t21 = load ptr, ptr %m0, align 8
  %t22 = getelementptr inbounds i8, ptr %t21, i64 4
  store ptr %t22, ptr %m0, align 8
  br label %L1
L4:
  %t23 = load i32, ptr %v20, align 4
  %t24 = trunc i64 3 to i32
  %t25 = add nsw i32 %t23, %t24
  ret i32 %t25
}

define internal i8 @"lambda.4"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

define internal i32 @"lambda.6"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v86 = alloca i32, align 4
  %v87 = alloca i32, align 4
  %v19 = alloca [3 x i32], align 4
  %v20 = alloca i32, align 4
  %v21 = alloca i32, align 4
  store i32 %a0, ptr %v86, align 4
  store i32 %a1, ptr %v87, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v19, i8 0, i64 12, i1 false)
  store i32 0, ptr %v19, align 4
  %t0 = getelementptr inbounds i8, ptr %v19, i64 4
  %t1 = load i32, ptr %v86, align 4
  store i32 %t1, ptr %t0, align 4
  %t2 = getelementptr inbounds i8, ptr %v19, i64 8
  %t3 = load i32, ptr %v87, align 4
  store i32 %t3, ptr %t2, align 4
  store i32 0, ptr %v20, align 4
  store ptr %v19, ptr %m0, align 8
  %t4 = getelementptr inbounds i8, ptr %v19, i64 12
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
  store i32 %t9, ptr %v21, align 4
  %t10 = load i32, ptr %v20, align 4
  %t11 = mul nsw i32 %t10, 7
  %t12 = load i32, ptr %v21, align 4
  %t13 = add nsw i32 %t11, %t12
  store i32 %t13, ptr %v20, align 4
  br label %L3
L3:
  %t14 = load ptr, ptr %m0, align 8
  %t15 = getelementptr inbounds i8, ptr %t14, i64 4
  store ptr %t15, ptr %m0, align 8
  br label %L1
L4:
  %t16 = load i32, ptr %v20, align 4
  %t17 = trunc i64 0 to i32
  %t18 = add nsw i32 %t16, %t17
  ret i32 %t18
}

define internal i32 @"?run0@n0@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [12 x i8], align 4
  %m2 = alloca [1 x i8], align 1
  %v15 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v15, ptr align 1 %m0, i64 1, i1 false)
  call void @"lambda.1"(ptr %v15, ptr sret([12 x i8]) align 4 %m1, i32 1, i32 2, i32 3)
  %t0 = call i32 @"lambda.3"(ptr %m1, i32 4)
  %t1 = call i8 @"lambda.4"(ptr %v15)
  store i8 %t1, ptr %m2, align 1
  %t2 = call i32 @"lambda.6"(ptr %m2, i32 5, i32 6)
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define internal i32 @"?run1@n1@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$g@HHH@n1@@YAHHHH@Z"(i32 1, i32 2, i32 3)
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"??$g@$$V@n1@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  %t4 = call i32 @"??$g@H@n1@@YAHH@Z"(i32 7)
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define internal void @"lambda.8"(ptr %closure, ptr sret([24 x i8]) align 8 %ret, ptr %a0, ptr %a1, ptr %a2) {
L0:
  %m0 = alloca [24 x i8], align 8
  %v86 = alloca ptr, align 8
  %v87 = alloca ptr, align 8
  %v88 = alloca ptr, align 8
  store ptr %a0, ptr %v86, align 8
  store ptr %a1, ptr %v87, align 8
  store ptr %a2, ptr %v88, align 8
  %t0 = load ptr, ptr %v86, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = load ptr, ptr %v87, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 16
  %t4 = load ptr, ptr %v88, align 8
  store ptr %t4, ptr %t3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %m0, i64 24, i1 false)
  ret void
}

define internal i32 @"lambda.12"(ptr %closure, ptr %a0, ptr %a1, ptr %a2) {
L0:
  %v86 = alloca ptr, align 8
  %v87 = alloca ptr, align 8
  %v88 = alloca ptr, align 8
  store ptr %a0, ptr %v86, align 8
  store ptr %a1, ptr %v87, align 8
  store ptr %a2, ptr %v88, align 8
  %t0 = load ptr, ptr %v88, align 8
  %t1 = call i32 @"?k@n2@@YAHAEBH@Z"(ptr %t0)
  %t2 = load ptr, ptr %v87, align 8
  %t3 = call i32 @"?k@n2@@YAH$$QEAH@Z"(ptr %t2)
  %t4 = load ptr, ptr %v86, align 8
  %t5 = call i32 @"?k@n2@@YAHAEAH@Z"(ptr %t4)
  %t6 = call i32 @"??$s@HHH@n2@@YAHHHH@Z"(i32 %t5, i32 %t3, i32 %t1)
  ret i32 %t6
}

define internal i32 @"lambda.11"(ptr %closure, i8 %a0) {
L0:
  %v86 = alloca ptr, align 8
  %v87 = alloca ptr, align 8
  %v88 = alloca ptr, align 8
  %v53 = alloca [1 x i8], align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v86, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v87, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 16
  %r2 = load ptr, ptr %c2, align 8
  store ptr %r2, ptr %v88, align 8
  store i8 %a0, ptr %v53, align 1
  %t0 = load ptr, ptr %v88, align 8
  %t1 = load ptr, ptr %v87, align 8
  %t2 = load ptr, ptr %v86, align 8
  %t3 = call i32 @"lambda.12"(ptr %v53, ptr %t2, ptr %t1, ptr %t0)
  ret i32 %t3
}

define internal i32 @"?run2@n2@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [24 x i8], align 8
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %v49 = alloca i32, align 4
  %v50 = alloca i32, align 4
  %v51 = alloca [1 x i8], align 1
  store i32 0, ptr %v49, align 4
  store i32 0, ptr %v50, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v51, ptr align 1 %m0, i64 1, i1 false)
  store i32 1, ptr %m1, align 4
  call void @"lambda.8"(ptr %v51, ptr sret([24 x i8]) align 8 %m2, ptr %v49, ptr %m1, ptr %v50)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m3, ptr align 1 %m4, i64 1, i1 false)
  %t0 = load i8, ptr %m3, align 1
  %t1 = call i32 @"lambda.11"(ptr %m2, i8 %t0)
  ret i32 %t1
}

define internal void @"lambda.14"(ptr %closure, ptr sret([8 x i8]) align 4 %ret, i32 %a0, i8 %a1) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v86 = alloca i32, align 4
  %v87 = alloca i8, align 1
  store i32 %a0, ptr %v86, align 4
  store i8 %a1, ptr %v87, align 1
  %t0 = load i32, ptr %v86, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i8, ptr %v87, align 1
  store i8 %t2, ptr %t1, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 8, i1 false)
  ret void
}

define internal i32 @"lambda.16"(ptr %closure, i64 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v86 = alloca ptr, align 8
  %v87 = alloca ptr, align 8
  %v182 = alloca i64, align 8
  %v67 = alloca [6 x i64], align 8
  %v68 = alloca i32, align 4
  %v69 = alloca i64, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v86, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v87, align 8
  store i64 %a0, ptr %v182, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v67, i8 0, i64 48, i1 false)
  store i64 4, ptr %v67, align 8
  %t0 = getelementptr inbounds i8, ptr %v67, i64 8
  store i64 1, ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %v67, i64 16
  store i64 8, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %v67, i64 24
  %t3 = load ptr, ptr %v86, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  store i64 %t5, ptr %t2, align 8
  %t6 = getelementptr inbounds i8, ptr %v67, i64 32
  %t7 = load ptr, ptr %v87, align 8
  %t8 = load i8, ptr %t7, align 1
  %t9 = sext i8 %t8 to i64
  store i64 %t9, ptr %t6, align 8
  %t10 = getelementptr inbounds i8, ptr %v67, i64 40
  %t11 = load i64, ptr %v182, align 8
  store i64 %t11, ptr %t10, align 8
  store i32 0, ptr %v68, align 4
  store ptr %v67, ptr %m0, align 8
  %t12 = getelementptr inbounds i8, ptr %v67, i64 48
  store ptr %t12, ptr %m1, align 8
  br label %L1
L1:
  %t13 = load ptr, ptr %m0, align 8
  %t14 = load ptr, ptr %m1, align 8
  %t15 = icmp ne ptr %t13, %t14
  br i1 %t15, label %L2, label %L4
L2:
  %t16 = load ptr, ptr %m0, align 8
  %t17 = load i64, ptr %t16, align 8
  store i64 %t17, ptr %v69, align 8
  %t18 = load i32, ptr %v68, align 4
  %t19 = mul nsw i32 %t18, 3
  %t20 = load i64, ptr %v69, align 8
  %t21 = trunc i64 %t20 to i32
  %t22 = add nsw i32 %t19, %t21
  store i32 %t22, ptr %v68, align 4
  br label %L3
L3:
  %t23 = load ptr, ptr %m0, align 8
  %t24 = getelementptr inbounds i8, ptr %t23, i64 8
  store ptr %t24, ptr %m0, align 8
  br label %L1
L4:
  %t25 = load i32, ptr %v68, align 4
  %t26 = mul nsw i32 %t25, 10
  %t27 = add nsw i32 %t26, 4
  ret i32 %t27
}

define internal i8 @"lambda.17"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

define internal i32 @"lambda.19"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v86 = alloca i32, align 4
  %v67 = alloca [2 x i64], align 8
  %v68 = alloca i32, align 4
  %v69 = alloca i64, align 8
  store i32 %a0, ptr %v86, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v67, i8 0, i64 16, i1 false)
  store i64 4, ptr %v67, align 8
  %t0 = getelementptr inbounds i8, ptr %v67, i64 8
  %t1 = load i32, ptr %v86, align 4
  %t2 = sext i32 %t1 to i64
  store i64 %t2, ptr %t0, align 8
  store i32 0, ptr %v68, align 4
  store ptr %v67, ptr %m0, align 8
  %t3 = getelementptr inbounds i8, ptr %v67, i64 16
  store ptr %t3, ptr %m1, align 8
  br label %L1
L1:
  %t4 = load ptr, ptr %m0, align 8
  %t5 = load ptr, ptr %m1, align 8
  %t6 = icmp ne ptr %t4, %t5
  br i1 %t6, label %L2, label %L4
L2:
  %t7 = load ptr, ptr %m0, align 8
  %t8 = load i64, ptr %t7, align 8
  store i64 %t8, ptr %v69, align 8
  %t9 = load i32, ptr %v68, align 4
  %t10 = mul nsw i32 %t9, 3
  %t11 = load i64, ptr %v69, align 8
  %t12 = trunc i64 %t11 to i32
  %t13 = add nsw i32 %t10, %t12
  store i32 %t13, ptr %v68, align 4
  br label %L3
L3:
  %t14 = load ptr, ptr %m0, align 8
  %t15 = getelementptr inbounds i8, ptr %t14, i64 8
  store ptr %t15, ptr %m0, align 8
  br label %L1
L4:
  %t16 = load i32, ptr %v68, align 4
  %t17 = mul nsw i32 %t16, 10
  %t18 = add nsw i32 %t17, 2
  ret i32 %t18
}

define internal i32 @"?run3@n3@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [1 x i8], align 1
  %v62 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v62, ptr align 1 %m0, i64 1, i1 false)
  call void @"lambda.14"(ptr %v62, ptr sret([8 x i8]) align 4 %m1, i32 1, i8 98)
  %t0 = call i32 @"lambda.16"(ptr %m1, i64 2)
  %t1 = call i8 @"lambda.17"(ptr %v62)
  store i8 %t1, ptr %m2, align 1
  %t2 = call i32 @"lambda.19"(ptr %m2, i32 1)
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define internal void @"lambda.21"(ptr %closure, ptr sret([12 x i8]) align 4 %ret, i32 %a0, i32 %a1, i32 %a2) {
L0:
  %m0 = alloca [12 x i8], align 4
  %v86 = alloca i32, align 4
  %v87 = alloca i32, align 4
  %v88 = alloca i32, align 4
  store i32 %a0, ptr %v86, align 4
  store i32 %a1, ptr %v87, align 4
  store i32 %a2, ptr %v88, align 4
  %t0 = load i32, ptr %v86, align 4
  %t1 = mul nsw i32 %t0, 2
  store i32 %t1, ptr %m0, align 4
  %t2 = getelementptr inbounds i8, ptr %m0, i64 4
  %t3 = load i32, ptr %v87, align 4
  %t4 = mul nsw i32 %t3, 2
  store i32 %t4, ptr %t2, align 4
  %t5 = getelementptr inbounds i8, ptr %m0, i64 8
  %t6 = load i32, ptr %v88, align 4
  %t7 = mul nsw i32 %t6, 2
  store i32 %t7, ptr %t5, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 12, i1 false)
  ret void
}

define internal i32 @"lambda.23"(ptr %closure, i32 %a0) {
L0:
  %v86 = alloca ptr, align 8
  %v87 = alloca ptr, align 8
  %v88 = alloca ptr, align 8
  %v182 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v86, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v87, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c2, ptr %v88, align 8
  store i32 %a0, ptr %v182, align 4
  %t0 = load ptr, ptr %v86, align 8
  %t1 = load ptr, ptr %v87, align 8
  %t2 = load ptr, ptr %v88, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 0
  %t5 = load i32, ptr %t1, align 4
  %t6 = add nsw i32 %t5, %t4
  %t7 = load i32, ptr %t0, align 4
  %t8 = add nsw i32 %t7, %t6
  %t9 = mul nsw i32 %t8, 100
  %t10 = load i32, ptr %v182, align 4
  %t11 = add nsw i32 %t10, 0
  %t12 = mul nsw i32 %t11, 10
  %t13 = add nsw i32 %t9, %t12
  %t14 = trunc i64 3 to i32
  %t15 = add nsw i32 %t13, %t14
  ret i32 %t15
}

define internal i8 @"lambda.24"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

define internal i32 @"lambda.26"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v86 = alloca i32, align 4
  %v87 = alloca i32, align 4
  store i32 %a0, ptr %v86, align 4
  store i32 %a1, ptr %v87, align 4
  %t0 = mul nsw i32 0, 100
  %t1 = load i32, ptr %v87, align 4
  %t2 = add nsw i32 %t1, 0
  %t3 = load i32, ptr %v86, align 4
  %t4 = add nsw i32 %t3, %t2
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t0, %t5
  %t7 = trunc i64 0 to i32
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

define internal i32 @"?run4@n4@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [12 x i8], align 4
  %m2 = alloca [1 x i8], align 1
  %v72 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v72, ptr align 1 %m0, i64 1, i1 false)
  call void @"lambda.21"(ptr %v72, ptr sret([12 x i8]) align 4 %m1, i32 1, i32 2, i32 3)
  %t0 = call i32 @"lambda.23"(ptr %m1, i32 4)
  %t1 = call i8 @"lambda.24"(ptr %v72)
  store i8 %t1, ptr %m2, align 1
  %t2 = call i32 @"lambda.26"(ptr %m2, i32 5, i32 6)
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define internal i32 @"?run5@n5@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$g@HHH@n5@@YAHHHH@Z"(i32 1, i32 2, i32 3)
  %t1 = call i32 @"??$g@$$V@n5@@YAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define internal i32 @"lambda.30"(ptr %closure, i32 %a0, i32 %a1, i32 %a2) {
L0:
  %v88 = alloca ptr, align 8
  %v89 = alloca ptr, align 8
  %v90 = alloca ptr, align 8
  %v86 = alloca ptr, align 8
  %v87 = alloca ptr, align 8
  %v182 = alloca i32, align 4
  %v183 = alloca i32, align 4
  %v184 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v88, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v89, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c2, ptr %v90, align 8
  %c3 = getelementptr inbounds i8, ptr %closure, i64 12
  store ptr %c3, ptr %v86, align 8
  %c4 = getelementptr inbounds i8, ptr %closure, i64 16
  store ptr %c4, ptr %v87, align 8
  store i32 %a0, ptr %v182, align 4
  store i32 %a1, ptr %v183, align 4
  store i32 %a2, ptr %v184, align 4
  %t0 = load ptr, ptr %v88, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v182, align 4
  %t3 = mul nsw i32 %t1, %t2
  %t4 = load ptr, ptr %v89, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = load i32, ptr %v183, align 4
  %t7 = mul nsw i32 %t5, %t6
  %t8 = load ptr, ptr %v90, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = load i32, ptr %v184, align 4
  %t11 = mul nsw i32 %t9, %t10
  %t12 = add nsw i32 %t11, 0
  %t13 = add nsw i32 %t7, %t12
  %t14 = add nsw i32 %t3, %t13
  %t15 = mul nsw i32 %t14, 100
  %t16 = load ptr, ptr %v86, align 8
  %t17 = load ptr, ptr %v87, align 8
  %t18 = load i32, ptr %t17, align 4
  %t19 = add nsw i32 %t18, 0
  %t20 = load i32, ptr %t16, align 4
  %t21 = add nsw i32 %t20, %t19
  %t22 = mul nsw i32 %t21, 10
  %t23 = add nsw i32 %t15, %t22
  %t24 = load ptr, ptr %v88, align 8
  %t25 = load ptr, ptr %v89, align 8
  %t26 = load ptr, ptr %v90, align 8
  %t27 = load i32, ptr %t26, align 4
  %t28 = add nsw i32 %t27, 0
  %t29 = load i32, ptr %t25, align 4
  %t30 = add nsw i32 %t29, %t28
  %t31 = load i32, ptr %t24, align 4
  %t32 = add nsw i32 %t31, %t30
  %t33 = add nsw i32 %t23, %t32
  ret i32 %t33
}

define internal i32 @"lambda.28"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %m0 = alloca [20 x i8], align 4
  %v86 = alloca ptr, align 8
  %v87 = alloca ptr, align 8
  %v88 = alloca ptr, align 8
  %v182 = alloca i32, align 4
  %v183 = alloca i32, align 4
  %v29 = alloca [20 x i8], align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v86, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v87, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c2, ptr %v88, align 8
  store i32 %a0, ptr %v182, align 4
  store i32 %a1, ptr %v183, align 4
  %t0 = load ptr, ptr %v86, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  %t2 = getelementptr inbounds i8, ptr %m0, i64 4
  %t3 = load ptr, ptr %v87, align 8
  %t4 = load i32, ptr %t3, align 4
  store i32 %t4, ptr %t2, align 4
  %t5 = getelementptr inbounds i8, ptr %m0, i64 8
  %t6 = load ptr, ptr %v88, align 8
  %t7 = load i32, ptr %t6, align 4
  store i32 %t7, ptr %t5, align 4
  %t8 = getelementptr inbounds i8, ptr %m0, i64 12
  %t9 = load i32, ptr %v182, align 4
  store i32 %t9, ptr %t8, align 4
  %t10 = getelementptr inbounds i8, ptr %m0, i64 16
  %t11 = load i32, ptr %v183, align 4
  store i32 %t11, ptr %t10, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v29, ptr align 4 %m0, i64 20, i1 false)
  %t12 = load ptr, ptr %v88, align 8
  %t13 = load i32, ptr %t12, align 4
  %t14 = load ptr, ptr %v87, align 8
  %t15 = load i32, ptr %t14, align 4
  %t16 = load ptr, ptr %v86, align 8
  %t17 = load i32, ptr %t16, align 4
  %t18 = call i32 @"lambda.30"(ptr %v29, i32 %t17, i32 %t15, i32 %t13)
  ret i32 %t18
}

define internal i32 @"??$g@HHH@n1@@YAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) {
L0:
  %m0 = alloca [12 x i8], align 4
  %v86 = alloca i32, align 4
  %v87 = alloca i32, align 4
  %v88 = alloca i32, align 4
  %v27 = alloca [12 x i8], align 4
  store i32 %a0, ptr %v86, align 4
  store i32 %a1, ptr %v87, align 4
  store i32 %a2, ptr %v88, align 4
  %t0 = load i32, ptr %v86, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i32, ptr %v87, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  %t4 = load i32, ptr %v88, align 4
  store i32 %t4, ptr %t3, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v27, ptr align 4 %m0, i64 12, i1 false)
  %t5 = call i32 @"lambda.28"(ptr %v27, i32 1, i32 2)
  ret i32 %t5
}

define internal i32 @"lambda.34"(ptr %closure) {
L0:
  %v86 = alloca ptr, align 8
  %v87 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v86, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v87, align 8
  %t0 = mul nsw i32 0, 100
  %t1 = load ptr, ptr %v86, align 8
  %t2 = load ptr, ptr %v87, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 0
  %t5 = load i32, ptr %t1, align 4
  %t6 = add nsw i32 %t5, %t4
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t0, %t7
  %t9 = add nsw i32 %t8, 0
  ret i32 %t9
}

define internal i32 @"lambda.32"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v86 = alloca i32, align 4
  %v87 = alloca i32, align 4
  %v29 = alloca [8 x i8], align 4
  store i32 %a0, ptr %v86, align 4
  store i32 %a1, ptr %v87, align 4
  %t0 = load i32, ptr %v86, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i32, ptr %v87, align 4
  store i32 %t2, ptr %t1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v29, ptr align 4 %m0, i64 8, i1 false)
  %t3 = call i32 @"lambda.34"(ptr %v29)
  ret i32 %t3
}

define internal i32 @"??$g@$$V@n1@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v27 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v27, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i32 @"lambda.32"(ptr %v27, i32 1, i32 2)
  ret i32 %t0
}

define internal i32 @"lambda.38"(ptr %closure, i32 %a0) {
L0:
  %v88 = alloca ptr, align 8
  %v86 = alloca ptr, align 8
  %v87 = alloca ptr, align 8
  %v182 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v88, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v86, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c2, ptr %v87, align 8
  store i32 %a0, ptr %v182, align 4
  %t0 = load ptr, ptr %v88, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v182, align 4
  %t3 = mul nsw i32 %t1, %t2
  %t4 = add nsw i32 %t3, 0
  %t5 = mul nsw i32 %t4, 100
  %t6 = load ptr, ptr %v86, align 8
  %t7 = load ptr, ptr %v87, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t8, 0
  %t10 = load i32, ptr %t6, align 4
  %t11 = add nsw i32 %t10, %t9
  %t12 = mul nsw i32 %t11, 10
  %t13 = add nsw i32 %t5, %t12
  %t14 = load ptr, ptr %v88, align 8
  %t15 = load i32, ptr %t14, align 4
  %t16 = add nsw i32 %t15, 0
  %t17 = add nsw i32 %t13, %t16
  ret i32 %t17
}

define internal i32 @"lambda.36"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %m0 = alloca [12 x i8], align 4
  %v86 = alloca ptr, align 8
  %v182 = alloca i32, align 4
  %v183 = alloca i32, align 4
  %v29 = alloca [12 x i8], align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v86, align 8
  store i32 %a0, ptr %v182, align 4
  store i32 %a1, ptr %v183, align 4
  %t0 = load ptr, ptr %v86, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  %t2 = getelementptr inbounds i8, ptr %m0, i64 4
  %t3 = load i32, ptr %v182, align 4
  store i32 %t3, ptr %t2, align 4
  %t4 = getelementptr inbounds i8, ptr %m0, i64 8
  %t5 = load i32, ptr %v183, align 4
  store i32 %t5, ptr %t4, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v29, ptr align 4 %m0, i64 12, i1 false)
  %t6 = load ptr, ptr %v86, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = call i32 @"lambda.38"(ptr %v29, i32 %t7)
  ret i32 %t8
}

define internal i32 @"??$g@H@n1@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v86 = alloca i32, align 4
  %v27 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v86, align 4
  %t0 = load i32, ptr %v86, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v27, ptr align 4 %m0, i64 4, i1 false)
  %t1 = call i32 @"lambda.36"(ptr %v27, i32 1, i32 2)
  ret i32 %t1
}

define internal i32 @"?k@n2@@YAHAEBH@Z"(ptr %a0) {
L0:
  %v41 = alloca ptr, align 8
  store ptr %a0, ptr %v41, align 8
  ret i32 3
}

define internal i32 @"?k@n2@@YAH$$QEAH@Z"(ptr %a0) {
L0:
  %v39 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  ret i32 2
}

define internal i32 @"?k@n2@@YAHAEAH@Z"(ptr %a0) {
L0:
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  ret i32 1
}

define internal i32 @"??$s@HHH@n2@@YAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) {
L0:
  %v86 = alloca i32, align 4
  %v87 = alloca i32, align 4
  %v88 = alloca i32, align 4
  %v47 = alloca i32, align 4
  store i32 %a0, ptr %v86, align 4
  store i32 %a1, ptr %v87, align 4
  store i32 %a2, ptr %v88, align 4
  store i32 0, ptr %v47, align 4
  %t0 = load i32, ptr %v47, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v86, align 4
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v47, align 4
  %t4 = load i32, ptr %v47, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = load i32, ptr %v87, align 4
  %t7 = add nsw i32 %t5, %t6
  store i32 %t7, ptr %v47, align 4
  %t8 = load i32, ptr %v47, align 4
  %t9 = mul nsw i32 %t8, 10
  %t10 = load i32, ptr %v88, align 4
  %t11 = add nsw i32 %t9, %t10
  store i32 %t11, ptr %v47, align 4
  %t12 = load i32, ptr %v47, align 4
  ret i32 %t12
}

define internal i32 @"lambda.42"(ptr %closure, i32 %a0) {
L0:
  %v89 = alloca ptr, align 8
  %v90 = alloca ptr, align 8
  %v86 = alloca ptr, align 8
  %v87 = alloca ptr, align 8
  %v88 = alloca ptr, align 8
  %v82 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v89, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v90, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c2, ptr %v86, align 8
  %c3 = getelementptr inbounds i8, ptr %closure, i64 12
  store ptr %c3, ptr %v87, align 8
  %c4 = getelementptr inbounds i8, ptr %closure, i64 16
  store ptr %c4, ptr %v88, align 8
  store i32 %a0, ptr %v82, align 4
  %t0 = load ptr, ptr %v89, align 8
  %t1 = load ptr, ptr %v90, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load i32, ptr %v82, align 4
  %t4 = add nsw i32 %t2, %t3
  %t5 = load i32, ptr %t0, align 4
  %t6 = add nsw i32 %t5, %t4
  %t7 = load ptr, ptr %v86, align 8
  %t8 = load ptr, ptr %v87, align 8
  %t9 = load ptr, ptr %v88, align 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t10, 0
  %t12 = load i32, ptr %t8, align 4
  %t13 = add nsw i32 %t12, %t11
  %t14 = load i32, ptr %t7, align 4
  %t15 = add nsw i32 %t14, %t13
  %t16 = mul nsw i32 %t15, 100
  %t17 = add nsw i32 %t6, %t16
  %t18 = trunc i64 3 to i32
  %t19 = mul nsw i32 %t18, 1000
  %t20 = add nsw i32 %t17, %t19
  ret i32 %t20
}

define internal i32 @"lambda.40"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %m0 = alloca [20 x i8], align 4
  %v86 = alloca ptr, align 8
  %v87 = alloca ptr, align 8
  %v88 = alloca ptr, align 8
  %v182 = alloca i32, align 4
  %v183 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v86, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v87, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c2, ptr %v88, align 8
  store i32 %a0, ptr %v182, align 4
  store i32 %a1, ptr %v183, align 4
  %t0 = load i32, ptr %v182, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i32, ptr %v183, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  %t4 = load ptr, ptr %v86, align 8
  %t5 = load i32, ptr %t4, align 4
  store i32 %t5, ptr %t3, align 4
  %t6 = getelementptr inbounds i8, ptr %m0, i64 12
  %t7 = load ptr, ptr %v87, align 8
  %t8 = load i32, ptr %t7, align 4
  store i32 %t8, ptr %t6, align 4
  %t9 = getelementptr inbounds i8, ptr %m0, i64 16
  %t10 = load ptr, ptr %v88, align 8
  %t11 = load i32, ptr %t10, align 4
  store i32 %t11, ptr %t9, align 4
  %t12 = call i32 @"lambda.42"(ptr %m0, i32 5)
  ret i32 %t12
}

define internal i32 @"??$g@HHH@n5@@YAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) {
L0:
  %m0 = alloca [12 x i8], align 4
  %v86 = alloca i32, align 4
  %v87 = alloca i32, align 4
  %v88 = alloca i32, align 4
  store i32 %a0, ptr %v86, align 4
  store i32 %a1, ptr %v87, align 4
  store i32 %a2, ptr %v88, align 4
  %t0 = load i32, ptr %v86, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i32, ptr %v87, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  %t4 = load i32, ptr %v88, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = call i32 @"lambda.40"(ptr %m0, i32 1, i32 2)
  ret i32 %t5
}

define internal i32 @"lambda.46"(ptr %closure, i32 %a0) {
L0:
  %v86 = alloca ptr, align 8
  %v87 = alloca ptr, align 8
  %v82 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v86, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v87, align 8
  store i32 %a0, ptr %v82, align 4
  %t0 = load ptr, ptr %v86, align 8
  %t1 = load ptr, ptr %v87, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load i32, ptr %v82, align 4
  %t4 = add nsw i32 %t2, %t3
  %t5 = load i32, ptr %t0, align 4
  %t6 = add nsw i32 %t5, %t4
  %t7 = mul nsw i32 0, 100
  %t8 = add nsw i32 %t6, %t7
  %t9 = trunc i64 0 to i32
  %t10 = mul nsw i32 %t9, 1000
  %t11 = add nsw i32 %t8, %t10
  ret i32 %t11
}

define internal i32 @"lambda.44"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v86 = alloca i32, align 4
  %v87 = alloca i32, align 4
  store i32 %a0, ptr %v86, align 4
  store i32 %a1, ptr %v87, align 4
  %t0 = load i32, ptr %v86, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i32, ptr %v87, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = call i32 @"lambda.46"(ptr %m0, i32 5)
  ret i32 %t3
}

define internal i32 @"??$g@$$V@n5@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"lambda.44"(ptr %m0, i32 1, i32 2)
  ret i32 %t0
}

@.str.0 = private unnamed_addr constant [4 x i8] c"%d\0A\00", align 1

@.str.1 = private unnamed_addr constant [4 x i8] c"%d\0A\00", align 1

@.str.2 = private unnamed_addr constant [4 x i8] c"%d\0A\00", align 1

@.str.3 = private unnamed_addr constant [4 x i8] c"%d\0A\00", align 1

@.str.4 = private unnamed_addr constant [4 x i8] c"%d\0A\00", align 1

@.str.5 = private unnamed_addr constant [4 x i8] c"%d\0A\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

declare dso_local i32 @"printf"(ptr, ...)

