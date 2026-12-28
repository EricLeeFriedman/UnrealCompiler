target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?use@@YAHP6QHHN@Z@Z"(ptr %a0) {
L0:
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %v16, align 8
  %t1 = call x86_vectorcallcc i32 %t0(i32 1, double 0x4000000000000000)
  ret i32 %t1
}

define internal i32 @"lambda.0"(ptr %closure, i32 %a0, double %a1) {
L0:
  %v30 = alloca i32, align 4
  %v31 = alloca double, align 8
  store i32 %a0, ptr %v30, align 4
  store double %a1, ptr %v31, align 8
  %t0 = load double, ptr %v31, align 8
  %t1 = fptosi double %t0 to i32
  ret i32 %t1
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0, double %a1) {
L0:
  %v34 = alloca i32, align 4
  %v35 = alloca double, align 8
  store i32 %a0, ptr %v34, align 4
  store double %a1, ptr %v35, align 8
  %t0 = load double, ptr %v35, align 8
  %t1 = fptosi double %t0 to i32
  %t2 = mul nsw i32 %t1, 1000
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v29 = alloca [1 x i8], align 1
  %v32 = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v29, ptr align 1 %m0, i64 1, i1 false)
  store ptr null, ptr %v32, align 8
  store ptr @"lambda.0.invoke.vector", ptr %v32, align 8
  store ptr @"lambda.0.invoke.vector", ptr %v33, align 8
  %t0 = call i32 @"?use@@YAHP6QHHN@Z@Z"(ptr @"lambda.1.invoke.vector")
  %t1 = call i32 @"?use@@YAHP6QHHN@Z@Z"(ptr @"lambda.0.invoke.vector")
  %t2 = add nsw i32 %t0, %t1
  %t3 = load ptr, ptr %v32, align 8
  %t4 = sitofp i32 3 to double
  %t5 = call x86_vectorcallcc i32 %t3(i32 1, double %t4)
  %t6 = add nsw i32 %t2, %t5
  %t7 = load ptr, ptr %v33, align 8
  %t8 = sitofp i32 4 to double
  %t9 = call x86_vectorcallcc i32 %t7(i32 1, double %t8)
  %t10 = add nsw i32 %t6, %t9
  ret i32 %t10
}

define internal x86_vectorcallcc i32 @"lambda.0.invoke.vector"(i32 %a0, double %a1) {
L0:
  %r = call i32 @"lambda.0"(ptr null, i32 %a0, double %a1)
  ret i32 %r
}

define internal x86_vectorcallcc i32 @"lambda.1.invoke.vector"(i32 %a0, double %a1) {
L0:
  %r = call i32 @"lambda.1"(ptr null, i32 %a0, double %a1)
  ret i32 %r
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

