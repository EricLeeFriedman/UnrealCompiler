target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v38 = alloca [8 x i8], align 4
  %v39 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v38, i8 0, i64 8, i1 false)
  store i32 1, ptr %v38, align 4
  %t0 = getelementptr inbounds i8, ptr %v38, i64 4
  store i32 2, ptr %t0, align 4
  store i32 1, ptr %v38, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v39, i8 0, i64 16, i1 false)
  %t1 = call i32 @"?f@C@@QEAAHXZ"(ptr %v38)
  %t2 = mul nsw i32 %t1, 100000
  %t3 = call i32 @"?g@C@@QEAAHXZ"(ptr %v38)
  %t4 = add nsw i32 %t2, %t3
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 7, ptr %m0, align 4
  %t5 = call i32 @"?f@?$TC@H@@QEAAHXZ"(ptr %m0)
  %t6 = add nsw i32 %t4, %t5
  %t7 = call i32 @"?order@D@@QEAAHH@Z"(ptr %v39, i32 1)
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %this = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

define linkonce_odr dso_local i32 @"?f@C@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v17 = alloca [8 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %t0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v17, ptr align 4 %m0, i64 8, i1 false)
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 100, ptr %t1, align 4
  %t2 = call i32 @"lambda.0"(ptr %v17)
  ret i32 %t2
}

$"?f@C@@QEAAHXZ" = comdat any

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %this = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

define linkonce_odr dso_local i32 @"?g@C@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v18 = alloca [8 x i8], align 4
  %v19 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %t0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v18, ptr align 4 %m0, i64 8, i1 false)
  %t1 = call i32 @"lambda.1"(ptr %v18)
  store i32 %t1, ptr %v19, align 4
  %t2 = load i32, ptr %v19, align 4
  %t3 = mul nsw i32 %t2, 1000
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"?g@C@@QEAAHXZ" = comdat any

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %this = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"?f@?$TC@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v26 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %t0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v26, ptr align 4 %m0, i64 4, i1 false)
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 5, ptr %t1, align 4
  %t2 = call i32 @"lambda.2"(ptr %v26)
  ret i32 %t2
}

$"?f@?$TC@H@@QEAAHXZ" = comdat any

define internal i32 @"lambda.3"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v32, align 8
  %this = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v32, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define internal i32 @"lambda.4"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 16
  store ptr %c0, ptr %v32, align 8
  %this = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v32, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define internal i32 @"lambda.5"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %this = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"?order@D@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [24 x i8], align 8
  %m1 = alloca [24 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v32 = alloca i32, align 4
  %v34 = alloca [24 x i8], align 8
  %v35 = alloca [24 x i8], align 8
  %v36 = alloca [16 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v32, align 4
  %t0 = load i32, ptr %v32, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t2, ptr align 1 %t1, i64 16, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v34, ptr align 8 %m0, i64 24, i1 false)
  %t3 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %t3, i64 16, i1 false)
  %t4 = getelementptr inbounds i8, ptr %m1, i64 16
  %t5 = load i32, ptr %v32, align 4
  store i32 %t5, ptr %t4, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v35, ptr align 8 %m1, i64 24, i1 false)
  %t6 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m2, ptr align 1 %t6, i64 16, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v36, ptr align 8 %m2, i64 16, i1 false)
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 8
  %t9 = sext i32 3 to i64
  store i64 %t9, ptr %t8, align 8
  %t10 = sext i32 10000 to i64
  %t11 = mul i64 24, %t10
  %t12 = sext i32 100 to i64
  %t13 = mul i64 24, %t12
  %t14 = add i64 %t11, %t13
  %t15 = add i64 %t14, 16
  %t16 = trunc i64 %t15 to i32
  %t17 = call i32 @"lambda.3"(ptr %v34)
  %t18 = add nsw i32 %t16, %t17
  %t19 = call i32 @"lambda.4"(ptr %v35)
  %t20 = add nsw i32 %t18, %t19
  %t21 = call i32 @"lambda.5"(ptr %v36)
  %t22 = add nsw i32 %t20, %t21
  ret i32 %t22
}

$"?order@D@@QEAAHH@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

