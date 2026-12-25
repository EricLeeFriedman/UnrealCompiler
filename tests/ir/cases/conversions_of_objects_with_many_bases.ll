target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?taken@@YAHUAny@@@Z"(ptr %a0) {
L0:
  %v34 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [1 x i8], align 1
  %v37 = alloca [4 x i8], align 4
  %v38 = alloca [4 x i8], align 4
  %v39 = alloca i32, align 4
  %v40 = alloca [1 x i8], align 1
  %v41 = alloca [4 x i8], align 4
  %v42 = alloca [4 x i8], align 4
  %v43 = alloca [4 x i8], align 4
  store i32 4, ptr %v37, align 4
  call void @"??BRoot@@QEBA?AUTag@@XZ"(ptr %v37, ptr sret([4 x i8]) align 4 %v38)
  %t0 = call i32 @"??BRoot@@QEBAHXZ"(ptr %v37)
  store i32 %t0, ptr %v39, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v40, i64 1, i1 false)
  %t1 = load i8, ptr %m0, align 1
  %t2 = call ptr (ptr, ...) @"??0Any@@QEAA@ZZ"(ptr %v41, i8 %t1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v40, i64 1, i1 false)
  %t3 = load i8, ptr %m1, align 1
  %t4 = call ptr (ptr, ...) @"??0Any@@QEAA@ZZ"(ptr %v42, i8 %t3)
  %t5 = call ptr @"??0Any@@QEAA@AEBU0@@Z"(ptr %v43, ptr %v41)
  %t6 = load i32, ptr %v38, align 4
  %t7 = load i32, ptr %v39, align 4
  %t8 = mul nsw i32 %t7, 10
  %t9 = add nsw i32 %t6, %t8
  %t10 = load i32, ptr %v41, align 4
  %t11 = mul nsw i32 %t10, 100
  %t12 = add nsw i32 %t9, %t11
  %t13 = load i32, ptr %v42, align 4
  %t14 = mul nsw i32 %t13, 1000
  %t15 = add nsw i32 %t12, %t14
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m3, ptr align 1 %v40, i64 1, i1 false)
  %t16 = load i8, ptr %m3, align 1
  %t17 = call ptr (ptr, ...) @"??0Any@@QEAA@ZZ"(ptr %m2, i8 %t16)
  %t18 = call i32 @"?taken@@YAHUAny@@@Z"(ptr %m2)
  %t19 = mul nsw i32 %t18, 10000
  %t20 = add nsw i32 %t15, %t19
  %t21 = load i32, ptr %v43, align 4
  %t22 = mul nsw i32 %t21, 100000
  %t23 = add nsw i32 %t20, %t22
  ret i32 %t23
}

define linkonce_odr dso_local void @"??BRoot@@QEBA?AUTag@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  store i32 %t2, ptr %ret, align 4
  ret void
}

$"??BRoot@@QEBA?AUTag@@XZ" = comdat any

define linkonce_odr dso_local i32 @"??BRoot@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??BRoot@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0Any@@QEAA@ZZ"(ptr %this, ...) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Any@@QEAA@ZZ" = comdat any

define linkonce_odr dso_local ptr @"??0Any@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v32, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 10
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Any@@QEAA@AEBU0@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

