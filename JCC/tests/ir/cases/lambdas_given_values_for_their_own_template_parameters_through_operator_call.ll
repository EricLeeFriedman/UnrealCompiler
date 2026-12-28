target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"lambda.3"(ptr %closure) {
L0:
  %v22 = alloca ptr, align 8
  %v25 = alloca [1 x i8], align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v22, align 8
  %t0 = load ptr, ptr %v22, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = call i32 @"?Weight@?$Model@$00@@QEBAHXZ"(ptr %v25)
  %t4 = add nsw i32 %t2, %t3
  %t5 = load ptr, ptr %v22, align 8
  store i32 %t4, ptr %t5, align 4
  ret void
}

define internal void @"lambda.4"(ptr %closure) {
L0:
  %v22 = alloca ptr, align 8
  %v25 = alloca [1 x i8], align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v22, align 8
  %t0 = load ptr, ptr %v22, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = call i32 @"?Weight@?$Model@$02@@QEBAHXZ"(ptr %v25)
  %t4 = add nsw i32 %t2, %t3
  %t5 = load ptr, ptr %v22, align 8
  store i32 %t4, ptr %t5, align 4
  ret void
}

define internal void @"lambda.5"(ptr %closure) {
L0:
  %v22 = alloca ptr, align 8
  %v25 = alloca [1 x i8], align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v22, align 8
  %t0 = load ptr, ptr %v22, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = call i32 @"?Weight@?$Model@$0A@@@QEBAHXZ"(ptr %v25)
  %t4 = add nsw i32 %t2, %t3
  %t5 = load ptr, ptr %v22, align 8
  store i32 %t4, ptr %t5, align 4
  ret void
}

define internal i32 @"lambda.6"(ptr %closure, i32 %a0) {
L0:
  %v29 = alloca i32, align 4
  store i32 %a0, ptr %v29, align 4
  %t0 = load i32, ptr %v29, align 4
  %t1 = mul nsw i32 %t0, 4
  ret i32 %t1
}

define internal i32 @"lambda.7"(ptr %closure, i32 %a0) {
L0:
  %v32 = alloca i32, align 4
  store i32 %a0, ptr %v32, align 4
  %t0 = load i32, ptr %v32, align 4
  %t1 = load i32, ptr %v32, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v22 = alloca i32, align 4
  %v23 = alloca [8 x i8], align 8
  %v26 = alloca [1 x i8], align 1
  %v30 = alloca [1 x i8], align 1
  store i32 0, ptr %v22, align 4
  store ptr %v22, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v23, ptr align 8 %m0, i64 8, i1 false)
  call void @"lambda.3"(ptr %v23)
  call void @"lambda.4"(ptr %v23)
  call void @"lambda.5"(ptr %v23)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v26, ptr align 1 %m1, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v30, ptr align 1 %m2, i64 1, i1 false)
  %t0 = load i32, ptr %v22, align 4
  %t1 = call i32 @"lambda.6"(ptr %v26, i32 5)
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"lambda.7"(ptr %v30, i32 4)
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define linkonce_odr dso_local i32 @"?Weight@?$Model@$00@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = mul nsw i32 1, 3
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"?Weight@?$Model@$00@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?Weight@?$Model@$02@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = mul nsw i32 3, 3
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"?Weight@?$Model@$02@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?Weight@?$Model@$0A@@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = mul nsw i32 0, 3
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"?Weight@?$Model@$0A@@@QEBAHXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

