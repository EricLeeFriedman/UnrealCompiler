target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v32 = alloca i32, align 4
  store i32 7, ptr %v32, align 4
  %t0 = call i32 @"?t14@n0@@YAHXZ"()
  %t1 = load i32, ptr %v32, align 4
  %t2 = call i32 @"?add@@YAIIH@Z"(i32 %t1, i32 %t0)
  store i32 %t2, ptr %v32, align 4
  %t3 = call i32 @"?t15@n0@@YAHXZ"()
  %t4 = load i32, ptr %v32, align 4
  %t5 = call i32 @"?add@@YAIIH@Z"(i32 %t4, i32 %t3)
  store i32 %t5, ptr %v32, align 4
  %t6 = load i32, ptr %v32, align 4
  %t7 = and i32 %t6, 2147483647
  ret i32 %t7
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v14 = alloca i32, align 4
  %v18 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v14, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v18, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v14, align 4
  store i32 %t0, ptr %v18, align 4
  %t1 = call i32 @"?g@<unnamed-type-s>@?1???$?RH@<lambda_1>@?1??t14@?A0x74C3D617@n0@@YAHXZ@QEBA@H@Z@QEAAHXZ"(ptr %v18)
  ret i32 %t1
}

define internal i32 @"?t14@n0@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v13 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v13, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i32 @"lambda.1"(ptr %v13, i32 1)
  ret i32 %t0
}

define internal i32 @"?add@@YAIIH@Z"(i32 %a0, i32 %a1) {
L0:
  %v28 = alloca i32, align 4
  %v29 = alloca i32, align 4
  store i32 %a0, ptr %v28, align 4
  store i32 %a1, ptr %v29, align 4
  %t0 = load i32, ptr %v28, align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v29, align 4
  %t3 = add i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?t15@n0@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$q@H@n0@@YAHH@Z"(i32 1)
  %t1 = call i32 @"??$q@N@n0@@YAHN@Z"(double 0x4004000000000000)
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"?g@<unnamed-type-s>@?1???$?RH@<lambda_1>@?1??t14@?A0x74C3D617@n0@@YAHXZ@QEBA@H@Z@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?g@<unnamed-type-s>@?1???$?RH@<lambda_1>@?1??t14@?A0x74C3D617@n0@@YAHXZ@QEBA@H@Z@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$q@H@n0@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v20 = alloca i32, align 4
  %v26 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v20, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v26, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v20, align 4
  store i32 %t0, ptr %v26, align 4
  %t1 = call i32 @"?g@<unnamed-type-s>@?1???$q@H@n0@@YAHH@Z@QEAAHXZ"(ptr %v26)
  ret i32 %t1
}

$"??$q@H@n0@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$q@N@n0@@YAHN@Z"(double %a0) comdat {
L0:
  %v20 = alloca double, align 8
  %v26 = alloca [8 x i8], align 8
  store double %a0, ptr %v20, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v26, i8 0, i64 8, i1 false)
  %t0 = load double, ptr %v20, align 8
  store double %t0, ptr %v26, align 8
  %t1 = call i32 @"?g@<unnamed-type-s>@?1???$q@N@n0@@YAHN@Z@QEAAHXZ"(ptr %v26)
  ret i32 %t1
}

$"??$q@N@n0@@YAHN@Z" = comdat any

define linkonce_odr dso_local i32 @"?g@<unnamed-type-s>@?1???$q@H@n0@@YAHH@Z@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?g@<unnamed-type-s>@?1???$q@H@n0@@YAHH@Z@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@<unnamed-type-s>@?1???$q@N@n0@@YAHN@Z@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load double, ptr %t0, align 8
  %t2 = fptosi double %t1 to i32
  ret i32 %t2
}

$"?g@<unnamed-type-s>@?1???$q@N@n0@@YAHN@Z@QEAAHXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

