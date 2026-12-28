target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [8 x i8], align 8
  %v36 = alloca [8 x i8], align 4
  %v37 = alloca float, align 4
  %v38 = alloca float, align 4
  %v39 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v36, i8 0, i64 8, i1 false)
  %t0 = sitofp i32 3 to float
  store float %t0, ptr %v36, align 4
  %t1 = getelementptr inbounds i8, ptr %v36, i64 4
  %t2 = sitofp i32 2 to float
  store float %t2, ptr %t1, align 4
  %t3 = sitofp i32 5 to float
  store float %t3, ptr %v37, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v36, i64 8, i1 false)
  %t4 = load i64, ptr %m0, align 4
  %t5 = call i64 @"?qx@@YA?AUget_x@@UV@@@Z"(i64 %t4)
  store i64 %t5, ptr %m1, align 4
  %t6 = call float @"??Bget_x@@QEBAMXZ"(ptr %m1)
  %t7 = load float, ptr %v37, align 4
  %t8 = fmul float %t6, %t7
  store float %t8, ptr %v38, align 4
  %t9 = sext i32 4 to i64
  %t10 = call ptr @"??0Span@@QEAA@_J@Z"(ptr %m2, i64 %t9)
  call void @"??D@YA?AUSpan@@MAEBU0@@Z"(ptr sret([8 x i8]) align 8 %v39, float 0x4000000000000000, ptr %m2)
  %t11 = load float, ptr %v38, align 4
  %t12 = fptosi float %t11 to i32
  %t13 = load i64, ptr %v39, align 8
  %t14 = trunc i64 %t13 to i32
  %t15 = mul nsw i32 %t14, 10
  %t16 = add nsw i32 %t12, %t15
  ret i32 %t16
}

define linkonce_odr dso_local i64 @"?qx@@YA?AUget_x@@UV@@@Z"(i64 %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v33 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v33, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v33, i64 8, i1 false)
  %t0 = load i64, ptr %m0, align 4
  ret i64 %t0
}

$"?qx@@YA?AUget_x@@UV@@@Z" = comdat any

define linkonce_odr dso_local float @"??Bget_x@@QEBAMXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load float, ptr %t0, align 4
  ret float %t1
}

$"??Bget_x@@QEBAMXZ" = comdat any

define linkonce_odr dso_local ptr @"??0Span@@QEAA@_J@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i64, ptr %v26, align 8
  store i64 %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Span@@QEAA@_J@Z" = comdat any

define linkonce_odr dso_local void @"??D@YA?AUSpan@@MAEBU0@@Z"(ptr sret([8 x i8]) align 8 %ret, float %a0, ptr %a1) comdat {
L0:
  %v30 = alloca float, align 4
  %v31 = alloca ptr, align 8
  store float %a0, ptr %v30, align 4
  store ptr %a1, ptr %v31, align 8
  %t0 = load ptr, ptr %v31, align 8
  %t1 = load float, ptr %v30, align 4
  call void @"??DSpan@@QEBA?AU0@M@Z"(ptr %t0, ptr sret([8 x i8]) align 8 %ret, float %t1)
  ret void
}

$"??D@YA?AUSpan@@MAEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??DSpan@@QEBA?AU0@M@Z"(ptr %this, ptr sret([8 x i8]) align 8 %ret, float %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca float, align 4
  store ptr %this, ptr %this.addr, align 8
  store float %a0, ptr %v28, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i64, ptr %t0, align 8
  %t2 = load float, ptr %v28, align 4
  %t3 = sitofp i64 %t1 to float
  %t4 = fmul float %t3, %t2
  %t5 = fptosi float %t4 to i64
  %t6 = call ptr @"??0Span@@QEAA@_J@Z"(ptr %ret, i64 %t5)
  ret void
}

$"??DSpan@@QEBA?AU0@M@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

