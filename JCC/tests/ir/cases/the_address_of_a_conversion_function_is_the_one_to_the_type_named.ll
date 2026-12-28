target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v24 = alloca [4 x i8], align 4
  %v25 = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v24, i8 0, i64 4, i1 false)
  store i32 4, ptr %v24, align 4
  store ptr @"??Bs@@QEAA?AUv@@XZ", ptr %v25, align 8
  store ptr @"??Bs@@QEAA?AW4E@@XZ", ptr %v26, align 8
  store ptr @"??Bs@@QEAAHXZ", ptr %v28, align 8
  store ptr @"??Bs@@QEAA_JXZ", ptr %v29, align 8
  %t0 = load ptr, ptr %v25, align 8
  call void %t0(ptr %v24, ptr sret([4 x i8]) align 4 %m0)
  %t1 = load i32, ptr %m0, align 4
  %t2 = mul nsw i32 %t1, 1000
  %t3 = load ptr, ptr %v26, align 8
  %t4 = call i32 %t3(ptr %v24)
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t2, %t5
  %t7 = load ptr, ptr %v28, align 8
  %t8 = call i32 %t7(ptr %v24)
  %t9 = mul nsw i32 %t8, 10000
  %t10 = add nsw i32 %t6, %t9
  %t11 = load ptr, ptr %v29, align 8
  %t12 = call i64 %t11(ptr %v24)
  %t13 = trunc i64 %t12 to i32
  %t14 = add nsw i32 %t10, %t13
  ret i32 %t14
}

define linkonce_odr dso_local void @"??Bs@@QEAA?AUv@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  store i32 %t2, ptr %ret, align 4
  ret void
}

$"??Bs@@QEAA?AUv@@XZ" = comdat any

define linkonce_odr dso_local i32 @"??Bs@@QEAA?AW4E@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 3
}

$"??Bs@@QEAA?AW4E@@XZ" = comdat any

define linkonce_odr dso_local i32 @"??Bs@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??Bs@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i64 @"??Bs@@QEAA_JXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = mul nsw i64 %t2, 100
  ret i64 %t3
}

$"??Bs@@QEAA_JXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

