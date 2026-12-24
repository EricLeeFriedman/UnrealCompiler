target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@n0@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v25 = alloca [4 x i8], align 4
  %v26 = alloca i32, align 4
  %v27 = alloca i32, align 4
  store i32 4, ptr %v25, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 4, ptr %m0, align 4
  %t0 = call i32 @"?a@S@n0@@QEBAHXZ"(ptr %m0)
  %t1 = mul nsw i32 %t0, 10
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 4, ptr %m1, align 4
  %t2 = call i32 @"?b@S@n0@@QEAAHXZ"(ptr %m1)
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v26, align 4
  store i32 294, ptr %v27, align 4
  %t4 = load i32, ptr %v26, align 4
  %t5 = mul nsw i32 %t4, 1000
  %t6 = load i32, ptr %v27, align 4
  %t7 = add nsw i32 %t5, %t6
  %t8 = call i32 @"?c@S@n0@@QEAAHXZ"(ptr %v25)
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v29 = alloca i32, align 4
  store i32 0, ptr %v29, align 4
  %t0 = load i32, ptr %v29, align 4
  %t1 = mul nsw i32 %t0, 31
  %t2 = call i32 @"?run@n0@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v29, align 4
  %t4 = load i32, ptr %v29, align 4
  ret i32 %t4
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"?k@S@n0@@QEBAHXZ"(ptr %t0)
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"?a@S@n0@@QEBAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = call i32 @"lambda.0"(ptr %m0)
  ret i32 %t1
}

$"?a@S@n0@@QEBAHXZ" = comdat any

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"?k@S@n0@@QEAAHXZ"(ptr %t0)
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"?b@S@n0@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = call i32 @"lambda.1"(ptr %m0)
  ret i32 %t1
}

$"?b@S@n0@@QEAAHXZ" = comdat any

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %this = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"?k@S@n0@@QEBAHXZ"(ptr %t0)
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"?c@S@n0@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v21 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %t0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v21, ptr align 4 %m0, i64 4, i1 false)
  %t1 = call i32 @"lambda.2"(ptr %v21)
  ret i32 %t1
}

$"?c@S@n0@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?k@S@n0@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?k@S@n0@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?k@S@n0@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"?k@S@n0@@QEAAHXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

