target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?log@@3HA" = internal global i32 0, align 4

define dso_local void @"?done@@YAXPEAH@Z"(ptr %a0) {
L0:
  %v49 = alloca ptr, align 8
  store ptr %a0, ptr %v49, align 8
  %t0 = load i32, ptr @"?log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load ptr, ptr %v49, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr @"?log@@3HA", align 4
  ret void
}

define dso_local i32 @"?params@@YAHHH@Z"(i32 %a0, i32 %a1) noinline {
L0:
  %v57 = alloca i32, align 4
  %v58 = alloca i32, align 4
  store i32 %a0, ptr %v57, align 4
  store i32 %a1, ptr %v58, align 4
  %t0 = load i32, ptr %v57, align 4
  ret i32 %t0
}

define dso_local ptr @"?pointer@@YAPEAHPEAH@Z"(ptr %a0) {
L0:
  %v60 = alloca ptr, align 8
  %v62 = alloca ptr, align 8
  store ptr %a0, ptr %v60, align 8
  %t0 = load ptr, ptr %v60, align 8
  store ptr %t0, ptr %v62, align 8
  %t1 = load ptr, ptr %v62, align 8
  ret ptr %t1
}

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v71 = alloca i32, align 4
  store i32 %a0, ptr %v71, align 4
  %t0 = load i32, ptr %v71, align 4
  ret i32 %t0
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v73 = alloca i32, align 4
  store i32 %a0, ptr %v73, align 4
  %t0 = load i32, ptr %v73, align 4
  ret i32 %t0
}

define dso_local i32 @"?flow@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %v63 = alloca i32, align 4
  %v65 = alloca i32, align 4
  %v66 = alloca i32, align 4
  %v67 = alloca [3 x i32], align 4
  %v68 = alloca i32, align 4
  %v69 = alloca i32, align 4
  %v70 = alloca [1 x i8], align 1
  %v72 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v63, align 4
  store i32 0, ptr %v65, align 4
  %t0 = load i32, ptr %v63, align 4
  switch i32 %t0, label %L4 [
    i32 1, label %L2
    i32 2, label %L3
  ]
L2:
  %t1 = load i32, ptr %v65, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %v65, align 4
  br label %L3
L3:
  %t3 = load i32, ptr %v65, align 4
  %t4 = add nsw i32 %t3, 2
  store i32 %t4, ptr %v65, align 4
  br label %L1
L4:
  store i32 9, ptr %v65, align 4
  br label %L1
L1:
  %t5 = load i32, ptr %v63, align 4
  %t6 = icmp ne i32 %t5, 0
  br i1 %t6, label %L5, label %L6
L5:
  store i32 1, ptr %v66, align 4
  br label %L7
L6:
  %t7 = load i32, ptr %v65, align 4
  %t8 = add nsw i32 %t7, 5
  store i32 %t8, ptr %v65, align 4
  br label %L7
L7:
  call void @llvm.memset.p0.i64(ptr align 4 %v67, i8 0, i64 12, i1 false)
  store i32 1, ptr %v67, align 4
  %t9 = getelementptr inbounds i8, ptr %v67, i64 4
  store i32 2, ptr %t9, align 4
  %t10 = getelementptr inbounds i8, ptr %v67, i64 8
  store i32 3, ptr %t10, align 4
  store ptr %v67, ptr %m0, align 8
  %t11 = getelementptr inbounds i8, ptr %v67, i64 12
  store ptr %t11, ptr %m1, align 8
  br label %L8
L8:
  %t12 = load ptr, ptr %m0, align 8
  %t13 = load ptr, ptr %m1, align 8
  %t14 = icmp ne ptr %t12, %t13
  br i1 %t14, label %L9, label %L11
L9:
  %t15 = load ptr, ptr %m0, align 8
  %t16 = load i32, ptr %t15, align 4
  store i32 %t16, ptr %v68, align 4
  %t17 = load i32, ptr %v65, align 4
  %t18 = add nsw i32 %t17, 1
  store i32 %t18, ptr %v65, align 4
  br label %L10
L10:
  %t19 = load ptr, ptr %m0, align 8
  %t20 = getelementptr inbounds i8, ptr %t19, i64 4
  store ptr %t20, ptr %m0, align 8
  br label %L8
L11:
  store ptr %v67, ptr %m2, align 8
  %t21 = getelementptr inbounds i8, ptr %v67, i64 12
  store ptr %t21, ptr %m3, align 8
  br label %L12
L12:
  %t22 = load ptr, ptr %m2, align 8
  %t23 = load ptr, ptr %m3, align 8
  %t24 = icmp ne ptr %t22, %t23
  br i1 %t24, label %L13, label %L15
L13:
  %t25 = load ptr, ptr %m2, align 8
  %t26 = load i32, ptr %t25, align 4
  store i32 %t26, ptr %v69, align 4
  %t27 = load i32, ptr %v69, align 4
  %t28 = load i32, ptr %v65, align 4
  %t29 = add nsw i32 %t28, %t27
  store i32 %t29, ptr %v65, align 4
  br label %L14
L14:
  %t30 = load ptr, ptr %m2, align 8
  %t31 = getelementptr inbounds i8, ptr %t30, i64 4
  store ptr %t31, ptr %m2, align 8
  br label %L12
L15:
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v70, ptr align 1 %m4, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v72, ptr align 1 %m5, i64 1, i1 false)
  %t32 = load i32, ptr %v65, align 4
  %t33 = call i32 @"lambda.0"(ptr %v70, i32 3)
  %t34 = add nsw i32 %t32, %t33
  %t35 = call i32 @"lambda.1"(ptr %v72, i32 4)
  %t36 = add nsw i32 %t34, %t35
  ret i32 %t36
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v75 = alloca [9 x i32], align 4
  %v76 = alloca i32, align 4
  %v77 = alloca i32, align 4
  %v78 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v75, i8 0, i64 36, i1 false)
  %t0 = trunc i64 5 to i32
  store i32 %t0, ptr %v75, align 4
  %t1 = getelementptr inbounds i8, ptr %v75, i64 4
  %t2 = trunc i64 5 to i32
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %v75, i64 8
  %t4 = trunc i64 5 to i32
  store i32 %t4, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %v75, i64 12
  %t6 = trunc i64 4 to i32
  store i32 %t6, ptr %t5, align 4
  %t7 = getelementptr inbounds i8, ptr %v75, i64 16
  %t8 = trunc i64 5 to i32
  store i32 %t8, ptr %t7, align 4
  %t9 = getelementptr inbounds i8, ptr %v75, i64 20
  %t10 = trunc i64 5 to i32
  store i32 %t10, ptr %t9, align 4
  %t11 = getelementptr inbounds i8, ptr %v75, i64 24
  %t12 = trunc i64 32 to i32
  store i32 %t12, ptr %t11, align 4
  %t13 = getelementptr inbounds i8, ptr %v75, i64 28
  %t14 = trunc i64 32 to i32
  store i32 %t14, ptr %t13, align 4
  %t15 = getelementptr inbounds i8, ptr %v75, i64 32
  store i32 4, ptr %t15, align 4
  store i32 4, ptr %v76, align 4
  %t16 = call i32 @"??$in_template@H@@YAHH@Z"(i32 5)
  %t17 = call i32 @"?params@@YAHHH@Z"(i32 2, i32 3)
  %t18 = add nsw i32 %t16, %t17
  %t19 = call ptr @"?pointer@@YAPEAHPEAH@Z"(ptr %v76)
  %t20 = load i32, ptr %t19, align 4
  %t21 = add nsw i32 %t18, %t20
  %t22 = call i32 @"?flow@@YAHH@Z"(i32 1)
  %t23 = add nsw i32 %t21, %t22
  %t24 = call i32 @"?flow@@YAHH@Z"(i32 0)
  %t25 = add nsw i32 %t23, %t24
  store i32 %t25, ptr %v77, align 4
  store ptr %v75, ptr %m0, align 8
  %t26 = getelementptr inbounds i8, ptr %v75, i64 36
  store ptr %t26, ptr %m1, align 8
  br label %L1
L1:
  %t27 = load ptr, ptr %m0, align 8
  %t28 = load ptr, ptr %m1, align 8
  %t29 = icmp ne ptr %t27, %t28
  br i1 %t29, label %L2, label %L4
L2:
  %t30 = load ptr, ptr %m0, align 8
  %t31 = load i32, ptr %t30, align 4
  store i32 %t31, ptr %v78, align 4
  %t32 = load i32, ptr %v77, align 4
  %t33 = mul nsw i32 %t32, 3
  %t34 = load i32, ptr %v78, align 4
  %t35 = add nsw i32 %t33, %t34
  store i32 %t35, ptr %v77, align 4
  br label %L3
L3:
  %t36 = load ptr, ptr %m0, align 8
  %t37 = getelementptr inbounds i8, ptr %t36, i64 4
  store ptr %t37, ptr %m0, align 8
  br label %L1
L4:
  %t38 = load i32, ptr %v77, align 4
  ret i32 %t38
}

define linkonce_odr dso_local i32 @"??$in_template@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v52 = alloca i32, align 4
  %v55 = alloca i32, align 4
  %v56 = alloca i32, align 4
  store i32 %a0, ptr %v52, align 4
  %t0 = load i32, ptr %v52, align 4
  store i32 %t0, ptr %v55, align 4
  call void @"?done@@YAXPEAH@Z"(ptr %v55)
  %t1 = load i32, ptr %v52, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %v56, align 4
  call void @"?done@@YAXPEAH@Z"(ptr %v56)
  %t3 = load i32, ptr @"?log@@3HA", align 4
  ret i32 %t3
}

$"??$in_template@H@@YAHH@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

