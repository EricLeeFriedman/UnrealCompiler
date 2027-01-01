target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v29 = alloca i32, align 4
  store i32 %a0, ptr %v29, align 4
  %t0 = load i32, ptr %v29, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v28 = alloca [1 x i8], align 1
  %v30 = alloca [1 x i8], align 1
  %v31 = alloca ptr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v28, ptr align 1 %m0, i64 1, i1 false)
  store ptr @"lambda.0.invoke", ptr %v31, align 8
  %t0 = call i32 @"?f@B@@QEAAHXZ"(ptr %v30)
  %t1 = load ptr, ptr %v31, align 8
  %t2 = call i32 %t1(i32 4)
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$twice@H@@YAHH@Z"(i32 21)
  %t5 = add nsw i32 %t3, %t4
  %t6 = call double @"??$twice@N@@YANN@Z"(double 0x3FF8000000000000)
  %t7 = fptosi double %t6 to i32
  %t8 = add nsw i32 %t5, %t7
  ret i32 %t8
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v15 = alloca i32, align 4
  store i32 %a0, ptr %v15, align 4
  %t0 = load i32, ptr %v15, align 4
  %t1 = sub nsw i32 %t0, 1
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"?f@B@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v14 = alloca [1 x i8], align 1
  %v17 = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v14, ptr align 1 %m0, i64 1, i1 false)
  store ptr @"lambda.1.invoke", ptr %v17, align 8
  store ptr @"lambda.1.invoke", ptr %v18, align 8
  %t0 = load ptr, ptr %v17, align 8
  %t1 = call i32 %t0(i32 10)
  %t2 = load ptr, ptr %v18, align 8
  %t3 = call i32 %t2(i32 20)
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"?f@B@@QEAAHXZ" = comdat any

define internal i32 @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %v25 = alloca i32, align 4
  store i32 %a0, ptr %v25, align 4
  %t0 = load i32, ptr %v25, align 4
  %t1 = load i32, ptr %v25, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"??$twice@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v21 = alloca i32, align 4
  %v24 = alloca [1 x i8], align 1
  %v26 = alloca ptr, align 8
  store i32 %a0, ptr %v21, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v24, ptr align 1 %m0, i64 1, i1 false)
  store ptr @"lambda.2.invoke", ptr %v26, align 8
  %t0 = load ptr, ptr %v26, align 8
  %t1 = load i32, ptr %v21, align 4
  %t2 = call i32 %t0(i32 %t1)
  ret i32 %t2
}

$"??$twice@H@@YAHH@Z" = comdat any

define internal double @"lambda.3"(ptr %closure, double %a0) {
L0:
  %v25 = alloca double, align 8
  store double %a0, ptr %v25, align 8
  %t0 = load double, ptr %v25, align 8
  %t1 = load double, ptr %v25, align 8
  %t2 = fadd double %t0, %t1
  ret double %t2
}

define linkonce_odr dso_local double @"??$twice@N@@YANN@Z"(double %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v21 = alloca double, align 8
  %v24 = alloca [1 x i8], align 1
  %v26 = alloca ptr, align 8
  store double %a0, ptr %v21, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v24, ptr align 1 %m0, i64 1, i1 false)
  store ptr @"lambda.3.invoke", ptr %v26, align 8
  %t0 = load ptr, ptr %v26, align 8
  %t1 = load double, ptr %v21, align 8
  %t2 = call double %t0(double %t1)
  ret double %t2
}

$"??$twice@N@@YANN@Z" = comdat any

define internal i32 @"lambda.0.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.0"(ptr null, i32 %a0)
  ret i32 %r
}

define internal i32 @"lambda.1.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.1"(ptr null, i32 %a0)
  ret i32 %r
}

define internal i32 @"lambda.2.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.2"(ptr null, i32 %a0)
  ret i32 %r
}

define internal double @"lambda.3.invoke"(double %a0) {
L0:
  %r = call double @"lambda.3"(ptr null, double %a0)
  ret double %r
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

