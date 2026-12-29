target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?w@@3UW@@B" = internal constant [12 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00", align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?f@@YAHXZ"()
  %t1 = icmp ne i32 2115, %t0
  br i1 %t1, label %L2, label %L1
L1:
  %t2 = call i32 @"?g@@YAHXZ"()
  %t3 = icmp ne i32 3242002, %t2
  br label %L2
L2:
  %t4 = phi i1 [ true, %L0 ], [ %t3, %L1 ]
  br i1 %t4, label %L4, label %L3
L3:
  %t5 = call i32 @"??$h@US@@@@YAHXZ"()
  %t6 = icmp ne i32 532002, %t5
  br label %L4
L4:
  %t7 = phi i1 [ true, %L2 ], [ %t6, %L3 ]
  br i1 %t7, label %L6, label %L5
L5:
  %t8 = icmp ne i32 2115, 2115
  br label %L6
L6:
  %t9 = phi i1 [ true, %L4 ], [ %t8, %L5 ]
  br i1 %t9, label %L8, label %L7
L7:
  %t10 = icmp ne i32 3242002, 3242002
  br label %L8
L8:
  %t11 = phi i1 [ true, %L6 ], [ %t10, %L7 ]
  br i1 %t11, label %L10, label %L9
L9:
  %t12 = icmp ne i32 532002, 532002
  br label %L10
L10:
  %t13 = phi i1 [ true, %L8 ], [ %t12, %L9 ]
  br i1 %t13, label %L12, label %L11
L11:
  %t14 = call i32 @"?c@W@@QEBAHXZ"(ptr @"?w@@3UW@@B")
  %t15 = icmp ne i32 %t14, 20
  br label %L12
L12:
  %t16 = phi i1 [ true, %L10 ], [ %t15, %L11 ]
  br i1 %t16, label %L14, label %L13
L13:
  %t17 = icmp ne i32 20, 20
  br label %L14
L14:
  %t18 = phi i1 [ true, %L12 ], [ %t17, %L13 ]
  %t19 = zext i1 %t18 to i32
  ret i32 %t19
}

define linkonce_odr dso_local i32 @"?f@@YAHXZ"() comdat {
L0:
  %v28 = alloca [12 x i8], align 4
  %v29 = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  %v31 = alloca i32, align 4
  %v32 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v28, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v28, i8 0, i64 12, i1 false)
  store i32 1, ptr %v28, align 4
  %t0 = getelementptr inbounds i8, ptr %v28, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v28, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = call ptr @"??AS@@QEAAAEAHH@Z"(ptr %v28, i32 1)
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 5
  store i32 %t4, ptr %t2, align 4
  %t5 = call ptr @"??AS@@QEAAAEAHH@Z"(ptr %v28, i32 2)
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t6, 1
  store i32 %t7, ptr %t5, align 4
  store ptr %v28, ptr %v29, align 8
  store ptr %v28, ptr %v30, align 8
  %t8 = call ptr @"??AS@@QEAAAEAHH@Z"(ptr %v28, i32 1)
  %t9 = load i32, ptr %t8, align 4
  %t10 = load ptr, ptr %v29, align 8
  %t11 = call ptr @"??AS@@QEAAAEAHH@Z"(ptr %t10, i32 2)
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t9, %t12
  %t14 = load ptr, ptr %v30, align 8
  %t15 = call i32 @"??AS@@QEBAHH@Z"(ptr %t14, i32 0)
  %t16 = add nsw i32 %t13, %t15
  store i32 %t16, ptr %v31, align 4
  store i32 0, ptr %v32, align 4
  br label %L1
L1:
  %t17 = load i32, ptr %v32, align 4
  %t18 = icmp slt i32 %t17, 3
  br i1 %t18, label %L2, label %L4
L2:
  %t19 = load i32, ptr %v32, align 4
  %t20 = call ptr @"??AS@@QEAAAEAHH@Z"(ptr %v28, i32 %t19)
  %t21 = load i32, ptr %t20, align 4
  %t22 = add nsw i32 %t21, 1
  %t23 = load i32, ptr %v32, align 4
  %t24 = call ptr @"??AS@@QEAAAEAHH@Z"(ptr %v28, i32 %t23)
  store i32 %t22, ptr %t24, align 4
  br label %L3
L3:
  %t25 = load i32, ptr %v32, align 4
  %t26 = add nsw i32 %t25, 1
  store i32 %t26, ptr %v32, align 4
  br label %L1
L4:
  %t27 = load i32, ptr %v31, align 4
  %t28 = mul nsw i32 %t27, 100
  %t29 = call ptr @"??AS@@QEAAAEAHH@Z"(ptr %v28, i32 0)
  %t30 = load i32, ptr %t29, align 4
  %t31 = add nsw i32 %t28, %t30
  %t32 = call ptr @"??AS@@QEAAAEAHH@Z"(ptr %v28, i32 1)
  %t33 = load i32, ptr %t32, align 4
  %t34 = add nsw i32 %t31, %t33
  %t35 = call ptr @"??AS@@QEAAAEAHH@Z"(ptr %v28, i32 2)
  %t36 = load i32, ptr %t35, align 4
  %t37 = add nsw i32 %t34, %t36
  ret i32 %t37
}

$"?f@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@@YAHXZ"() comdat {
L0:
  %v35 = alloca [12 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v35, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v35, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v35, i8 0, i64 12, i1 false)
  store i32 1, ptr %v35, align 4
  %t0 = getelementptr inbounds i8, ptr %v35, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v35, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = call i32 @"?m@W@@QEAAHXZ"(ptr %v35)
  %t3 = call i32 @"?c@W@@QEBAHXZ"(ptr %v35)
  %t4 = mul nsw i32 %t3, 100
  %t5 = add nsw i32 %t2, %t4
  %t6 = call i32 @"?l@W@@QEAAHXZ"(ptr %v35)
  %t7 = mul nsw i32 %t6, 10000
  %t8 = add nsw i32 %t5, %t7
  %t9 = call i32 @"?l2@W@@QEAAHXZ"(ptr %v35)
  %t10 = mul nsw i32 %t9, 100000
  %t11 = add nsw i32 %t8, %t10
  ret i32 %t11
}

$"?g@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$h@US@@@@YAHXZ"() comdat {
L0:
  %m0 = alloca [12 x i8], align 4
  %v39 = alloca [12 x i8], align 4
  %v40 = alloca [12 x i8], align 4
  %v41 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v39, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v39, i8 0, i64 12, i1 false)
  store i32 1, ptr %v39, align 4
  %t0 = getelementptr inbounds i8, ptr %v39, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v39, i64 8
  store i32 3, ptr %t1, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v40, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v40, i8 0, i64 12, i1 false)
  store i32 1, ptr %v40, align 4
  %t2 = getelementptr inbounds i8, ptr %v40, i64 4
  store i32 2, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v40, i64 8
  store i32 3, ptr %t3, align 4
  store ptr %v39, ptr %v41, align 8
  %t4 = call ptr @"??AS@@QEAAAEAHH@Z"(ptr %v39, i32 1)
  %t5 = load i32, ptr %t4, align 4
  %t6 = call i32 @"??AS@@QEBAHH@Z"(ptr %v40, i32 1)
  %t7 = mul nsw i32 %t6, 100
  %t8 = add nsw i32 %t5, %t7
  %t9 = load ptr, ptr %v41, align 8
  %t10 = call ptr @"??AS@@QEAAAEAHH@Z"(ptr %t9, i32 2)
  %t11 = load i32, ptr %t10, align 4
  %t12 = mul nsw i32 %t11, 10000
  %t13 = add nsw i32 %t8, %t12
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 12, i1 false)
  store i32 4, ptr %m0, align 4
  %t14 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 5, ptr %t14, align 4
  %t15 = getelementptr inbounds i8, ptr %m0, i64 8
  store i32 6, ptr %t15, align 4
  %t16 = call ptr @"??AS@@QEAAAEAHH@Z"(ptr %m0, i32 1)
  %t17 = load i32, ptr %t16, align 4
  %t18 = mul nsw i32 %t17, 100000
  %t19 = add nsw i32 %t13, %t18
  ret i32 %t19
}

$"??$h@US@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?c@W@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"??AS@@QEBAHH@Z"(ptr %t0, i32 1)
  ret i32 %t1
}

$"?c@W@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??AS@@QEAAAEAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v14, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  ret ptr %t4
}

$"??AS@@QEAAAEAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??AS@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v16, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v16, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t5, 10
  ret i32 %t6
}

$"??AS@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?m@W@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??AS@@QEAAAEAHH@Z"(ptr %t0, i32 1)
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?m@W@@QEAAHXZ" = comdat any

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??AS@@QEAAAEAHH@Z"(ptr %t0, i32 2)
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??AS@@QEAAAEAHH@Z"(ptr %t0, i32 0)
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"?l@W@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = call i32 @"lambda.0"(ptr %m0)
  %t2 = load ptr, ptr %this.addr, align 8
  store ptr %t2, ptr %m1, align 8
  %t3 = call i32 @"lambda.1"(ptr %m1)
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"?l@W@@QEAAHXZ" = comdat any

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %v25 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v25, align 8
  %t0 = load ptr, ptr %v25, align 8
  %t1 = call i32 @"??AS@@QEBAHH@Z"(ptr %t0, i32 2)
  ret i32 %t1
}

define internal i32 @"lambda.3"(ptr %closure) {
L0:
  %v26 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v26, align 8
  %t0 = load ptr, ptr %v26, align 8
  %t1 = call ptr @"??AS@@QEAAAEAHH@Z"(ptr %t0, i32 1)
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"?l2@W@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [12 x i8], align 4
  %m1 = alloca [12 x i8], align 4
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %t0, i64 12, i1 false)
  %t1 = call i32 @"lambda.2"(ptr %m0)
  %t2 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %t2, i64 12, i1 false)
  %t3 = call i32 @"lambda.3"(ptr %m1)
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"?l2@W@@QEAAHXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

