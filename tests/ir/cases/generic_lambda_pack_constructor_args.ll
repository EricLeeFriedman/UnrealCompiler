target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"lambda.1"(ptr %closure, ptr sret([4 x i8]) align 4 %ret, i32 %a0, i32 %a1) {
L0:
  %v37 = alloca i32, align 4
  %v38 = alloca i32, align 4
  store i32 %a0, ptr %v37, align 4
  store i32 %a1, ptr %v38, align 4
  %t0 = load i32, ptr %v37, align 4
  %t1 = load i32, ptr %v38, align 4
  %t2 = call ptr @"??0?$tup@HH@@QEAA@HH@Z"(ptr %ret, i32 %t0, i32 %t1)
  ret void
}

define dso_local i32 @"?c@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %v19 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v19, ptr align 1 %m0, i64 1, i1 false)
  call void @"lambda.1"(ptr %v19, ptr sret([4 x i8]) align 4 %m1, i32 1, i32 2)
  %t0 = load i32, ptr %m1, align 4
  ret i32 %t0
}

define internal void @"lambda.3"(ptr %closure, ptr sret([4 x i8]) align 4 %ret) {
L0:
  %t0 = call ptr @"??0?$tup@$$V@@QEAA@XZ"(ptr %ret)
  ret void
}

define dso_local i32 @"?d@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %v22 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v22, ptr align 1 %m0, i64 1, i1 false)
  call void @"lambda.3"(ptr %v22, ptr sret([4 x i8]) align 4 %m1)
  %t0 = load i32, ptr %m1, align 4
  ret i32 %t0
}

define dso_local i32 @"?g@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f@$$V@@YAHXZ"()
  ret i32 %t0
}

define internal i32 @"lambda.5"(ptr %closure) {
L0:
  %t0 = trunc i64 0 to i32
  ret i32 %t0
}

define dso_local i32 @"?h@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v30 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v30, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i32 @"lambda.5"(ptr %v30)
  ret i32 %t0
}

define internal void @"lambda.7"(ptr %closure, ptr sret([4 x i8]) align 4 %ret) {
L0:
  %t0 = call ptr @"??0?$tup@H@@QEAA@H@Z"(ptr %ret, i32 5)
  ret void
}

define dso_local i32 @"?i@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %v33 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v33, ptr align 1 %m0, i64 1, i1 false)
  call void @"lambda.7"(ptr %v33, ptr sret([4 x i8]) align 4 %m1)
  %t0 = load i32, ptr %m1, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?c@@YAHXZ"()
  %t1 = call i32 @"?d@@YAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"?g@@YAHXZ"()
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"?h@@YAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  %t7 = call i32 @"?i@@YAHXZ"()
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

define linkonce_odr dso_local ptr @"??0?$tup@HH@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca i32, align 4
  %v38 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v37, align 4
  store i32 %a1, ptr %v38, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = trunc i64 2 to i32
  %t3 = load i32, ptr %v37, align 4
  %t4 = add nsw i32 0, %t3
  %t5 = load i32, ptr %v38, align 4
  %t6 = add nsw i32 %t4, %t5
  %t7 = add nsw i32 %t2, %t6
  store i32 %t7, ptr %t1, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0?$tup@HH@@QEAA@HH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$tup@$$V@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = trunc i64 0 to i32
  %t3 = add nsw i32 %t2, 0
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$tup@$$V@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@$$V@@YAHXZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0?$tup@$$V@@QEAA@XZ"(ptr %m0)
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

$"??$f@$$V@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$tup@H@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v37, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = trunc i64 1 to i32
  %t3 = load i32, ptr %v37, align 4
  %t4 = add nsw i32 0, %t3
  %t5 = add nsw i32 %t2, %t4
  store i32 %t5, ptr %t1, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0?$tup@H@@QEAA@H@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

