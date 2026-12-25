target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?m@n10@@YAXAEAH@Z"(ptr %a0) {
L0:
  %v82 = alloca ptr, align 8
  store ptr %a0, ptr %v82, align 8
  %t0 = load ptr, ptr %v82, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 5
  store i32 %t2, ptr %t0, align 4
  ret void
}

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
  %t12 = call i32 @"?run6@n6@@YAHXZ"()
  %t13 = call i32 (ptr, ...) @"printf"(ptr @.str.6, i32 %t12)
  %t14 = call i32 @"?run7@n7@@YAHXZ"()
  %t15 = call i32 (ptr, ...) @"printf"(ptr @.str.7, i32 %t14)
  %t16 = call i32 @"?run8@n8@@YAHXZ"()
  %t17 = call i32 (ptr, ...) @"printf"(ptr @.str.8, i32 %t16)
  %t18 = call i32 @"?run9@n9@@YAHXZ"()
  %t19 = call i32 (ptr, ...) @"printf"(ptr @.str.9, i32 %t18)
  %t20 = call i32 @"?run10@n10@@YAHXZ"()
  %t21 = call i32 (ptr, ...) @"printf"(ptr @.str.10, i32 %t20)
  %t22 = call i32 @"?run11@n11@@YAHXZ"()
  %t23 = call i32 (ptr, ...) @"printf"(ptr @.str.11, i32 %t22)
  %t24 = call i32 @"?run12@n12@@YAHXZ"()
  %t25 = call i32 (ptr, ...) @"printf"(ptr @.str.12, i32 %t24)
  %t26 = call i32 @"?run13@n13@@YAHXZ"()
  %t27 = call i32 (ptr, ...) @"printf"(ptr @.str.13, i32 %t26)
  ret i32 0
}

define internal void @"lambda.1"(ptr %closure, ptr sret([12 x i8]) align 4 %ret, i32 %a0, i32 %a1, i32 %a2) {
L0:
  %m0 = alloca [12 x i8], align 4
  %v121 = alloca i32, align 4
  %v122 = alloca i32, align 4
  %v123 = alloca i32, align 4
  store i32 %a0, ptr %v121, align 4
  store i32 %a1, ptr %v122, align 4
  store i32 %a2, ptr %v123, align 4
  %t0 = load i32, ptr %v121, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i32, ptr %v122, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  %t4 = load i32, ptr %v123, align 4
  store i32 %t4, ptr %t3, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 12, i1 false)
  ret void
}

define internal i32 @"lambda.4"(ptr %closure) {
L0:
  %v121 = alloca ptr, align 8
  %v122 = alloca ptr, align 8
  %v123 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v121, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v122, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c2, ptr %v123, align 8
  %t0 = load ptr, ptr %v121, align 8
  %t1 = load ptr, ptr %v122, align 8
  %t2 = load ptr, ptr %v123, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 0
  %t5 = load i32, ptr %t1, align 4
  %t6 = add nsw i32 %t5, %t4
  %t7 = load i32, ptr %t0, align 4
  %t8 = add nsw i32 %t7, %t6
  ret i32 %t8
}

define internal i32 @"lambda.3"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [12 x i8], align 4
  %v121 = alloca ptr, align 8
  %v122 = alloca ptr, align 8
  %v123 = alloca ptr, align 8
  %v17 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v121, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v122, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c2, ptr %v123, align 8
  store i32 %a0, ptr %v17, align 4
  %t0 = load ptr, ptr %v121, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  %t2 = getelementptr inbounds i8, ptr %m0, i64 4
  %t3 = load ptr, ptr %v122, align 8
  %t4 = load i32, ptr %t3, align 4
  store i32 %t4, ptr %t2, align 4
  %t5 = getelementptr inbounds i8, ptr %m0, i64 8
  %t6 = load ptr, ptr %v123, align 8
  %t7 = load i32, ptr %t6, align 4
  store i32 %t7, ptr %t5, align 4
  %t8 = call i32 @"lambda.4"(ptr %m0)
  %t9 = load i32, ptr %v17, align 4
  %t10 = add nsw i32 %t8, %t9
  ret i32 %t10
}

define internal i32 @"?run0@n0@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [12 x i8], align 4
  %v15 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v15, ptr align 1 %m0, i64 1, i1 false)
  call void @"lambda.1"(ptr %v15, ptr sret([12 x i8]) align 4 %m1, i32 1, i32 2, i32 3)
  %t0 = call i32 @"lambda.3"(ptr %m1, i32 100)
  ret i32 %t0
}

define internal void @"lambda.6"(ptr %closure, ptr sret([12 x i8]) align 4 %ret, i32 %a0, i32 %a1, i32 %a2) {
L0:
  %m0 = alloca [12 x i8], align 4
  %v121 = alloca i32, align 4
  %v122 = alloca i32, align 4
  %v123 = alloca i32, align 4
  store i32 %a0, ptr %v121, align 4
  store i32 %a1, ptr %v122, align 4
  store i32 %a2, ptr %v123, align 4
  %t0 = load i32, ptr %v121, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i32, ptr %v122, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  %t4 = load i32, ptr %v123, align 4
  store i32 %t4, ptr %t3, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 12, i1 false)
  ret void
}

define internal i32 @"lambda.8"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v121 = alloca ptr, align 8
  %v122 = alloca ptr, align 8
  %v123 = alloca ptr, align 8
  %v217 = alloca i32, align 4
  %v218 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v121, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v122, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c2, ptr %v123, align 8
  store i32 %a0, ptr %v217, align 4
  store i32 %a1, ptr %v218, align 4
  %t0 = load ptr, ptr %v123, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v122, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = load ptr, ptr %v121, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = call i32 @"??$m@HHH@n1@@YAHHHH@Z"(i32 %t5, i32 %t3, i32 %t1)
  %t7 = load i32, ptr %v218, align 4
  %t8 = load i32, ptr %v217, align 4
  %t9 = call i32 @"??$m@HH@n1@@YAHHH@Z"(i32 %t8, i32 %t7)
  %t10 = add nsw i32 %t6, %t9
  ret i32 %t10
}

define internal i8 @"lambda.9"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

define internal i32 @"lambda.11"(ptr %closure, i32 %a0) {
L0:
  %v121 = alloca i32, align 4
  store i32 %a0, ptr %v121, align 4
  %t0 = call i32 @"??$m@$$V@n1@@YAHXZ"()
  %t1 = load i32, ptr %v121, align 4
  %t2 = call i32 @"??$m@H@n1@@YAHH@Z"(i32 %t1)
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define internal i32 @"?run1@n1@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [12 x i8], align 4
  %m2 = alloca [1 x i8], align 1
  %v25 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v25, ptr align 1 %m0, i64 1, i1 false)
  call void @"lambda.6"(ptr %v25, ptr sret([12 x i8]) align 4 %m1, i32 1, i32 2, i32 3)
  %t0 = call i32 @"lambda.8"(ptr %m1, i32 4, i32 5)
  %t1 = call i8 @"lambda.9"(ptr %v25)
  store i8 %t1, ptr %m2, align 1
  %t2 = call i32 @"lambda.11"(ptr %m2, i32 1)
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define internal void @"lambda.15"(ptr %closure, i32 %a0) {
L0:
  %v121 = alloca ptr, align 8
  %v122 = alloca ptr, align 8
  %v123 = alloca ptr, align 8
  %v36 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v121, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v122, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 16
  %r2 = load ptr, ptr %c2, align 8
  store ptr %r2, ptr %v123, align 8
  store i32 %a0, ptr %v36, align 4
  %t0 = load ptr, ptr %v123, align 8
  %t1 = load ptr, ptr %v122, align 8
  %t2 = load ptr, ptr %v121, align 8
  %t3 = call i32 @"??$m@HHH@n2@@YAHAEAH00@Z"(ptr %t2, ptr %t1, ptr %t0)
  ret void
}

define internal i32 @"lambda.13"(ptr %closure, i32 %a0, i32 %a1, i32 %a2) {
L0:
  %m0 = alloca [24 x i8], align 8
  %v121 = alloca i32, align 4
  %v122 = alloca i32, align 4
  %v123 = alloca i32, align 4
  store i32 %a0, ptr %v121, align 4
  store i32 %a1, ptr %v122, align 4
  store i32 %a2, ptr %v123, align 4
  store ptr %v121, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v122, ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 16
  store ptr %v123, ptr %t1, align 8
  call void @"lambda.15"(ptr %m0, i32 0)
  %t2 = load i32, ptr %v123, align 4
  %t3 = add nsw i32 %t2, 0
  %t4 = load i32, ptr %v122, align 4
  %t5 = add nsw i32 %t4, %t3
  %t6 = load i32, ptr %v121, align 4
  %t7 = add nsw i32 %t6, %t5
  ret i32 %t7
}

define internal i32 @"?run2@n2@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v34 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v34, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i32 @"lambda.13"(ptr %v34, i32 1, i32 2, i32 3)
  ret i32 %t0
}

define internal void @"lambda.17"(ptr %closure, ptr sret([12 x i8]) align 4 %ret, i32 %a0, i32 %a1, i32 %a2) {
L0:
  %m0 = alloca [12 x i8], align 4
  %v121 = alloca i32, align 4
  %v122 = alloca i32, align 4
  %v123 = alloca i32, align 4
  store i32 %a0, ptr %v121, align 4
  store i32 %a1, ptr %v122, align 4
  store i32 %a2, ptr %v123, align 4
  %t0 = load i32, ptr %v121, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i32, ptr %v122, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  %t4 = load i32, ptr %v123, align 4
  store i32 %t4, ptr %t3, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 12, i1 false)
  ret void
}

define internal i32 @"lambda.19"(ptr %closure, i32 %a0, i32 %a1, i32 %a2) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v121 = alloca ptr, align 8
  %v122 = alloca ptr, align 8
  %v123 = alloca ptr, align 8
  %v217 = alloca i32, align 4
  %v218 = alloca i32, align 4
  %v219 = alloca i32, align 4
  %v42 = alloca [3 x i32], align 4
  %v43 = alloca i32, align 4
  %v44 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v121, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v122, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c2, ptr %v123, align 8
  store i32 %a0, ptr %v217, align 4
  store i32 %a1, ptr %v218, align 4
  store i32 %a2, ptr %v219, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v42, i8 0, i64 12, i1 false)
  %t0 = load ptr, ptr %v121, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load i32, ptr %v217, align 4
  %t4 = add nsw i32 %t2, %t3
  store i32 %t4, ptr %v42, align 4
  %t5 = getelementptr inbounds i8, ptr %v42, i64 4
  %t6 = load ptr, ptr %v122, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = mul nsw i32 %t7, 10
  %t9 = load i32, ptr %v218, align 4
  %t10 = add nsw i32 %t8, %t9
  store i32 %t10, ptr %t5, align 4
  %t11 = getelementptr inbounds i8, ptr %v42, i64 8
  %t12 = load ptr, ptr %v123, align 8
  %t13 = load i32, ptr %t12, align 4
  %t14 = mul nsw i32 %t13, 10
  %t15 = load i32, ptr %v219, align 4
  %t16 = add nsw i32 %t14, %t15
  store i32 %t16, ptr %t11, align 4
  store i32 0, ptr %v43, align 4
  store ptr %v42, ptr %m0, align 8
  %t17 = getelementptr inbounds i8, ptr %v42, i64 12
  store ptr %t17, ptr %m1, align 8
  br label %L1
L1:
  %t18 = load ptr, ptr %m0, align 8
  %t19 = load ptr, ptr %m1, align 8
  %t20 = icmp ne ptr %t18, %t19
  br i1 %t20, label %L2, label %L4
L2:
  %t21 = load ptr, ptr %m0, align 8
  %t22 = load i32, ptr %t21, align 4
  store i32 %t22, ptr %v44, align 4
  %t23 = load i32, ptr %v43, align 4
  %t24 = mul nsw i32 %t23, 100
  %t25 = load i32, ptr %v44, align 4
  %t26 = add nsw i32 %t24, %t25
  store i32 %t26, ptr %v43, align 4
  br label %L3
L3:
  %t27 = load ptr, ptr %m0, align 8
  %t28 = getelementptr inbounds i8, ptr %t27, i64 4
  store ptr %t28, ptr %m0, align 8
  br label %L1
L4:
  %t29 = load i32, ptr %v43, align 4
  ret i32 %t29
}

define internal i32 @"?run3@n3@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [12 x i8], align 4
  %v39 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v39, ptr align 1 %m0, i64 1, i1 false)
  call void @"lambda.17"(ptr %v39, ptr sret([12 x i8]) align 4 %m1, i32 1, i32 2, i32 3)
  %t0 = call i32 @"lambda.19"(ptr %m1, i32 4, i32 5, i32 6)
  ret i32 %t0
}

define internal void @"lambda.21"(ptr %closure, ptr sret([12 x i8]) align 4 %ret, i32 %a0, i32 %a1, i32 %a2) {
L0:
  %m0 = alloca [12 x i8], align 4
  %v121 = alloca i32, align 4
  %v122 = alloca i32, align 4
  %v123 = alloca i32, align 4
  store i32 %a0, ptr %v121, align 4
  store i32 %a1, ptr %v122, align 4
  store i32 %a2, ptr %v123, align 4
  %t0 = load i32, ptr %v121, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i32, ptr %v122, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  %t4 = load i32, ptr %v123, align 4
  store i32 %t4, ptr %t3, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 12, i1 false)
  ret void
}

define internal i32 @"lambda.23"(ptr %closure, i32 %a0, i32 %a1, i32 %a2) {
L0:
  %v121 = alloca ptr, align 8
  %v122 = alloca ptr, align 8
  %v123 = alloca ptr, align 8
  %v217 = alloca i32, align 4
  %v218 = alloca i32, align 4
  %v219 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v121, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v122, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c2, ptr %v123, align 8
  store i32 %a0, ptr %v217, align 4
  store i32 %a1, ptr %v218, align 4
  store i32 %a2, ptr %v219, align 4
  %t0 = load ptr, ptr %v121, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v217, align 4
  %t3 = mul nsw i32 %t1, %t2
  %t4 = load ptr, ptr %v122, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = load i32, ptr %v218, align 4
  %t7 = mul nsw i32 %t5, %t6
  %t8 = load ptr, ptr %v123, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = load i32, ptr %v219, align 4
  %t11 = mul nsw i32 %t9, %t10
  %t12 = add nsw i32 %t11, 0
  %t13 = add nsw i32 %t7, %t12
  %t14 = add nsw i32 %t3, %t13
  ret i32 %t14
}

define internal i8 @"lambda.24"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

define internal i32 @"lambda.26"(ptr %closure) {
L0:
  ret i32 0
}

define internal i32 @"?run4@n4@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [12 x i8], align 4
  %m2 = alloca [1 x i8], align 1
  %v47 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v47, ptr align 1 %m0, i64 1, i1 false)
  call void @"lambda.21"(ptr %v47, ptr sret([12 x i8]) align 4 %m1, i32 1, i32 2, i32 3)
  %t0 = call i32 @"lambda.23"(ptr %m1, i32 4, i32 5, i32 6)
  %t1 = call i8 @"lambda.24"(ptr %v47)
  store i8 %t1, ptr %m2, align 1
  %t2 = call i32 @"lambda.26"(ptr %m2)
  %t3 = mul nsw i32 %t2, 1000
  %t4 = add nsw i32 %t0, %t3
  ret i32 %t4
}

define internal i8 @"lambda.28"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

define internal i32 @"lambda.30"(ptr %closure) {
L0:
  %t0 = trunc i64 0 to i32
  %t1 = mul nsw i32 %t0, 100
  %t2 = trunc i64 0 to i32
  %t3 = add nsw i32 %t1, %t2
  %t4 = add nsw i32 %t3, 0
  %t5 = add nsw i32 %t4, 0
  ret i32 %t5
}

define internal i32 @"lambda.31"(ptr %closure, i32 %a0) {
L0:
  %v121 = alloca i32, align 4
  store i32 %a0, ptr %v121, align 4
  %t0 = trunc i64 0 to i32
  %t1 = mul nsw i32 %t0, 100
  %t2 = trunc i64 1 to i32
  %t3 = add nsw i32 %t1, %t2
  %t4 = add nsw i32 %t3, 0
  %t5 = load i32, ptr %v121, align 4
  %t6 = add nsw i32 %t5, 0
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define internal void @"lambda.32"(ptr %closure, ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v121 = alloca i32, align 4
  store i32 %a0, ptr %v121, align 4
  %t0 = load i32, ptr %v121, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 4, i1 false)
  ret void
}

define internal i32 @"lambda.34"(ptr %closure) {
L0:
  %v121 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v121, align 8
  %t0 = trunc i64 1 to i32
  %t1 = mul nsw i32 %t0, 100
  %t2 = trunc i64 0 to i32
  %t3 = add nsw i32 %t1, %t2
  %t4 = load ptr, ptr %v121, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, 0
  %t7 = add nsw i32 %t3, %t6
  %t8 = add nsw i32 %t7, 0
  ret i32 %t8
}

define internal i32 @"?run5@n5@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [4 x i8], align 4
  %v52 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v52, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i8 @"lambda.28"(ptr %v52)
  store i8 %t0, ptr %m1, align 1
  %t1 = call i32 @"lambda.30"(ptr %m1)
  %t2 = call i8 @"lambda.28"(ptr %v52)
  store i8 %t2, ptr %m2, align 1
  %t3 = call i32 @"lambda.31"(ptr %m2, i32 7)
  %t4 = mul nsw i32 %t3, 1000
  %t5 = add nsw i32 %t1, %t4
  call void @"lambda.32"(ptr %v52, ptr sret([4 x i8]) align 4 %m3, i32 7)
  %t6 = call i32 @"lambda.34"(ptr %m3)
  %t7 = mul nsw i32 %t6, 1000000
  %t8 = add nsw i32 %t5, %t7
  ret i32 %t8
}

define internal void @"lambda.36"(ptr %closure, ptr sret([8 x i8]) align 4 %ret, i32 %a0, i32 %a1) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v121 = alloca i32, align 4
  %v122 = alloca i32, align 4
  store i32 %a0, ptr %v121, align 4
  store i32 %a1, ptr %v122, align 4
  %t0 = load i32, ptr %v121, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i32, ptr %v122, align 4
  store i32 %t2, ptr %t1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 8, i1 false)
  ret void
}

define internal void @"lambda.38"(ptr %closure, ptr sret([12 x i8]) align 4 %ret, i32 %a0) {
L0:
  %m0 = alloca [12 x i8], align 4
  %v121 = alloca ptr, align 8
  %v122 = alloca ptr, align 8
  %v217 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v121, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v122, align 8
  store i32 %a0, ptr %v217, align 4
  %t0 = load ptr, ptr %v121, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  %t2 = getelementptr inbounds i8, ptr %m0, i64 4
  %t3 = load ptr, ptr %v122, align 8
  %t4 = load i32, ptr %t3, align 4
  store i32 %t4, ptr %t2, align 4
  %t5 = getelementptr inbounds i8, ptr %m0, i64 8
  %t6 = load i32, ptr %v217, align 4
  store i32 %t6, ptr %t5, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 12, i1 false)
  ret void
}

define internal i32 @"lambda.40"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v122 = alloca ptr, align 8
  %v123 = alloca ptr, align 8
  %v121 = alloca ptr, align 8
  %v217 = alloca i32, align 4
  %v218 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v122, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v123, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c2, ptr %v121, align 8
  store i32 %a0, ptr %v217, align 4
  store i32 %a1, ptr %v218, align 4
  %t0 = load ptr, ptr %v122, align 8
  %t1 = load ptr, ptr %v123, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 0
  %t4 = load i32, ptr %t0, align 4
  %t5 = add nsw i32 %t4, %t3
  %t6 = mul nsw i32 %t5, 100
  %t7 = load ptr, ptr %v121, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t8, 0
  %t10 = mul nsw i32 %t9, 10
  %t11 = add nsw i32 %t6, %t10
  %t12 = load i32, ptr %v218, align 4
  %t13 = add nsw i32 %t12, 0
  %t14 = load i32, ptr %v217, align 4
  %t15 = add nsw i32 %t14, %t13
  %t16 = add nsw i32 %t11, %t15
  ret i32 %t16
}

define internal i8 @"lambda.41"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

define internal i8 @"lambda.43"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

define internal i32 @"lambda.45"(ptr %closure) {
L0:
  %t0 = mul nsw i32 0, 100
  %t1 = mul nsw i32 0, 10
  %t2 = add nsw i32 %t0, %t1
  %t3 = add nsw i32 %t2, 0
  ret i32 %t3
}

define internal void @"lambda.46"(ptr %closure, ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v121 = alloca i32, align 4
  store i32 %a0, ptr %v121, align 4
  %t0 = load i32, ptr %v121, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 4, i1 false)
  ret void
}

define internal void @"lambda.48"(ptr %closure, ptr sret([4 x i8]) align 4 %ret) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v121 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v121, align 8
  %t0 = load ptr, ptr %v121, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 4, i1 false)
  ret void
}

define internal i32 @"lambda.50"(ptr %closure, i32 %a0) {
L0:
  %v121 = alloca ptr, align 8
  %v217 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v121, align 8
  store i32 %a0, ptr %v217, align 4
  %t0 = load ptr, ptr %v121, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 0
  %t3 = mul nsw i32 %t2, 100
  %t4 = mul nsw i32 0, 10
  %t5 = add nsw i32 %t3, %t4
  %t6 = load i32, ptr %v217, align 4
  %t7 = add nsw i32 %t6, 0
  %t8 = add nsw i32 %t5, %t7
  ret i32 %t8
}

define internal i32 @"?run6@n6@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [12 x i8], align 4
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [4 x i8], align 4
  %v57 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v57, ptr align 1 %m0, i64 1, i1 false)
  call void @"lambda.36"(ptr %v57, ptr sret([8 x i8]) align 4 %m1, i32 1, i32 2)
  call void @"lambda.38"(ptr %m1, ptr sret([12 x i8]) align 4 %m2, i32 3)
  %t0 = call i32 @"lambda.40"(ptr %m2, i32 4, i32 5)
  %t1 = call i8 @"lambda.41"(ptr %v57)
  store i8 %t1, ptr %m3, align 1
  %t2 = call i8 @"lambda.43"(ptr %m3)
  store i8 %t2, ptr %m4, align 1
  %t3 = call i32 @"lambda.45"(ptr %m4)
  %t4 = add nsw i32 %t0, %t3
  call void @"lambda.46"(ptr %v57, ptr sret([4 x i8]) align 4 %m5, i32 1)
  call void @"lambda.48"(ptr %m5, ptr sret([4 x i8]) align 4 %m6)
  %t5 = call i32 @"lambda.50"(ptr %m6, i32 2)
  %t6 = mul nsw i32 %t5, 1000
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define internal i8 @"lambda.52"(ptr %closure, i32 %a0, double %a1, i8 %a2) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v121 = alloca i32, align 4
  %v122 = alloca double, align 8
  %v123 = alloca i8, align 1
  store i32 %a0, ptr %v121, align 4
  store double %a1, ptr %v122, align 8
  store i8 %a2, ptr %v123, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

define internal i32 @"lambda.54"(ptr %closure, i64 %a0) {
L0:
  %v121 = alloca i64, align 8
  store i64 %a0, ptr %v121, align 8
  %t0 = sext i32 0 to i64
  %t1 = add i64 1, %t0
  %t2 = add i64 8, %t1
  %t3 = add i64 4, %t2
  %t4 = trunc i64 %t3 to i32
  %t5 = mul nsw i32 %t4, 100
  %t6 = sext i32 0 to i64
  %t7 = add i64 8, %t6
  %t8 = trunc i64 %t7 to i32
  %t9 = add nsw i32 %t5, %t8
  ret i32 %t9
}

define internal i32 @"?run7@n7@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v63 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v63, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i8 @"lambda.52"(ptr %v63, i32 1, double 0x4000000000000000, i8 99)
  store i8 %t0, ptr %m1, align 1
  %t1 = call i32 @"lambda.54"(ptr %m1, i64 1)
  ret i32 %t1
}

define internal i8 @"lambda.56"(ptr %closure, i32 %a0, double %a1, i8 %a2) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v121 = alloca i32, align 4
  %v122 = alloca double, align 8
  %v123 = alloca i8, align 1
  store i32 %a0, ptr %v121, align 4
  store double %a1, ptr %v122, align 8
  store i8 %a2, ptr %v123, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

define internal i32 @"lambda.58"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v121 = alloca i32, align 4
  %v122 = alloca i32, align 4
  store i32 %a0, ptr %v121, align 4
  store i32 %a1, ptr %v122, align 4
  %t0 = sext i32 0 to i64
  %t1 = add i64 1, %t0
  %t2 = add i64 8, %t1
  %t3 = add i64 4, %t2
  %t4 = trunc i64 %t3 to i32
  %t5 = trunc i64 2 to i32
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define internal i32 @"?run8@n8@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v68 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v68, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i8 @"lambda.56"(ptr %v68, i32 1, double 0x4000000000000000, i8 99)
  store i8 %t0, ptr %m1, align 1
  %t1 = call i32 @"lambda.58"(ptr %m1, i32 1, i32 2)
  ret i32 %t1
}

define internal void @"lambda.60"(ptr %closure, ptr sret([16 x i8]) align 8 %ret, ptr %a0, ptr %a1) {
L0:
  %m0 = alloca [16 x i8], align 8
  %v121 = alloca ptr, align 8
  %v122 = alloca ptr, align 8
  store ptr %a0, ptr %v121, align 8
  store ptr %a1, ptr %v122, align 8
  %t0 = load ptr, ptr %v121, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = load ptr, ptr %v122, align 8
  store ptr %t2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %m0, i64 16, i1 false)
  ret void
}

define internal void @"lambda.62"(ptr %closure, ptr sret([24 x i8]) align 8 %ret, ptr %a0) {
L0:
  %m0 = alloca [24 x i8], align 8
  %v121 = alloca ptr, align 8
  %v122 = alloca ptr, align 8
  %v217 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v121, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v122, align 8
  store ptr %a0, ptr %v217, align 8
  %t0 = load ptr, ptr %v121, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = load ptr, ptr %v122, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 16
  %t4 = load ptr, ptr %v217, align 8
  store ptr %t4, ptr %t3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %m0, i64 24, i1 false)
  ret void
}

define internal void @"lambda.64"(ptr %closure, ptr %a0) {
L0:
  %v122 = alloca ptr, align 8
  %v123 = alloca ptr, align 8
  %v121 = alloca ptr, align 8
  %v217 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v122, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v123, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 16
  %r2 = load ptr, ptr %c2, align 8
  store ptr %r2, ptr %v121, align 8
  store ptr %a0, ptr %v217, align 8
  %t0 = load ptr, ptr %v122, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v123, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr %t3, align 4
  %t6 = load ptr, ptr %v121, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t7, 2
  store i32 %t8, ptr %t6, align 4
  %t9 = load ptr, ptr %v217, align 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t10, 3
  store i32 %t11, ptr %t9, align 4
  ret void
}

define internal i32 @"?run9@n9@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [24 x i8], align 8
  %v73 = alloca [1 x i8], align 1
  %v77 = alloca i32, align 4
  %v78 = alloca i32, align 4
  %v79 = alloca i32, align 4
  %v80 = alloca i32, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v73, ptr align 1 %m0, i64 1, i1 false)
  store i32 0, ptr %v77, align 4
  store i32 0, ptr %v78, align 4
  store i32 0, ptr %v79, align 4
  store i32 0, ptr %v80, align 4
  call void @"lambda.60"(ptr %v73, ptr sret([16 x i8]) align 8 %m1, ptr %v77, ptr %v78)
  call void @"lambda.62"(ptr %m1, ptr sret([24 x i8]) align 8 %m2, ptr %v79)
  call void @"lambda.64"(ptr %m2, ptr %v80)
  %t0 = load i32, ptr %v77, align 4
  %t1 = mul nsw i32 %t0, 1000
  %t2 = load i32, ptr %v78, align 4
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i32, ptr %v79, align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  %t8 = load i32, ptr %v80, align 4
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

define internal void @"lambda.66"(ptr %closure, ptr sret([16 x i8]) align 8 %ret, ptr %a0, ptr %a1) {
L0:
  %m0 = alloca [16 x i8], align 8
  %v121 = alloca ptr, align 8
  %v122 = alloca ptr, align 8
  store ptr %a0, ptr %v121, align 8
  store ptr %a1, ptr %v122, align 8
  %t0 = load ptr, ptr %v121, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = load ptr, ptr %v122, align 8
  store ptr %t2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %m0, i64 16, i1 false)
  ret void
}

define internal i32 @"lambda.68"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v121 = alloca ptr, align 8
  %v122 = alloca ptr, align 8
  %v217 = alloca i32, align 4
  %v218 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v121, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v122, align 8
  store i32 %a0, ptr %v217, align 4
  store i32 %a1, ptr %v218, align 4
  %t0 = load ptr, ptr %v121, align 8
  call void @"?m@n10@@YAXAEAH@Z"(ptr %t0)
  %t1 = load ptr, ptr %v122, align 8
  call void @"?m@n10@@YAXAEAH@Z"(ptr %t1)
  %t2 = load ptr, ptr %v121, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = load i32, ptr %v217, align 4
  %t5 = mul nsw i32 %t3, %t4
  %t6 = add nsw i32 0, %t5
  %t7 = load ptr, ptr %v122, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = load i32, ptr %v218, align 4
  %t10 = mul nsw i32 %t8, %t9
  %t11 = add nsw i32 %t6, %t10
  ret i32 %t11
}

define internal i32 @"?run10@n10@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [16 x i8], align 8
  %v85 = alloca [1 x i8], align 1
  %v88 = alloca i32, align 4
  %v89 = alloca i32, align 4
  %v90 = alloca i32, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v85, ptr align 1 %m0, i64 1, i1 false)
  store i32 1, ptr %v88, align 4
  store i32 2, ptr %v89, align 4
  call void @"lambda.66"(ptr %v85, ptr sret([16 x i8]) align 8 %m1, ptr %v88, ptr %v89)
  %t0 = call i32 @"lambda.68"(ptr %m1, i32 3, i32 4)
  store i32 %t0, ptr %v90, align 4
  %t1 = load i32, ptr %v90, align 4
  %t2 = mul nsw i32 %t1, 10000
  %t3 = load i32, ptr %v88, align 4
  %t4 = mul nsw i32 %t3, 100
  %t5 = add nsw i32 %t2, %t4
  %t6 = load i32, ptr %v89, align 4
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

define internal i32 @"?run11@n11@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$g@HHH@n11@@YAHHHH@Z"(i32 1, i32 2, i32 3)
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"??$g@H@n11@@YAHH@Z"(i32 5)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i8 @"lambda.70"(ptr %closure, i32 %a0, i32 %a1, i32 %a2) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v121 = alloca i32, align 4
  %v122 = alloca i32, align 4
  %v123 = alloca i32, align 4
  store i32 %a0, ptr %v121, align 4
  store i32 %a1, ptr %v122, align 4
  store i32 %a2, ptr %v123, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

define internal i8 @"lambda.72"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v121 = alloca i32, align 4
  %v122 = alloca i32, align 4
  store i32 %a0, ptr %v121, align 4
  store i32 %a1, ptr %v122, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

define internal i32 @"lambda.74"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v121 = alloca i32, align 4
  %v122 = alloca i32, align 4
  %v108 = alloca [2 x i32], align 4
  %v109 = alloca i32, align 4
  %v110 = alloca i32, align 4
  store i32 %a0, ptr %v121, align 4
  store i32 %a1, ptr %v122, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v108, i8 0, i64 8, i1 false)
  %t0 = load i32, ptr %v121, align 4
  %t1 = trunc i64 3 to i32
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = trunc i64 2 to i32
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  store i32 %t6, ptr %v108, align 4
  %t7 = getelementptr inbounds i8, ptr %v108, i64 4
  %t8 = load i32, ptr %v122, align 4
  %t9 = trunc i64 3 to i32
  %t10 = mul nsw i32 %t9, 10
  %t11 = add nsw i32 %t8, %t10
  %t12 = trunc i64 2 to i32
  %t13 = mul nsw i32 %t12, 100
  %t14 = add nsw i32 %t11, %t13
  store i32 %t14, ptr %t7, align 4
  store i32 0, ptr %v109, align 4
  store ptr %v108, ptr %m0, align 8
  %t15 = getelementptr inbounds i8, ptr %v108, i64 8
  store ptr %t15, ptr %m1, align 8
  br label %L1
L1:
  %t16 = load ptr, ptr %m0, align 8
  %t17 = load ptr, ptr %m1, align 8
  %t18 = icmp ne ptr %t16, %t17
  br i1 %t18, label %L2, label %L4
L2:
  %t19 = load ptr, ptr %m0, align 8
  %t20 = load i32, ptr %t19, align 4
  store i32 %t20, ptr %v110, align 4
  %t21 = load i32, ptr %v109, align 4
  %t22 = mul nsw i32 %t21, 3
  %t23 = load i32, ptr %v110, align 4
  %t24 = add nsw i32 %t22, %t23
  store i32 %t24, ptr %v109, align 4
  br label %L3
L3:
  %t25 = load ptr, ptr %m0, align 8
  %t26 = getelementptr inbounds i8, ptr %t25, i64 4
  store ptr %t26, ptr %m0, align 8
  br label %L1
L4:
  %t27 = load i32, ptr %v109, align 4
  ret i32 %t27
}

define internal i8 @"lambda.75"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

define internal i8 @"lambda.77"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v121 = alloca i32, align 4
  store i32 %a0, ptr %v121, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

define internal i32 @"lambda.79"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v121 = alloca i32, align 4
  %v108 = alloca [1 x i32], align 4
  %v109 = alloca i32, align 4
  %v110 = alloca i32, align 4
  store i32 %a0, ptr %v121, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v108, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v121, align 4
  %t1 = trunc i64 0 to i32
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = trunc i64 1 to i32
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  store i32 %t6, ptr %v108, align 4
  store i32 0, ptr %v109, align 4
  store ptr %v108, ptr %m0, align 8
  %t7 = getelementptr inbounds i8, ptr %v108, i64 4
  store ptr %t7, ptr %m1, align 8
  br label %L1
L1:
  %t8 = load ptr, ptr %m0, align 8
  %t9 = load ptr, ptr %m1, align 8
  %t10 = icmp ne ptr %t8, %t9
  br i1 %t10, label %L2, label %L4
L2:
  %t11 = load ptr, ptr %m0, align 8
  %t12 = load i32, ptr %t11, align 4
  store i32 %t12, ptr %v110, align 4
  %t13 = load i32, ptr %v109, align 4
  %t14 = mul nsw i32 %t13, 3
  %t15 = load i32, ptr %v110, align 4
  %t16 = add nsw i32 %t14, %t15
  store i32 %t16, ptr %v109, align 4
  br label %L3
L3:
  %t17 = load ptr, ptr %m0, align 8
  %t18 = getelementptr inbounds i8, ptr %t17, i64 4
  store ptr %t18, ptr %m0, align 8
  br label %L1
L4:
  %t19 = load i32, ptr %v109, align 4
  ret i32 %t19
}

define internal i32 @"?run12@n12@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %v104 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v104, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i8 @"lambda.70"(ptr %v104, i32 1, i32 2, i32 3)
  store i8 %t0, ptr %m1, align 1
  %t1 = call i8 @"lambda.72"(ptr %m1, i32 1, i32 2)
  store i8 %t1, ptr %m2, align 1
  %t2 = call i32 @"lambda.74"(ptr %m2, i32 5, i32 6)
  %t3 = call i8 @"lambda.75"(ptr %v104)
  store i8 %t3, ptr %m3, align 1
  %t4 = call i8 @"lambda.77"(ptr %m3, i32 1)
  store i8 %t4, ptr %m4, align 1
  %t5 = call i32 @"lambda.79"(ptr %m4, i32 4)
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

define internal i8 @"lambda.83"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v121 = alloca i32, align 4
  store i32 %a0, ptr %v121, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

define internal i8 @"lambda.84"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v121 = alloca i32, align 4
  %v122 = alloca i32, align 4
  store i32 %a0, ptr %v121, align 4
  store i32 %a1, ptr %v122, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

define internal i32 @"lambda.85"(ptr %closure, i32 %a0) {
L0:
  %v121 = alloca i32, align 4
  store i32 %a0, ptr %v121, align 4
  %t0 = load i32, ptr @"static.116.0", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"static.116.0", align 4
  %t2 = load i32, ptr @"static.116.0", align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = trunc i64 1 to i32
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define internal i32 @"lambda.86"(ptr %closure, i32 %a0) {
L0:
  %v121 = alloca i32, align 4
  store i32 %a0, ptr %v121, align 4
  %t0 = load i32, ptr @"static.116.1", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"static.116.1", align 4
  %t2 = load i32, ptr @"static.116.1", align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = trunc i64 2 to i32
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define internal i32 @"?run13@n13@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v113 = alloca [1 x i8], align 1
  %v117 = alloca [1 x i8], align 1
  %v118 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v113, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i8 @"lambda.83"(ptr %v113, i32 1)
  store i8 %t0, ptr %m1, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v117, ptr align 1 %m1, i64 1, i1 false)
  %t1 = call i8 @"lambda.84"(ptr %v113, i32 1, i32 2)
  store i8 %t1, ptr %m2, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v118, ptr align 1 %m2, i64 1, i1 false)
  %t2 = call i32 @"lambda.85"(ptr %v117, i32 1)
  %t3 = mul nsw i32 %t2, 10000
  %t4 = call i32 @"lambda.86"(ptr %v118, i32 1)
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"lambda.85"(ptr %v117, i32 1)
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

define internal i32 @"??$m@HHH@n1@@YAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) {
L0:
  %v121 = alloca i32, align 4
  %v122 = alloca i32, align 4
  %v123 = alloca i32, align 4
  store i32 %a0, ptr %v121, align 4
  store i32 %a1, ptr %v122, align 4
  store i32 %a2, ptr %v123, align 4
  %t0 = load i32, ptr %v121, align 4
  %t1 = add nsw i32 0, %t0
  %t2 = load i32, ptr %v122, align 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = load i32, ptr %v123, align 4
  %t5 = add nsw i32 %t3, %t4
  %t6 = mul nsw i32 %t5, 3
  ret i32 %t6
}

define internal i32 @"??$m@HH@n1@@YAHHH@Z"(i32 %a0, i32 %a1) {
L0:
  %v121 = alloca i32, align 4
  %v122 = alloca i32, align 4
  store i32 %a0, ptr %v121, align 4
  store i32 %a1, ptr %v122, align 4
  %t0 = load i32, ptr %v121, align 4
  %t1 = add nsw i32 0, %t0
  %t2 = load i32, ptr %v122, align 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = mul nsw i32 %t3, 3
  ret i32 %t4
}

define internal i32 @"??$m@$$V@n1@@YAHXZ"() {
L0:
  %t0 = mul nsw i32 0, 3
  ret i32 %t0
}

define internal i32 @"??$m@H@n1@@YAHH@Z"(i32 %a0) {
L0:
  %v121 = alloca i32, align 4
  store i32 %a0, ptr %v121, align 4
  %t0 = load i32, ptr %v121, align 4
  %t1 = add nsw i32 0, %t0
  %t2 = mul nsw i32 %t1, 3
  ret i32 %t2
}

define internal i32 @"??$m@HHH@n2@@YAHAEAH00@Z"(ptr %a0, ptr %a1, ptr %a2) {
L0:
  %v121 = alloca ptr, align 8
  %v122 = alloca ptr, align 8
  %v123 = alloca ptr, align 8
  store ptr %a0, ptr %v121, align 8
  store ptr %a1, ptr %v122, align 8
  store ptr %a2, ptr %v123, align 8
  %t0 = load ptr, ptr %v121, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v122, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr %t3, align 4
  %t6 = load ptr, ptr %v123, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t7, 1
  store i32 %t8, ptr %t6, align 4
  ret i32 0
}

define internal i32 @"lambda.88"(ptr %closure, i32 %a0, i32 %a1, i32 %a2) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v121 = alloca i32, align 4
  %v122 = alloca i32, align 4
  %v123 = alloca i32, align 4
  %v98 = alloca [3 x i32], align 4
  %v99 = alloca i32, align 4
  %v100 = alloca i32, align 4
  store i32 %a0, ptr %v121, align 4
  store i32 %a1, ptr %v122, align 4
  store i32 %a2, ptr %v123, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v98, i8 0, i64 12, i1 false)
  %t0 = load i32, ptr %v121, align 4
  %t1 = trunc i64 3 to i32
  %t2 = add nsw i32 %t0, %t1
  store i32 %t2, ptr %v98, align 4
  %t3 = getelementptr inbounds i8, ptr %v98, i64 4
  %t4 = load i32, ptr %v122, align 4
  %t5 = trunc i64 3 to i32
  %t6 = add nsw i32 %t4, %t5
  store i32 %t6, ptr %t3, align 4
  %t7 = getelementptr inbounds i8, ptr %v98, i64 8
  %t8 = load i32, ptr %v123, align 4
  %t9 = trunc i64 3 to i32
  %t10 = add nsw i32 %t8, %t9
  store i32 %t10, ptr %t7, align 4
  store i32 0, ptr %v99, align 4
  store ptr %v98, ptr %m0, align 8
  %t11 = getelementptr inbounds i8, ptr %v98, i64 12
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
  store i32 %t16, ptr %v100, align 4
  %t17 = load i32, ptr %v99, align 4
  %t18 = mul nsw i32 %t17, 10
  %t19 = load i32, ptr %v100, align 4
  %t20 = add nsw i32 %t18, %t19
  store i32 %t20, ptr %v99, align 4
  br label %L3
L3:
  %t21 = load ptr, ptr %m0, align 8
  %t22 = getelementptr inbounds i8, ptr %t21, i64 4
  store ptr %t22, ptr %m0, align 8
  br label %L1
L4:
  %t23 = load i32, ptr %v99, align 4
  ret i32 %t23
}

define internal i32 @"lambda.89"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v121 = alloca i32, align 4
  %v98 = alloca [1 x i32], align 4
  %v99 = alloca i32, align 4
  %v100 = alloca i32, align 4
  store i32 %a0, ptr %v121, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v98, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v121, align 4
  %t1 = trunc i64 3 to i32
  %t2 = add nsw i32 %t0, %t1
  store i32 %t2, ptr %v98, align 4
  store i32 0, ptr %v99, align 4
  store ptr %v98, ptr %m0, align 8
  %t3 = getelementptr inbounds i8, ptr %v98, i64 4
  store ptr %t3, ptr %m1, align 8
  br label %L1
L1:
  %t4 = load ptr, ptr %m0, align 8
  %t5 = load ptr, ptr %m1, align 8
  %t6 = icmp ne ptr %t4, %t5
  br i1 %t6, label %L2, label %L4
L2:
  %t7 = load ptr, ptr %m0, align 8
  %t8 = load i32, ptr %t7, align 4
  store i32 %t8, ptr %v100, align 4
  %t9 = load i32, ptr %v99, align 4
  %t10 = mul nsw i32 %t9, 10
  %t11 = load i32, ptr %v100, align 4
  %t12 = add nsw i32 %t10, %t11
  store i32 %t12, ptr %v99, align 4
  br label %L3
L3:
  %t13 = load ptr, ptr %m0, align 8
  %t14 = getelementptr inbounds i8, ptr %t13, i64 4
  store ptr %t14, ptr %m0, align 8
  br label %L1
L4:
  %t15 = load i32, ptr %v99, align 4
  ret i32 %t15
}

define internal i32 @"??$g@HHH@n11@@YAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v121 = alloca i32, align 4
  %v122 = alloca i32, align 4
  %v123 = alloca i32, align 4
  %v96 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v121, align 4
  store i32 %a1, ptr %v122, align 4
  store i32 %a2, ptr %v123, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v96, ptr align 1 %m0, i64 1, i1 false)
  %t0 = load i32, ptr %v123, align 4
  %t1 = load i32, ptr %v122, align 4
  %t2 = load i32, ptr %v121, align 4
  %t3 = call i32 @"lambda.88"(ptr %v96, i32 %t2, i32 %t1, i32 %t0)
  %t4 = call i32 @"lambda.89"(ptr %v96, i32 1)
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define internal i32 @"lambda.91"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v121 = alloca i32, align 4
  %v98 = alloca [1 x i32], align 4
  %v99 = alloca i32, align 4
  %v100 = alloca i32, align 4
  store i32 %a0, ptr %v121, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v98, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v121, align 4
  %t1 = trunc i64 1 to i32
  %t2 = add nsw i32 %t0, %t1
  store i32 %t2, ptr %v98, align 4
  store i32 0, ptr %v99, align 4
  store ptr %v98, ptr %m0, align 8
  %t3 = getelementptr inbounds i8, ptr %v98, i64 4
  store ptr %t3, ptr %m1, align 8
  br label %L1
L1:
  %t4 = load ptr, ptr %m0, align 8
  %t5 = load ptr, ptr %m1, align 8
  %t6 = icmp ne ptr %t4, %t5
  br i1 %t6, label %L2, label %L4
L2:
  %t7 = load ptr, ptr %m0, align 8
  %t8 = load i32, ptr %t7, align 4
  store i32 %t8, ptr %v100, align 4
  %t9 = load i32, ptr %v99, align 4
  %t10 = mul nsw i32 %t9, 10
  %t11 = load i32, ptr %v100, align 4
  %t12 = add nsw i32 %t10, %t11
  store i32 %t12, ptr %v99, align 4
  br label %L3
L3:
  %t13 = load ptr, ptr %m0, align 8
  %t14 = getelementptr inbounds i8, ptr %t13, i64 4
  store ptr %t14, ptr %m0, align 8
  br label %L1
L4:
  %t15 = load i32, ptr %v99, align 4
  ret i32 %t15
}

define internal i32 @"??$g@H@n11@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v121 = alloca i32, align 4
  %v96 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v121, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v96, ptr align 1 %m0, i64 1, i1 false)
  %t0 = load i32, ptr %v121, align 4
  %t1 = call i32 @"lambda.91"(ptr %v96, i32 %t0)
  %t2 = call i32 @"lambda.91"(ptr %v96, i32 1)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

@.str.0 = private unnamed_addr constant [4 x i8] c"%d\0A\00", align 1

@.str.1 = private unnamed_addr constant [4 x i8] c"%d\0A\00", align 1

@.str.2 = private unnamed_addr constant [4 x i8] c"%d\0A\00", align 1

@.str.3 = private unnamed_addr constant [4 x i8] c"%d\0A\00", align 1

@.str.4 = private unnamed_addr constant [4 x i8] c"%d\0A\00", align 1

@.str.5 = private unnamed_addr constant [4 x i8] c"%d\0A\00", align 1

@.str.6 = private unnamed_addr constant [4 x i8] c"%d\0A\00", align 1

@.str.7 = private unnamed_addr constant [4 x i8] c"%d\0A\00", align 1

@.str.8 = private unnamed_addr constant [4 x i8] c"%d\0A\00", align 1

@.str.9 = private unnamed_addr constant [4 x i8] c"%d\0A\00", align 1

@.str.10 = private unnamed_addr constant [4 x i8] c"%d\0A\00", align 1

@.str.11 = private unnamed_addr constant [4 x i8] c"%d\0A\00", align 1

@.str.12 = private unnamed_addr constant [4 x i8] c"%d\0A\00", align 1

@.str.13 = private unnamed_addr constant [4 x i8] c"%d\0A\00", align 1

@"static.116.0" = internal global i32 0, align 4

@"static.116.1" = internal global i32 0, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

declare dso_local i32 @"printf"(ptr, ...)

