target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.3"(ptr %closure, i32 %a0) {
L0:
  %v40 = alloca ptr, align 8
  %v50 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v40, align 8
  store i32 %a0, ptr %v50, align 4
  ret i32 256
}

define internal i32 @"lambda.1"(ptr %closure, i16 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v39 = alloca [2 x i8], align 1
  %v40 = alloca [2 x i8], align 1
  %v41 = alloca i64, align 8
  %v42 = alloca i32, align 4
  %v43 = alloca [2 x i8], align 1
  %v44 = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  %v46 = alloca [2 x i8], align 1
  %v47 = alloca ptr, align 8
  %v48 = alloca ptr, align 8
  %v49 = alloca [8 x i8], align 8
  store i16 %a0, ptr %v39, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v40, ptr align 1 %v39, i64 2, i1 false)
  store i64 2, ptr %v41, align 8
  store i32 0, ptr %v42, align 4
  %t0 = load i32, ptr %v42, align 4
  %t1 = add nsw i32 %t0, 2
  store i32 %t1, ptr %v42, align 4
  %t2 = load i32, ptr %v42, align 4
  %t3 = add nsw i32 %t2, 8
  store i32 %t3, ptr %v42, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v43, ptr align 1 %v39, i64 2, i1 false)
  store ptr %v43, ptr %v44, align 8
  %t4 = getelementptr inbounds i8, ptr %v43, i64 1
  store ptr %t4, ptr %v45, align 8
  %t5 = load i32, ptr %v42, align 4
  %t6 = add nsw i32 %t5, 32
  store i32 %t6, ptr %v42, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v46, ptr align 1 %v39, i64 2, i1 false)
  store ptr %v46, ptr %v47, align 8
  %t7 = getelementptr inbounds i8, ptr %v46, i64 1
  store ptr %t7, ptr %v48, align 8
  store ptr %v40, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v49, ptr align 8 %m0, i64 8, i1 false)
  %t8 = trunc i64 2 to i32
  switch i32 %t8, label %L3 [
    i32 2, label %L2
  ]
L2:
  %t9 = load i32, ptr %v42, align 4
  %t10 = add nsw i32 %t9, 1024
  store i32 %t10, ptr %v42, align 4
  br label %L1
L3:
  br label %L1
L1:
  %t11 = load i32, ptr %v42, align 4
  %t12 = call i32 @"lambda.3"(ptr %v49, i32 1)
  %t13 = add nsw i32 %t11, %t12
  ret i32 %t13
}

define internal i32 @"lambda.6"(ptr %closure, i32 %a0) {
L0:
  %v40 = alloca ptr, align 8
  %v50 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v40, align 8
  store i32 %a0, ptr %v50, align 4
  ret i32 128
}

define internal i32 @"lambda.4"(ptr %closure, i64 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v39 = alloca [8 x i8], align 4
  %v40 = alloca [8 x i8], align 4
  %v41 = alloca i64, align 8
  %v42 = alloca i32, align 4
  %v43 = alloca [8 x i8], align 4
  %v44 = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  %v46 = alloca [8 x i8], align 4
  %v47 = alloca ptr, align 8
  %v48 = alloca ptr, align 8
  %v49 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v39, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v40, ptr align 4 %v39, i64 8, i1 false)
  store i64 8, ptr %v41, align 8
  store i32 0, ptr %v42, align 4
  %t0 = load i32, ptr %v42, align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr %v42, align 4
  %t2 = load i32, ptr %v42, align 4
  %t3 = add nsw i32 %t2, 4
  store i32 %t3, ptr %v42, align 4
  %t4 = load i32, ptr %v42, align 4
  %t5 = add nsw i32 %t4, 16
  store i32 %t5, ptr %v42, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v43, ptr align 4 %v39, i64 8, i1 false)
  store ptr %v43, ptr %v44, align 8
  %t6 = getelementptr inbounds i8, ptr %v43, i64 4
  store ptr %t6, ptr %v45, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v46, ptr align 4 %v39, i64 8, i1 false)
  store ptr %v46, ptr %v47, align 8
  %t7 = getelementptr inbounds i8, ptr %v46, i64 4
  store ptr %t7, ptr %v48, align 8
  %t8 = load ptr, ptr %v47, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 64, %t9
  %t11 = load ptr, ptr %v47, align 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = sub nsw i32 %t10, %t12
  %t14 = load i32, ptr %v42, align 4
  %t15 = add nsw i32 %t14, %t13
  store i32 %t15, ptr %v42, align 4
  store ptr %v40, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v49, ptr align 8 %m0, i64 8, i1 false)
  %t16 = trunc i64 8 to i32
  switch i32 %t16, label %L3 [
    i32 8, label %L2
  ]
L2:
  %t17 = load i32, ptr %v42, align 4
  %t18 = add nsw i32 %t17, 1024
  store i32 %t18, ptr %v42, align 4
  br label %L1
L3:
  br label %L1
L1:
  %t19 = load i32, ptr %v42, align 4
  %t20 = call i32 @"lambda.6"(ptr %v49, i32 1)
  %t21 = add nsw i32 %t19, %t20
  ret i32 %t21
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [2 x i8], align 1
  %m2 = alloca [8 x i8], align 4
  %v38 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v38, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %m1, i8 0, i64 2, i1 false)
  %t0 = load i16, ptr %m1, align 1
  %t1 = call i32 @"lambda.1"(ptr %v38, i16 %t0)
  %t2 = mul nsw i32 %t1, 1000
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 8, i1 false)
  %t3 = load i64, ptr %m2, align 4
  %t4 = call i32 @"lambda.4"(ptr %v38, i64 %t3)
  %t5 = add nsw i32 %t2, %t4
  %t6 = call i32 @"??$in_template@H@@YAHH@Z"(i32 1)
  %t7 = mul nsw i32 %t6, 100000
  %t8 = add nsw i32 %t5, %t7
  %t9 = call i32 @"??$folded@HD@@YAHHD@Z"(i32 0, i8 97)
  %t10 = mul nsw i32 %t9, 7
  %t11 = add nsw i32 %t8, %t10
  ret i32 %t11
}

define internal i32 @"lambda.8"(ptr %closure, i16 %a0) {
L0:
  %v24 = alloca ptr, align 8
  %v28 = alloca [2 x i8], align 1
  %v29 = alloca [2 x i8], align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v24, align 8
  store i16 %a0, ptr %v28, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v29, ptr align 1 %v28, i64 2, i1 false)
  %t0 = load ptr, ptr %v24, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 2
  ret i32 %t2
}

define internal i32 @"lambda.9"(ptr %closure, i64 %a0) {
L0:
  %v24 = alloca ptr, align 8
  %v28 = alloca [8 x i8], align 4
  %v29 = alloca [8 x i8], align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v24, align 8
  store i64 %a0, ptr %v28, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v29, ptr align 4 %v28, i64 8, i1 false)
  %t0 = load ptr, ptr %v24, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"??$in_template@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [2 x i8], align 1
  %m2 = alloca [8 x i8], align 4
  %v24 = alloca i32, align 4
  %v27 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v24, align 4
  %t0 = load i32, ptr %v24, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v27, ptr align 4 %m0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %m1, i8 0, i64 2, i1 false)
  %t1 = load i16, ptr %m1, align 1
  %t2 = call i32 @"lambda.8"(ptr %v27, i16 %t1)
  %t3 = mul nsw i32 %t2, 10
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 8, i1 false)
  %t4 = load i64, ptr %m2, align 4
  %t5 = call i32 @"lambda.9"(ptr %v27, i64 %t4)
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"??$in_template@H@@YAHH@Z" = comdat any

define internal i32 @"lambda.11"(ptr %closure, i32 %a0) {
L0:
  %v52 = alloca ptr, align 8
  %v53 = alloca ptr, align 8
  %v35 = alloca i32, align 4
  %v36 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v52, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v53, align 8
  store i32 %a0, ptr %v35, align 4
  store i32 0, ptr %v36, align 4
  %t0 = trunc i64 4 to i32
  %t1 = add nsw i32 0, %t0
  %t2 = trunc i64 1 to i32
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v36, align 4
  %t4 = load i32, ptr %v36, align 4
  ret i32 %t4
}

define linkonce_odr dso_local i32 @"??$folded@HD@@YAHHD@Z"(i32 %a0, i8 %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v52 = alloca i32, align 4
  %v53 = alloca i8, align 1
  %v34 = alloca [8 x i8], align 4
  store i32 %a0, ptr %v52, align 4
  store i8 %a1, ptr %v53, align 1
  %t0 = load i32, ptr %v52, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i8, ptr %v53, align 1
  store i8 %t2, ptr %t1, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v34, ptr align 4 %m0, i64 8, i1 false)
  %t3 = call i32 @"lambda.11"(ptr %v34, i32 0)
  ret i32 %t3
}

$"??$folded@HD@@YAHHD@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

