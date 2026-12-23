target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?g@n0@@YAHAEAY0A@$$CBH@Z"(ptr %a0) {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

define dso_local i32 @"?h@n0@@YAHAEAY0A@HH@Z"(ptr %a0, i32 %a1) {
L0:
  %v14 = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %a0, ptr %v14, align 8
  store i32 %a1, ptr %v15, align 4
  ret i32 1
}

define dso_local i32 @"?h@n0@@YAHAEAY02$$CBHH@Z"(ptr %a0, i32 %a1) {
L0:
  %v17 = alloca ptr, align 8
  %v18 = alloca i32, align 4
  store ptr %a0, ptr %v17, align 8
  store i32 %a1, ptr %v18, align 4
  ret i32 2
}

define dso_local i32 @"?i@n0@@YAH$$QEAY0A@H@Z"(ptr %a0) {
L0:
  %v20 = alloca ptr, align 8
  store ptr %a0, ptr %v20, align 8
  ret i32 1
}

define dso_local i32 @"?i@n0@@YAHAEAY0A@$$CBH@Z"(ptr %a0) {
L0:
  %v22 = alloca ptr, align 8
  store ptr %a0, ptr %v22, align 8
  ret i32 2
}

define dso_local i32 @"?j@n0@@YAHPEAY0A@H@Z"(ptr %a0) {
L0:
  %v24 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  ret i32 1
}

define dso_local i32 @"?j@n0@@YAHPEAY02H@Z"(ptr %a0) {
L0:
  %v26 = alloca ptr, align 8
  store ptr %a0, ptr %v26, align 8
  ret i32 2
}

define dso_local i32 @"?k@n0@@YAHAEAY0A@$$CBH@Z"(ptr %a0) {
L0:
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  ret i32 1
}

define dso_local i32 @"?k@n0@@YAHAEAY0A@H@Z"(ptr %a0) {
L0:
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v30, align 8
  ret i32 2
}

define dso_local i32 @"?l@n0@@YAHPEAH@Z"(ptr %a0) {
L0:
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v32, align 8
  ret i32 1
}

define dso_local i32 @"?l@n0@@YAHAEAY0A@$$CBH@Z"(ptr %a0) {
L0:
  %v34 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  ret i32 2
}

define dso_local i32 @"?m@n0@@YAHAEAY0A@H@Z"(ptr %a0) {
L0:
  %v36 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  ret i32 1
}

define dso_local i32 @"?m@n0@@YAHZZ"(...) {
L0:
  ret i32 2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v60 = alloca i32, align 4
  store i32 7, ptr %v60, align 4
  %t0 = call i32 @"?t1@n0@@YAHXZ"()
  %t1 = load i32, ptr %v60, align 4
  %t2 = call i32 @"?add@@YAIIH@Z"(i32 %t1, i32 %t0)
  store i32 %t2, ptr %v60, align 4
  %t3 = call i32 @"?t3@n0@@YAHXZ"()
  %t4 = load i32, ptr %v60, align 4
  %t5 = call i32 @"?add@@YAIIH@Z"(i32 %t4, i32 %t3)
  store i32 %t5, ptr %v60, align 4
  %t6 = call i32 @"?t4@n0@@YAHXZ"()
  %t7 = load i32, ptr %v60, align 4
  %t8 = call i32 @"?add@@YAIIH@Z"(i32 %t7, i32 %t6)
  store i32 %t8, ptr %v60, align 4
  %t9 = call i32 @"?t5@n0@@YAHXZ"()
  %t10 = load i32, ptr %v60, align 4
  %t11 = call i32 @"?add@@YAIIH@Z"(i32 %t10, i32 %t9)
  store i32 %t11, ptr %v60, align 4
  %t12 = call i32 @"?t7@n0@@YAHXZ"()
  %t13 = load i32, ptr %v60, align 4
  %t14 = call i32 @"?add@@YAIIH@Z"(i32 %t13, i32 %t12)
  store i32 %t14, ptr %v60, align 4
  %t15 = call i32 @"?t8@n0@@YAHXZ"()
  %t16 = load i32, ptr %v60, align 4
  %t17 = call i32 @"?add@@YAIIH@Z"(i32 %t16, i32 %t15)
  store i32 %t17, ptr %v60, align 4
  %t18 = call i32 @"?t9@n0@@YAHXZ"()
  %t19 = load i32, ptr %v60, align 4
  %t20 = call i32 @"?add@@YAIIH@Z"(i32 %t19, i32 %t18)
  store i32 %t20, ptr %v60, align 4
  %t21 = load i32, ptr %v60, align 4
  %t22 = and i32 %t21, 2147483647
  ret i32 %t22
}

define internal i32 @"?t1@n0@@YAHXZ"() {
L0:
  %v41 = alloca [3 x i32], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v41, i8 0, i64 12, i1 false)
  store i32 4, ptr %v41, align 4
  %t0 = getelementptr inbounds i8, ptr %v41, i64 4
  store i32 5, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v41, i64 8
  store i32 6, ptr %t1, align 4
  %t2 = call i32 @"?g@n0@@YAHAEAY0A@$$CBH@Z"(ptr %v41)
  ret i32 %t2
}

define internal i32 @"?add@@YAIIH@Z"(i32 %a0, i32 %a1) {
L0:
  %v56 = alloca i32, align 4
  %v57 = alloca i32, align 4
  store i32 %a0, ptr %v56, align 4
  store i32 %a1, ptr %v57, align 4
  %t0 = load i32, ptr %v56, align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v57, align 4
  %t3 = add i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?t3@n0@@YAHXZ"() {
L0:
  %m0 = alloca [12 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 12, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = call i32 @"?i@n0@@YAH$$QEAY0A@H@Z"(ptr %m0)
  ret i32 %t2
}

define internal i32 @"?t4@n0@@YAHXZ"() {
L0:
  %v44 = alloca [3 x i32], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v44, i8 0, i64 12, i1 false)
  %t0 = call i32 @"?j@n0@@YAHPEAY02H@Z"(ptr %v44)
  ret i32 %t0
}

define internal i32 @"?t5@n0@@YAHXZ"() {
L0:
  %v46 = alloca [3 x i32], align 4
  %v47 = alloca [2 x i32], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v46, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v47, i8 0, i64 8, i1 false)
  %t0 = call i32 @"?k@n0@@YAHAEAY0A@H@Z"(ptr %v46)
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"?k@n0@@YAHAEAY0A@$$CBH@Z"(ptr %v47)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?t7@n0@@YAHXZ"() {
L0:
  %v49 = alloca [3 x i32], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v49, i8 0, i64 12, i1 false)
  %t0 = call i32 @"?m@n0@@YAHAEAY0A@H@Z"(ptr %v49)
  ret i32 %t0
}

define internal i32 @"?t8@n0@@YAHXZ"() {
L0:
  %v51 = alloca [3 x i32], align 4
  %v52 = alloca ptr, align 8
  %v53 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v51, i8 0, i64 12, i1 false)
  store i32 7, ptr %v51, align 4
  %t0 = getelementptr inbounds i8, ptr %v51, i64 4
  store i32 8, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v51, i64 8
  store i32 9, ptr %t1, align 4
  store ptr %v51, ptr %v52, align 8
  store ptr %v51, ptr %v53, align 8
  %t2 = load ptr, ptr %v52, align 8
  %t3 = sext i32 1 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %t2, i64 %t4
  %t6 = load i32, ptr %t5, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = load ptr, ptr %v53, align 8
  %t9 = sext i32 2 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %t8, i64 %t10
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t7, %t12
  ret i32 %t13
}

define internal i32 @"?t9@n0@@YAHXZ"() {
L0:
  %v55 = alloca [3 x i32], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v55, i8 0, i64 12, i1 false)
  %t0 = call i32 @"?i@n0@@YAHAEAY0A@$$CBH@Z"(ptr %v55)
  ret i32 %t0
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

