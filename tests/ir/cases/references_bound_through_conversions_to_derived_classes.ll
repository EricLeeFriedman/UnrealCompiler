target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?g@@YAHAEBUSCB@@@Z"(ptr %a0) {
L0:
  %v36 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  %t0 = load ptr, ptr %v36, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v39 = alloca [20 x i8], align 4
  %v40 = alloca [32 x i8], align 8
  %v41 = alloca [32 x i8], align 8
  %v42 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v39, i8 0, i64 20, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v39, i8 0, i64 12, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v39, i64 12
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 4, i1 false)
  %t1 = getelementptr inbounds i8, ptr %v39, i64 12
  store i32 5, ptr %t1, align 4
  %t2 = sext i32 0 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %v39, i64 %t3
  store i32 1, ptr %t4, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v40, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v40, i8 0, i64 20, i1 false)
  %t5 = getelementptr inbounds i8, ptr %v40, i64 24
  call void @llvm.memset.p0.i64(ptr align 8 %t5, i8 0, i64 8, i1 false)
  %t6 = getelementptr inbounds i8, ptr %v40, i64 24
  store ptr %v39, ptr %t6, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v41, ptr align 8 %v40, i64 32, i1 false)
  %t7 = getelementptr inbounds i8, ptr %v40, i64 24
  %t8 = call ptr @"??BEvBase@@QEAAAEAUSM@@XZ"(ptr %t7)
  %t9 = getelementptr inbounds i8, ptr %t8, i64 12
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %t9, i64 4, i1 false)
  %t10 = call ptr @"??0It@@QEAA@AEBUSCB@@H@Z"(ptr %v42, ptr %m0, i32 2)
  %t11 = load i32, ptr %v42, align 4
  %t12 = getelementptr inbounds i8, ptr %v41, i64 24
  %t13 = call ptr @"??BEvBase@@QEBAAEBUSM@@XZ"(ptr %t12)
  %t14 = getelementptr inbounds i8, ptr %t13, i64 12
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %t14, i64 4, i1 false)
  %t15 = call i32 @"?g@@YAHAEBUSCB@@@Z"(ptr %m1)
  %t16 = mul nsw i32 %t15, 10
  %t17 = add nsw i32 %t11, %t16
  ret i32 %t17
}

define linkonce_odr dso_local ptr @"??BEvBase@@QEAAAEAUSM@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??BEvBase@@QEAAAEAUSM@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0It@@QEAA@AEBUSCB@@H@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  %v34 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v33, align 8
  store i32 %a1, ptr %v34, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v33, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = load i32, ptr %v34, align 4
  %t5 = add nsw i32 %t3, %t4
  store i32 %t5, ptr %t1, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0It@@QEAA@AEBUSCB@@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??BEvBase@@QEBAAEBUSM@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??BEvBase@@QEBAAEBUSM@@XZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

