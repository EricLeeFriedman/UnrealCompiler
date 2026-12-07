target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %v27 = alloca [8 x i8], align 4
  %v28 = alloca [4 x i8], align 4
  %v29 = alloca i32, align 4
  %v30 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0Type@@QEAA@XZ"(ptr %v27)
  call void @llvm.memset.p0.i64(ptr align 4 %v28, i8 0, i64 4, i1 false)
  store i32 5, ptr %v28, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v28, i64 4, i1 false)
  %t1 = load i32, ptr %m1, align 4
  %t2 = call ptr @"??0Type@@QEAA@UName@@@Z"(ptr %m0, i32 %t1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v27, ptr align 4 %m0, i64 8, i1 false)
  %t3 = load i32, ptr %v27, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = getelementptr inbounds i8, ptr %v27, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t4, %t6
  store i32 %t7, ptr %v29, align 4
  %t8 = call ptr @"??0Type@@QEAA@H@Z"(ptr %m2, i32 3)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v27, ptr align 4 %m2, i64 8, i1 false)
  %t9 = load i32, ptr %v27, align 4
  %t10 = mul nsw i32 %t9, 10
  %t11 = getelementptr inbounds i8, ptr %v27, i64 4
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t10, %t12
  %t14 = mul nsw i32 %t13, 100
  %t15 = load i32, ptr %v29, align 4
  %t16 = add nsw i32 %t15, %t14
  store i32 %t16, ptr %v29, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 4, i1 false)
  store i32 4, ptr %m3, align 4
  %t17 = load i32, ptr %m3, align 4
  %t18 = call ptr @"??0Type@@QEAA@UName@@@Z"(ptr %v30, i32 %t17)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v27, ptr align 4 %v30, i64 8, i1 false)
  %t19 = load i32, ptr %v29, align 4
  %t20 = load i32, ptr %v27, align 4
  %t21 = mul nsw i32 %t20, 10000
  %t22 = add nsw i32 %t19, %t21
  %t23 = getelementptr inbounds i8, ptr %v27, i64 4
  %t24 = load i32, ptr %t23, align 4
  %t25 = mul nsw i32 %t24, 100000
  %t26 = add nsw i32 %t22, %t25
  ret i32 %t26
}

define linkonce_odr dso_local ptr @"??0Type@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 4, i1 false)
  store i32 0, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 1, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Type@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Type@@QEAA@UName@@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v19, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t1, ptr align 4 %v19, i64 4, i1 false)
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 7, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Type@@QEAA@UName@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Type@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v21, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 4, i1 false)
  %t2 = load i32, ptr %v21, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 9, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Type@@QEAA@H@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

