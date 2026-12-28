target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"lambda.0"(ptr %closure) {
L0:
  %v19 = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v19, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v20, align 8
  %t0 = load ptr, ptr %v20, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = zext i1 true to i32
  %t3 = or i32 %t1, %t2
  store i32 %t3, ptr %t0, align 4
  %t4 = zext i1 true to i32
  %t5 = shl i32 %t4, 1
  %t6 = load ptr, ptr %v20, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = or i32 %t7, %t5
  store i32 %t8, ptr %t6, align 4
  %t9 = zext i1 true to i32
  %t10 = shl i32 %t9, 2
  %t11 = load ptr, ptr %v20, align 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = or i32 %t12, %t10
  store i32 %t13, ptr %t11, align 4
  ret void
}

define internal void @"lambda.1"(ptr %closure) {
L0:
  %v20 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v20, align 8
  %t0 = zext i1 true to i32
  %t1 = shl i32 %t0, 3
  %t2 = load ptr, ptr %v20, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = or i32 %t3, %t1
  store i32 %t4, ptr %t2, align 4
  ret void
}

define internal void @"lambda.2"(ptr %closure) {
L0:
  %v17 = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v17, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v20, align 8
  %t0 = zext i1 true to i32
  %t1 = shl i32 %t0, 4
  %t2 = load ptr, ptr %v20, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = or i32 %t3, %t1
  store i32 %t4, ptr %t2, align 4
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %v17 = alloca float, align 4
  %v18 = alloca i32, align 4
  %v19 = alloca ptr, align 8
  %v20 = alloca i32, align 4
  %v21 = alloca [4 x i8], align 4
  %t0 = sitofp i32 1 to float
  store float %t0, ptr %v17, align 4
  store i32 0, ptr %v18, align 4
  store ptr %v18, ptr %v19, align 8
  store i32 0, ptr %v20, align 4
  %t1 = load ptr, ptr %v19, align 8
  store ptr %t1, ptr %m0, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v20, ptr %t2, align 8
  call void @"lambda.0"(ptr %m0)
  store ptr %v20, ptr %m1, align 8
  call void @"lambda.1"(ptr %m1)
  %t3 = load float, ptr %v17, align 4
  store float %t3, ptr %m2, align 4
  %t4 = getelementptr inbounds i8, ptr %m2, i64 8
  store ptr %v20, ptr %t4, align 8
  call void @"lambda.2"(ptr %m2)
  call void @llvm.memset.p0.i64(ptr align 4 %v21, i8 0, i64 4, i1 false)
  store i32 1, ptr %v21, align 4
  %t5 = call i32 @"?const_member@C@@QEBAHXZ"(ptr %v21)
  %t6 = shl i32 %t5, 5
  %t7 = load i32, ptr %v20, align 4
  %t8 = or i32 %t7, %t6
  store i32 %t8, ptr %v20, align 4
  %t9 = load i32, ptr %v20, align 4
  ret i32 %t9
}

define internal void @"lambda.3"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 8
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v15, align 8
  %this = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %this, ptr %this.addr, align 8
  %t0 = zext i1 true to i32
  %t1 = shl i32 %t0, 1
  %t2 = zext i1 true to i32
  %t3 = or i32 %t2, %t1
  %t4 = load ptr, ptr %v15, align 8
  store i32 %t3, ptr %t4, align 4
  ret void
}

define internal void @"lambda.4"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 8
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v15, align 8
  %this = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %this, ptr %this.addr, align 8
  %t0 = zext i1 false to i32
  %t1 = shl i32 %t0, 2
  %t2 = load ptr, ptr %v15, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = or i32 %t3, %t1
  store i32 %t4, ptr %t2, align 4
  ret void
}

define linkonce_odr dso_local i32 @"?const_member@C@@QEBAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 0, ptr %v15, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %t0, i64 4, i1 false)
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v15, ptr %t1, align 8
  call void @"lambda.3"(ptr %m0)
  %t2 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %t2, i64 4, i1 false)
  %t3 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr %v15, ptr %t3, align 8
  call void @"lambda.4"(ptr %m1)
  %t4 = load i32, ptr %v15, align 4
  ret i32 %t4
}

$"?const_member@C@@QEBAHXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

