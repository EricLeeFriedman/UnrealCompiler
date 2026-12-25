target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?make@@YA?AUW@@XZ"(ptr sret([36 x i8]) align 4 %ret) {
L0:
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 36, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 12, i1 false)
  store i32 1, ptr %ret, align 4
  %t0 = getelementptr inbounds i8, ptr %ret, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %ret, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %ret, i64 12
  call void @llvm.memset.p0.i64(ptr align 4 %t2, i8 0, i64 12, i1 false)
  store i32 4, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  store i32 5, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %t2, i64 8
  store i32 6, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %ret, i64 24
  call void @llvm.memset.p0.i64(ptr align 4 %t5, i8 0, i64 12, i1 false)
  store i32 7, ptr %t5, align 4
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  store i32 8, ptr %t6, align 4
  %t7 = getelementptr inbounds i8, ptr %t5, i64 8
  store i32 9, ptr %t7, align 4
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [36 x i8], align 4
  %v26 = alloca [36 x i8], align 4
  %v27 = alloca ptr, align 8
  call void @"?make@@YA?AUW@@XZ"(ptr sret([36 x i8]) align 4 %v26)
  store ptr %v26, ptr %v27, align 8
  %t0 = call ptr @"??CW@@QEGAAPEAUQ@@XZ"(ptr %v26)
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v27, align 8
  %t3 = call ptr @"??CW@@QEGBAPEBUQ@@XZ"(ptr %t2)
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t1, %t6
  call void @"?make@@YA?AUW@@XZ"(ptr sret([36 x i8]) align 4 %m0)
  %t8 = call ptr @"??CW@@QEHAAPEAUQ@@XZ"(ptr %m0)
  %t9 = getelementptr inbounds i8, ptr %t8, i64 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = mul nsw i32 %t10, 100
  %t12 = add nsw i32 %t7, %t11
  %t13 = call ptr @"??CW@@QEHAAPEAUQ@@XZ"(ptr %v26)
  %t14 = load i32, ptr %t13, align 4
  %t15 = mul nsw i32 %t14, 1000
  %t16 = add nsw i32 %t12, %t15
  ret i32 %t16
}

define linkonce_odr dso_local ptr @"??CW@@QEGAAPEAUQ@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??CW@@QEGAAPEAUQ@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??CW@@QEGBAPEBUQ@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 24
  ret ptr %t1
}

$"??CW@@QEGBAPEBUQ@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??CW@@QEHAAPEAUQ@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 12
  ret ptr %t1
}

$"??CW@@QEHAAPEAUQ@@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

