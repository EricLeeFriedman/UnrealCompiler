target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %v60 = alloca [4 x i8], align 4
  %v61 = alloca [4 x i8], align 4
  %v62 = alloca [4 x i8], align 4
  %v63 = alloca [4 x i8], align 4
  %v64 = alloca [4 x i8], align 4
  %v65 = alloca [4 x i8], align 4
  %v66 = alloca [4 x i8], align 4
  %v67 = alloca [4 x i8], align 4
  %v68 = alloca [4 x i8], align 4
  %v69 = alloca [4 x i8], align 4
  %v70 = alloca [4 x i8], align 4
  %v71 = alloca [4 x i8], align 4
  %v72 = alloca [4 x i8], align 4
  %v73 = alloca [4 x i8], align 4
  %v74 = alloca [4 x i8], align 4
  %v75 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0B@@QEAA@XZ"(ptr %v60)
  %t1 = call ptr @"??0B@@QEAA@XZ"(ptr %v61)
  %t2 = call ptr @"??0B@@QEAA@XZ"(ptr %v62)
  %t3 = call ptr @"??0D@@QEAA@XZ"(ptr %v63)
  %t4 = call ptr @"??0D@@QEAA@XZ"(ptr %v64)
  %t5 = call ptr @"??0D@@QEAA@XZ"(ptr %v65)
  %t6 = call ptr @"??0D@@QEAA@XZ"(ptr %v66)
  %t7 = call ptr @"??0D@@QEAA@XZ"(ptr %m0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v60, ptr align 4 %m0, i64 4, i1 false)
  %t8 = call ptr @"??BWL@@QEAAAEAUD@@XZ"(ptr %v64)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v61, ptr align 4 %t8, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v62, ptr align 4 %v63, i64 4, i1 false)
  %t9 = call ptr @"??BWC@@QEBAAEBUD@@XZ"(ptr %v65)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v62, ptr align 4 %t9, i64 4, i1 false)
  %t10 = call ptr @"??BWR@@QEAA$$QEAUD@@XZ"(ptr %v66)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v60, ptr align 4 %t10, i64 4, i1 false)
  store i32 3, ptr %v67, align 4
  store i32 3, ptr %v68, align 4
  store i32 3, ptr %v69, align 4
  %t11 = call ptr @"??0E@@QEAA@XZ"(ptr %v70)
  %t12 = call ptr @"??0E@@QEAA@XZ"(ptr %v71)
  %t13 = call ptr @"??0E@@QEAA@XZ"(ptr %v72)
  %t14 = call ptr @"??BXL@@QEAAAEAUE@@XZ"(ptr %v71)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v67, ptr align 4 %t14, i64 4, i1 false)
  %t15 = call ptr @"??BXC@@QEBAAEBUE@@XZ"(ptr %v72)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v68, ptr align 4 %t15, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v69, ptr align 4 %v70, i64 4, i1 false)
  store i32 2, ptr %v73, align 4
  store i32 2, ptr %v74, align 4
  %t16 = call ptr @"??0F@@QEAA@XZ"(ptr %v75)
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 4, i1 false)
  %t17 = call ptr @"??0F@@QEAA@XZ"(ptr %m2)
  %t18 = call ptr @"??BYC@@QEBAAEBUF@@XZ"(ptr %m2)
  %t19 = load i32, ptr %t18, align 4
  store i32 %t19, ptr %m1, align 4
  %t20 = load i32, ptr %m1, align 4
  %t21 = call ptr @"??4V@@QEAAAEAU0@U0@@Z"(ptr %v73, i32 %t20)
  %t22 = call ptr @"??BYC@@QEBAAEBUF@@XZ"(ptr %v75)
  %t23 = load i32, ptr %t22, align 4
  store i32 %t23, ptr %m3, align 4
  %t24 = load i32, ptr %m3, align 4
  %t25 = call ptr @"??4V@@QEAAAEAU0@U0@@Z"(ptr %v74, i32 %t24)
  %t26 = load i32, ptr %v60, align 4
  %t27 = load i32, ptr %v61, align 4
  %t28 = mul nsw i32 %t27, 3
  %t29 = add nsw i32 %t26, %t28
  %t30 = load i32, ptr %v62, align 4
  %t31 = mul nsw i32 %t30, 5
  %t32 = add nsw i32 %t29, %t31
  %t33 = mul nsw i32 %t32, 10000
  %t34 = load i32, ptr %v67, align 4
  %t35 = add nsw i32 %t33, %t34
  %t36 = load i32, ptr %v68, align 4
  %t37 = mul nsw i32 %t36, 2
  %t38 = add nsw i32 %t35, %t37
  %t39 = load i32, ptr %v69, align 4
  %t40 = mul nsw i32 %t39, 3
  %t41 = add nsw i32 %t38, %t40
  %t42 = load i32, ptr %v73, align 4
  %t43 = mul nsw i32 %t42, 100
  %t44 = add nsw i32 %t41, %t43
  %t45 = load i32, ptr %v74, align 4
  %t46 = mul nsw i32 %t45, 1000
  %t47 = add nsw i32 %t44, %t46
  ret i32 %t47
}

define linkonce_odr dso_local ptr @"??0B@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0B@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0D@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0B@@QEAA@XZ"(ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  store i32 5, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0D@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??BWL@@QEAAAEAUD@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??BWL@@QEAAAEAUD@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??BWC@@QEBAAEBUD@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??BWC@@QEBAAEBUD@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??BWR@@QEAA$$QEAUD@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??BWR@@QEAA$$QEAUD@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0E@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store i32 3, ptr %t0, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 40, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0E@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??BXL@@QEAAAEAUE@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??BXL@@QEAAAEAUE@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??BXC@@QEBAAEBUE@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??BXC@@QEBAAEBUE@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0F@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t0, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 7, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0F@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??BYC@@QEBAAEBUF@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??BYC@@QEBAAEBUF@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??4V@@QEAAAEAU0@U0@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v50 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v50, align 4
  %t0 = load i32, ptr %v50, align 4
  %t1 = add nsw i32 %t0, 10
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 %t1, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??4V@@QEAAAEAU0@U0@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

