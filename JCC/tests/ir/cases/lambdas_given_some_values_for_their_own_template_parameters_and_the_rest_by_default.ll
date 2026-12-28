target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"lambda.1"(ptr %closure) {
L0:
  %v18 = alloca ptr, align 8
  %v23 = alloca [1 x i8], align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v18, align 8
  %t0 = call i32 @"?Sum@?$Table@$0BA@$0BA@@@QEBAIXZ"(ptr %v23)
  %t1 = load ptr, ptr %v18, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add i32 %t2, %t0
  store i32 %t3, ptr %t1, align 4
  ret void
}

define internal void @"lambda.2"(ptr %closure) {
L0:
  %v18 = alloca ptr, align 8
  %v23 = alloca [1 x i8], align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v18, align 8
  %t0 = call i32 @"?Sum@?$Table@$0BA@$0CA@@@QEBAIXZ"(ptr %v23)
  %t1 = load ptr, ptr %v18, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add i32 %t2, %t0
  store i32 %t3, ptr %t1, align 4
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v18 = alloca i32, align 4
  %v19 = alloca [8 x i8], align 8
  store i32 0, ptr %v18, align 4
  store ptr %v18, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v19, ptr align 8 %m0, i64 8, i1 false)
  call void @"lambda.1"(ptr %v19)
  call void @"lambda.2"(ptr %v19)
  %t0 = load i32, ptr %v18, align 4
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"?Sum@?$Table@$0BA@$0BA@@@QEBAIXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = mul i32 16, 1000
  %t1 = add i32 %t0, 16
  ret i32 %t1
}

$"?Sum@?$Table@$0BA@$0BA@@@QEBAIXZ" = comdat any

define linkonce_odr dso_local i32 @"?Sum@?$Table@$0BA@$0CA@@@QEBAIXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = mul i32 16, 1000
  %t1 = add i32 %t0, 32
  ret i32 %t1
}

$"?Sum@?$Table@$0BA@$0CA@@@QEBAIXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

