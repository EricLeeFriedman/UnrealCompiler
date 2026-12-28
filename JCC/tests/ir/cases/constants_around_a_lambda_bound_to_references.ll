target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"?same@@YAAEBHAEBH@Z"(ptr %a0) {
L0:
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %v16, align 8
  ret ptr %t0
}

define dso_local i32 @"?by_value@@YAHH@Z"(i32 %a0) {
L0:
  %v18 = alloca i32, align 4
  store i32 %a0, ptr %v18, align 4
  %t0 = load i32, ptr %v18, align 4
  ret i32 %t0
}

define dso_local i32 @"?over@@YAHHHHH@Z"(i32 %a0, i32 %a1, i32 %a2, i32 %a3) {
L0:
  %v34 = alloca i32, align 4
  %v35 = alloca i32, align 4
  %v36 = alloca i32, align 4
  %v37 = alloca i32, align 4
  store i32 %a0, ptr %v34, align 4
  store i32 %a1, ptr %v35, align 4
  store i32 %a2, ptr %v36, align 4
  store i32 %a3, ptr %v37, align 4
  %t0 = load i32, ptr %v34, align 4
  %t1 = load i32, ptr %v35, align 4
  %t2 = add nsw i32 %t0, %t1
  %t3 = load i32, ptr %v36, align 4
  %t4 = add nsw i32 %t2, %t3
  %t5 = load i32, ptr %v37, align 4
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v40 = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  %v47 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v40, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v41, align 8
  %t0 = load ptr, ptr %v41, align 8
  %t1 = load ptr, ptr %v40, align 8
  %t2 = call ptr @"??$larger@H@@YAAEBHAEBH0@Z"(ptr %t1, ptr %t0)
  store ptr %t2, ptr %v46, align 8
  %t3 = call i32 @"?over@@YAHHHHH@Z"(i32 1, i32 2, i32 3, i32 4)
  store i32 %t3, ptr %v47, align 4
  %t4 = load ptr, ptr %v46, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t5, 100
  %t7 = load i32, ptr %v47, align 4
  %t8 = add nsw i32 %t6, %t7
  %t9 = load ptr, ptr %v46, align 8
  %t10 = load ptr, ptr %v41, align 8
  %t11 = icmp eq ptr %t9, %t10
  %t12 = zext i1 %t11 to i32
  %t13 = add nsw i32 %t8, %t12
  ret i32 %t13
}

define internal zeroext i1 @"lambda.3"(ptr %closure) {
L0:
  %v40 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v40, align 8
  %t0 = load ptr, ptr %v40, align 8
  %t1 = call ptr @"?same@@YAAEBHAEBH@Z"(ptr %t0)
  %t2 = load ptr, ptr %v40, align 8
  %t3 = icmp eq ptr %t1, %t2
  ret i1 %t3
}

define internal zeroext i1 @"lambda.4"(ptr %closure) {
L0:
  %v40 = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v40, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v41, align 8
  %t0 = load ptr, ptr %v40, align 8
  %t1 = load ptr, ptr %v40, align 8
  %t2 = icmp eq ptr %t0, %t1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %v41, align 8
  %t4 = load ptr, ptr %v41, align 8
  %t5 = icmp eq ptr %t3, %t4
  br label %L2
L2:
  %t6 = phi i1 [ false, %L0 ], [ %t5, %L1 ]
  ret i1 %t6
}

define internal zeroext i1 @"lambda.5"(ptr %closure) {
L0:
  %v40 = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v40, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v43, align 8
  %t0 = load ptr, ptr %v43, align 8
  %t1 = load ptr, ptr %v40, align 8
  %t2 = call ptr @"??ATable@@QEBAPEBHAEBH@Z"(ptr %t0, ptr %t1)
  %t3 = load ptr, ptr %v40, align 8
  %t4 = icmp eq ptr %t2, %t3
  ret i1 %t4
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %v40 = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  %v49 = alloca [16 x i8], align 8
  %v50 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v40, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v42, align 8
  %t0 = load ptr, ptr %v42, align 8
  %t1 = load ptr, ptr %v40, align 8
  %t2 = call ptr @"??0Holder@@QEAA@AEBH0@Z"(ptr %v49, ptr %t1, ptr %t0)
  %t3 = call i32 @"?over@@YAHHHHH@Z"(i32 5, i32 6, i32 7, i32 8)
  store i32 %t3, ptr %v50, align 4
  %t4 = load ptr, ptr %v49, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = getelementptr inbounds i8, ptr %v49, i64 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t6, %t8
  %t10 = load i32, ptr %v50, align 4
  %t11 = add nsw i32 %t9, %t10
  ret i32 %t11
}

define internal i32 @"lambda.6"(ptr %closure) {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [4 x i8], align 4
  %v41 = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v41, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v42, align 8
  %t0 = load ptr, ptr %v42, align 8
  %t1 = load ptr, ptr %v41, align 8
  %t2 = call ptr @"??0Holder@@QEAA@AEBHAEAH@Z"(ptr %m0, ptr %t1, ptr %t0)
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 5
  store i32 3, ptr %m2, align 4
  %t6 = load ptr, ptr %v41, align 8
  %t7 = call ptr @"??0Holder@@QEAA@AEBH0@Z"(ptr %m1, ptr %t6, ptr %m2)
  %t8 = getelementptr inbounds i8, ptr %m1, i64 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t5, %t9
  ret i32 %t10
}

define internal zeroext i1 @"lambda.8"(ptr %closure) {
L0:
  %v40 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v40, align 8
  %t0 = load ptr, ptr %v40, align 8
  %t1 = call ptr @"?same@@YAAEBHAEBH@Z"(ptr %t0)
  %t2 = load ptr, ptr %v40, align 8
  %t3 = icmp eq ptr %t1, %t2
  ret i1 %t3
}

define internal zeroext i1 @"lambda.7"(ptr %closure) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v40 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v40, align 8
  %t0 = load ptr, ptr %v40, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = call zeroext i1 @"lambda.8"(ptr %m0)
  ret i1 %t1
}

define internal i32 @"lambda.10"(ptr %closure, i32 %a0) {
L0:
  %v40 = alloca ptr, align 8
  %v51 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v40, align 8
  store i32 %a0, ptr %v51, align 4
  %t0 = load ptr, ptr %v40, align 8
  %t1 = call ptr @"??$larger@H@@YAAEBHAEBH0@Z"(ptr %t0, ptr %v51)
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %t0 = call i32 @"?by_value@@YAHH@Z"(i32 7)
  %t1 = call i32 @"?by_value@@YAHH@Z"(i32 9)
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [8 x i8], align 4
  %m5 = alloca [16 x i8], align 8
  %m6 = alloca [8 x i8], align 8
  %m7 = alloca [8 x i8], align 8
  %m8 = alloca [1 x i8], align 1
  %v40 = alloca i32, align 4
  %v41 = alloca i32, align 4
  %v42 = alloca i32, align 4
  %v43 = alloca [1 x i8], align 1
  %v44 = alloca i32, align 4
  %v45 = alloca [16 x i8], align 8
  %v48 = alloca [8 x i8], align 4
  %v52 = alloca [1 x i8], align 1
  store i32 7, ptr %v40, align 4
  store i32 9, ptr %v41, align 4
  store i32 1, ptr %v42, align 4
  store i32 0, ptr %v44, align 4
  store ptr %v40, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v41, ptr %t0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v45, ptr align 8 %m0, i64 16, i1 false)
  %t1 = load i32, ptr %v44, align 4
  %t2 = mul nsw i32 %t1, 3
  %t3 = call i32 @"lambda.0"(ptr %v45)
  %t4 = add nsw i32 %t2, %t3
  store i32 %t4, ptr %v44, align 4
  %t5 = load i32, ptr %v44, align 4
  %t6 = mul nsw i32 %t5, 3
  store ptr %v40, ptr %m1, align 8
  %t7 = call zeroext i1 @"lambda.3"(ptr %m1)
  %t8 = zext i1 %t7 to i32
  %t9 = add nsw i32 %t6, %t8
  store i32 %t9, ptr %v44, align 4
  %t10 = load i32, ptr %v44, align 4
  %t11 = mul nsw i32 %t10, 3
  store ptr %v40, ptr %m2, align 8
  %t12 = getelementptr inbounds i8, ptr %m2, i64 8
  store ptr %v41, ptr %t12, align 8
  %t13 = call zeroext i1 @"lambda.4"(ptr %m2)
  %t14 = zext i1 %t13 to i32
  %t15 = add nsw i32 %t11, %t14
  store i32 %t15, ptr %v44, align 4
  %t16 = load i32, ptr %v44, align 4
  %t17 = mul nsw i32 %t16, 3
  store ptr %v40, ptr %m3, align 8
  %t18 = getelementptr inbounds i8, ptr %m3, i64 8
  store ptr %v43, ptr %t18, align 8
  %t19 = call zeroext i1 @"lambda.5"(ptr %m3)
  %t20 = zext i1 %t19 to i32
  %t21 = add nsw i32 %t17, %t20
  store i32 %t21, ptr %v44, align 4
  %t22 = load i32, ptr %v40, align 4
  store i32 %t22, ptr %m4, align 4
  %t23 = getelementptr inbounds i8, ptr %m4, i64 4
  %t24 = load i32, ptr %v42, align 4
  store i32 %t24, ptr %t23, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v48, ptr align 4 %m4, i64 8, i1 false)
  %t25 = load i32, ptr %v44, align 4
  %t26 = mul nsw i32 %t25, 3
  %t27 = call i32 @"lambda.1"(ptr %v48)
  %t28 = add nsw i32 %t26, %t27
  store i32 %t28, ptr %v44, align 4
  %t29 = load i32, ptr %v44, align 4
  %t30 = mul nsw i32 %t29, 3
  store ptr %v41, ptr %m5, align 8
  %t31 = getelementptr inbounds i8, ptr %m5, i64 8
  store ptr %v42, ptr %t31, align 8
  %t32 = call i32 @"lambda.6"(ptr %m5)
  %t33 = add nsw i32 %t30, %t32
  store i32 %t33, ptr %v44, align 4
  %t34 = load i32, ptr %v44, align 4
  %t35 = mul nsw i32 %t34, 3
  store ptr %v40, ptr %m6, align 8
  %t36 = call zeroext i1 @"lambda.7"(ptr %m6)
  %t37 = zext i1 %t36 to i32
  %t38 = add nsw i32 %t35, %t37
  store i32 %t38, ptr %v44, align 4
  %t39 = load i32, ptr %v44, align 4
  %t40 = mul nsw i32 %t39, 3
  store ptr %v40, ptr %m7, align 8
  %t41 = call i32 @"lambda.10"(ptr %m7, i32 3)
  %t42 = add nsw i32 %t40, %t41
  store i32 %t42, ptr %v44, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v52, ptr align 1 %m8, i64 1, i1 false)
  %t43 = load i32, ptr %v44, align 4
  %t44 = mul nsw i32 %t43, 3
  %t45 = call i32 @"lambda.2"(ptr %v52)
  %t46 = add nsw i32 %t44, %t45
  %t47 = trunc i64 1 to i32
  %t48 = add nsw i32 %t46, %t47
  ret i32 %t48
}

define linkonce_odr dso_local ptr @"??$larger@H@@YAAEBHAEBH0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v12 = alloca ptr, align 8
  %v13 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  store ptr %a1, ptr %v13, align 8
  %t0 = load ptr, ptr %v12, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v13, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp slt i32 %t1, %t3
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = load ptr, ptr %v13, align 8
  br label %L3
L2:
  %t6 = load ptr, ptr %v12, align 8
  br label %L3
L3:
  %t7 = phi ptr [ %t5, %L1 ], [ %t6, %L2 ]
  ret ptr %t7
}

$"??$larger@H@@YAAEBHAEBH0@Z" = comdat any

define linkonce_odr dso_local ptr @"??ATable@@QEBAPEBHAEBH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %v32, align 8
  ret ptr %t0
}

$"??ATable@@QEBAPEBHAEBH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Holder@@QEAA@AEBH0@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v27, align 8
  store ptr %a1, ptr %v28, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v27, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 2, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Holder@@QEAA@AEBH0@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Holder@@QEAA@AEBHAEAH@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v24, align 8
  store ptr %a1, ptr %v25, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v24, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 1, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Holder@@QEAA@AEBHAEAH@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

