target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?later@Counter@@QEBAHH@Z"(ptr %this, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v26, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"?peek@Counter@@QEBAHXZ"(ptr %t0)
  %t2 = load i32, ptr %v26, align 4
  %t3 = call i32 @"?scale@Counter@@SAHH@Z"(i32 %t2)
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define dso_local i32 @"?get@Deep@N@@QEBAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 100
  ret i32 %t2
}

define dso_local i32 @"?use@@YAHPEAUCounter@@@Z"(ptr %a0) {
L0:
  %v60 = alloca ptr, align 8
  store ptr %a0, ptr %v60, align 8
  %t0 = load ptr, ptr %v60, align 8
  %t1 = call i32 @"?next@Counter@@QEAAHXZ"(ptr %t0)
  %t2 = load ptr, ptr %v60, align 8
  %t3 = call ptr @"?twice@Counter@@QEAAAEAU1@XZ"(ptr %t2)
  %t4 = call i32 @"?peek@Counter@@QEBAHXZ"(ptr %t3)
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v63 = alloca [8 x i8], align 4
  %v64 = alloca i32, align 4
  %v65 = alloca [24 x i8], align 8
  %v66 = alloca [8 x i8], align 4
  %v67 = alloca [4 x i8], align 4
  %v68 = alloca [4 x i8], align 4
  call void @"?reset@Counter@@QEAAXH@Z"(ptr %v63, i32 5)
  %t0 = call i32 @"?next@Counter@@QEAAHXZ"(ptr %v63)
  %t1 = call i32 @"?peek@Counter@@QEBAHXZ"(ptr %v63)
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"?use@@YAHPEAUCounter@@@Z"(ptr %v63)
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"?scale@Counter@@SAHH@Z"(i32 4)
  %t6 = add nsw i32 %t4, %t5
  %t7 = call i32 @"?later@Counter@@QEBAHH@Z"(ptr %v63, i32 2)
  %t8 = add nsw i32 %t6, %t7
  store i32 %t8, ptr %v64, align 4
  %t9 = sext i32 40 to i64
  call void @"?set@Wide@@QEAAX_J@Z"(ptr %v65, i64 %t9)
  %t10 = getelementptr inbounds i8, ptr %v66, i64 4
  store i32 6, ptr %t10, align 4
  store i32 21, ptr %v67, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v68, i8 0, i64 4, i1 false)
  store i32 7, ptr %v68, align 4
  %t11 = load i32, ptr %v64, align 4
  %t12 = call i64 @"?total@Wide@@QEBA_JXZ"(ptr %v65)
  %t13 = trunc i64 %t12 to i32
  %t14 = add nsw i32 %t11, %t13
  %t15 = call i32 @"?both@Derived@@QEAAHXZ"(ptr %v66)
  %t16 = add nsw i32 %t14, %t15
  %t17 = call i32 @"?get@Base@@QEBAHXZ"(ptr %v66)
  %t18 = add nsw i32 %t16, %t17
  %t19 = call i32 @"?go@Outer@@QEAAHXZ"(ptr %v67)
  %t20 = add nsw i32 %t18, %t19
  %t21 = call i32 @"?twice@Inner@Outer@@QEBAHXZ"(ptr %v67)
  %t22 = add nsw i32 %t20, %t21
  %t23 = call i32 @"?get@Deep@N@@QEBAHXZ"(ptr %v68)
  %t24 = add nsw i32 %t22, %t23
  ret i32 %t24
}

define linkonce_odr dso_local i32 @"?peek@Counter@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

$"?peek@Counter@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?scale@Counter@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v20 = alloca i32, align 4
  store i32 %a0, ptr %v20, align 4
  %t0 = load i32, ptr %v20, align 4
  %t1 = mul nsw i32 %t0, 3
  ret i32 %t1
}

$"?scale@Counter@@SAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?next@Counter@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, %t2
  store i32 %t5, ptr %t3, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = load i32, ptr %t6, align 4
  ret i32 %t7
}

$"?next@Counter@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?twice@Counter@@QEAAAEAU1@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"?next@Counter@@QEAAHXZ"(ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = call i32 @"?next@Counter@@QEAAHXZ"(ptr %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"?twice@Counter@@QEAAAEAU1@XZ" = comdat any

define linkonce_odr dso_local void @"?reset@Counter@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t0, align 4
  %t1 = load i32, ptr %v15, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  store i32 %t1, ptr %t3, align 4
  ret void
}

$"?reset@Counter@@QEAAXH@Z" = comdat any

define linkonce_odr dso_local void @"?set@Wide@@QEAAX_J@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v34, align 8
  %t0 = load i64, ptr %v34, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i64 %t0, ptr %t1, align 8
  %t2 = load i64, ptr %v34, align 8
  %t3 = sitofp i64 %t2 to double
  %t4 = fdiv double %t3, 0x4000000000000000
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  store double %t4, ptr %t6, align 8
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 16
  store i8 120, ptr %t8, align 1
  ret void
}

$"?set@Wide@@QEAAX_J@Z" = comdat any

define linkonce_odr dso_local i64 @"?total@Wide@@QEBA_JXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i64, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load double, ptr %t3, align 8
  %t5 = fptosi double %t4 to i64
  %t6 = add nsw i64 %t1, %t5
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 16
  %t9 = load i8, ptr %t8, align 1
  %t10 = sext i8 %t9 to i64
  %t11 = add nsw i64 %t6, %t10
  ret i64 %t11
}

$"?total@Wide@@QEBA_JXZ" = comdat any

define linkonce_odr dso_local i32 @"?both@Derived@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 2
  call void @"?put@Base@@QEAAXH@Z"(ptr %t0, i32 %t4)
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = call i32 @"?get@Base@@QEBAHXZ"(ptr %t5)
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 4
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t6, %t9
  ret i32 %t10
}

$"?both@Derived@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?get@Base@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?get@Base@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?go@Outer@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"?twice@Inner@Outer@@QEBAHXZ"(ptr %t0)
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

$"?go@Outer@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?twice@Inner@Outer@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

$"?twice@Inner@Outer@@QEBAHXZ" = comdat any

define linkonce_odr dso_local void @"?put@Base@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v40, align 4
  %t0 = load i32, ptr %v40, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 %t0, ptr %t1, align 4
  ret void
}

$"?put@Base@@QEAAXH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

