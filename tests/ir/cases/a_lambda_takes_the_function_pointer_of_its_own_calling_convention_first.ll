target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f@@YAHP6AHH@Z@Z"(ptr %a0) {
L0:
  %v14 = alloca ptr, align 8
  store ptr %a0, ptr %v14, align 8
  %t0 = load ptr, ptr %v14, align 8
  %t1 = call i32 %t0(i32 1)
  ret i32 %t1
}

define dso_local i32 @"?f@@YAHP6QHH@Z@Z"(ptr %a0) {
L0:
  %v17 = alloca ptr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %v17, align 8
  %t1 = call x86_vectorcallcc i32 %t0(i32 1)
  %t2 = add nsw i32 100, %t1
  ret i32 %t2
}

define dso_local i32 @"?g@@YAHP6QHHN@Z@Z"(ptr %a0) {
L0:
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %v21, align 8
  %t1 = call x86_vectorcallcc i32 %t0(i32 1, double 0x4000000000000000)
  ret i32 %t1
}

define dso_local i32 @"?h@@YAHZZ"(...) {
L0:
  ret i32 2
}

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v38 = alloca i32, align 4
  store i32 %a0, ptr %v38, align 4
  %t0 = load i32, ptr %v38, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v41 = alloca i32, align 4
  store i32 %a0, ptr %v41, align 4
  %t0 = load i32, ptr %v41, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

define internal i32 @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %v42 = alloca i32, align 4
  store i32 %a0, ptr %v42, align 4
  %t0 = load i32, ptr %v42, align 4
  ret i32 %t0
}

define internal i32 @"lambda.3"(ptr %closure, i32 %a0, double %a1) {
L0:
  %v43 = alloca i32, align 4
  %v44 = alloca double, align 8
  store i32 %a0, ptr %v43, align 4
  store double %a1, ptr %v44, align 8
  %t0 = load double, ptr %v44, align 8
  %t1 = fptosi double %t0 to i32
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %v37 = alloca [1 x i8], align 1
  %v39 = alloca [4 x i8], align 4
  %v40 = alloca [4 x i8], align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v37, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call ptr @"??0S@@QEAA@P6QHH@Z@Z"(ptr %v39, ptr @"lambda.0.invoke.vector")
  %t1 = call ptr @"??0S@@QEAA@P6QHH@Z@Z"(ptr %v40, ptr @"lambda.1.invoke.vector")
  %t2 = call i32 @"?f@@YAHP6AHH@Z@Z"(ptr @"lambda.0.invoke")
  %t3 = call i32 @"?f@@YAHP6AHH@Z@Z"(ptr @"lambda.2.invoke")
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t2, %t4
  %t6 = call i32 @"?g@@YAHP6QHHN@Z@Z"(ptr @"lambda.3.invoke.vector")
  %t7 = mul nsw i32 %t6, 1000
  %t8 = add nsw i32 %t5, %t7
  %t9 = call i32 @"??$h@HH@@YAHP6AHH@Z@Z"(ptr @"lambda.0.invoke")
  %t10 = add nsw i32 %t8, %t9
  %t11 = load i32, ptr %v39, align 4
  %t12 = mul nsw i32 %t11, 10000
  %t13 = add nsw i32 %t10, %t12
  %t14 = load i32, ptr %v40, align 4
  %t15 = mul nsw i32 %t14, 100000
  %t16 = add nsw i32 %t13, %t15
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t17 = phi i32 [ 1000000, %L1 ], [ 0, %L2 ]
  %t18 = add nsw i32 %t16, %t17
  br i1 false, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t19 = phi i32 [ 5000000, %L4 ], [ 0, %L5 ]
  %t20 = add nsw i32 %t18, %t19
  ret i32 %t20
}

define linkonce_odr dso_local ptr @"??0S@@QEAA@P6QHH@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v33, align 8
  %t3 = call x86_vectorcallcc i32 %t2(i32 3)
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0S@@QEAA@P6QHH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$h@HH@@YAHP6AHH@Z@Z"(ptr %a0) comdat {
L0:
  %v26 = alloca ptr, align 8
  store ptr %a0, ptr %v26, align 8
  ret i32 1
}

$"??$h@HH@@YAHP6AHH@Z@Z" = comdat any

define internal x86_vectorcallcc i32 @"lambda.0.invoke.vector"(i32 %a0) {
L0:
  %r = call i32 @"lambda.0"(ptr null, i32 %a0)
  ret i32 %r
}

define internal x86_vectorcallcc i32 @"lambda.1.invoke.vector"(i32 %a0) {
L0:
  %r = call i32 @"lambda.1"(ptr null, i32 %a0)
  ret i32 %r
}

define internal i32 @"lambda.0.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.0"(ptr null, i32 %a0)
  ret i32 %r
}

define internal i32 @"lambda.2.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.2"(ptr null, i32 %a0)
  ret i32 %r
}

define internal x86_vectorcallcc i32 @"lambda.3.invoke.vector"(i32 %a0, double %a1) {
L0:
  %r = call i32 @"lambda.3"(ptr null, i32 %a0, double %a1)
  ret i32 %r
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

