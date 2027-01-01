target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?two@@YAHUTwo@@@Z"(i32 %a0) {
L0:
  %v68 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v68, align 4
  %t0 = load i32, ptr %v68, align 4
  ret i32 %t0
}

define dso_local i32 @"?holds_two@@YAHUHoldsTwo@@@Z"(ptr %a0) {
L0:
  %v70 = alloca ptr, align 8
  store ptr %a0, ptr %v70, align 8
  %t0 = load ptr, ptr %v70, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?plain@@YAHUPlain@@@Z"(ptr %a0) {
L0:
  %v72 = alloca ptr, align 8
  store ptr %a0, ptr %v72, align 8
  %t0 = load ptr, ptr %v72, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?of_const@@YAHUConst@@@Z"(i32 %a0) {
L0:
  %v74 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v74, align 4
  %t0 = load i32, ptr %v74, align 4
  ret i32 %t0
}

define dso_local i32 @"?only@@YAHUOnly@@@Z"(i8 %a0) {
L0:
  %v76 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v76, align 1
  %t0 = load i8, ptr %v76, align 1
  %t1 = sext i8 %t0 to i32
  ret i32 %t1
}

define dso_local i32 @"?mixed@@YAHUMixed@@@Z"(i8 %a0) {
L0:
  %v78 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v78, align 1
  %t0 = load i8, ptr %v78, align 1
  %t1 = sext i8 %t0 to i32
  ret i32 %t1
}

define dso_local i32 @"?both@@YAHUBoth@@@Z"(ptr %a0) {
L0:
  %v80 = alloca ptr, align 8
  store ptr %a0, ptr %v80, align 8
  %t0 = load ptr, ptr %v80, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = mul nsw i32 %t2, 10
  %t4 = load ptr, ptr %v80, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  %t6 = load i8, ptr %t5, align 1
  %t7 = sext i8 %t6 to i32
  %t8 = add nsw i32 %t3, %t7
  ret i32 %t8
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [2 x i8], align 1
  %v83 = alloca [4 x i8], align 4
  %v84 = alloca [4 x i8], align 4
  %v85 = alloca [4 x i8], align 4
  %v86 = alloca [2 x i8], align 1
  %v87 = alloca [1 x i8], align 1
  %t0 = call ptr @"??0HoldsTwo@@QEAA@H@Z"(ptr %v83, i32 2)
  %t1 = call ptr @"??0Plain@@QEAA@H@Z"(ptr %v84, i32 3)
  %t2 = call ptr @"??0Const@@QEAA@H@Z"(ptr %v85, i32 4)
  %t3 = call ptr @"??0Both@@QEAA@H@Z"(ptr %v86, i32 5)
  %t4 = call ptr @"??0Mixed@@QEAA@H@Z"(ptr %v87, i32 1)
  %t5 = call ptr @"??0Two@@QEAA@H@Z"(ptr %m0, i32 1)
  %t6 = load i32, ptr %m0, align 4
  %t7 = call i32 @"?two@@YAHUTwo@@@Z"(i32 %t6)
  %t8 = call ptr @"??0Two@@QEAA@AEBU0@@Z"(ptr %m1, ptr %v83)
  %t9 = call i32 @"?holds_two@@YAHUHoldsTwo@@@Z"(ptr %m1)
  %t10 = mul nsw i32 %t9, 2
  %t11 = add nsw i32 %t7, %t10
  %t12 = call ptr @"??$?0AEAUTaking@@@Taking@@QEAA@AEAU0@@Z"(ptr %m2, ptr %v84)
  %t13 = call i32 @"?plain@@YAHUPlain@@@Z"(ptr %m2)
  %t14 = mul nsw i32 %t13, 3
  %t15 = add nsw i32 %t11, %t14
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m3, ptr align 4 %v85, i64 4, i1 false)
  %t16 = load i32, ptr %m3, align 4
  %t17 = call i32 @"?of_const@@YAHUConst@@@Z"(i32 %t16)
  %t18 = mul nsw i32 %t17, 5
  %t19 = add nsw i32 %t15, %t18
  %t20 = call ptr @"??0Only@@QEAA@H@Z"(ptr %m4, i32 6)
  %t21 = load i8, ptr %m4, align 1
  %t22 = call i32 @"?only@@YAHUOnly@@@Z"(i8 %t21)
  %t23 = mul nsw i32 %t22, 7
  %t24 = add nsw i32 %t19, %t23
  %t25 = call ptr @"??0Mixed@@QEAA@AEAU0@@Z"(ptr %m5, ptr %v87)
  %t26 = load i8, ptr %m5, align 1
  %t27 = call i32 @"?mixed@@YAHUMixed@@@Z"(i8 %t26)
  %t28 = mul nsw i32 %t27, 11
  %t29 = add nsw i32 %t24, %t28
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m6, ptr align 1 %v86, i64 1, i1 false)
  %t30 = getelementptr inbounds i8, ptr %m6, i64 1
  %t31 = getelementptr inbounds i8, ptr %v86, i64 1
  %t32 = call ptr @"??0Mixed@@QEAA@AEAU0@@Z"(ptr %t30, ptr %t31)
  %t33 = call i32 @"?both@@YAHUBoth@@@Z"(ptr %m6)
  %t34 = mul nsw i32 %t33, 1000
  %t35 = add nsw i32 %t29, %t34
  ret i32 %t35
}

define linkonce_odr dso_local ptr @"??0HoldsTwo@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v23, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v23, align 4
  %t3 = call ptr @"??0Two@@QEAA@H@Z"(ptr %t1, i32 %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0HoldsTwo@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Plain@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v37, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v37, align 4
  %t3 = call ptr @"??0Taking@@QEAA@H@Z"(ptr %t1, i32 %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Plain@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Const@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v44 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v44, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v44, align 4
  %t3 = call ptr @"??0Taking@@QEAA@H@Z"(ptr %t1, i32 %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Const@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Both@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v66 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v66, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v66, align 4
  %t2 = call ptr @"??0Only@@QEAA@H@Z"(ptr %t0, i32 %t1)
  %t3 = getelementptr inbounds i8, ptr %t0, i64 1
  %t4 = load i32, ptr %v66, align 4
  %t5 = add nsw i32 %t4, 1
  %t6 = call ptr @"??0Mixed@@QEAA@H@Z"(ptr %t3, i32 %t5)
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0Both@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Mixed@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v58 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v58, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v58, align 4
  %t3 = trunc i32 %t2 to i8
  store i8 %t3, ptr %t1, align 1
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Mixed@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Two@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v14, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Two@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Two@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v16, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 100
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Two@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0AEAUTaking@@@Taking@@QEAA@AEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 77, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0AEAUTaking@@@Taking@@QEAA@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Only@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v51 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v51, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v51, align 4
  %t3 = trunc i32 %t2 to i8
  store i8 %t3, ptr %t1, align 1
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Only@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Mixed@@QEAA@AEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v62 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v62, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v62, align 8
  %t3 = load i8, ptr %t2, align 1
  store i8 %t3, ptr %t1, align 1
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load i8, ptr %t4, align 1
  %t6 = add i8 %t5, 1
  store i8 %t6, ptr %t4, align 1
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0Mixed@@QEAA@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Taking@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v28, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v28, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Taking@@QEAA@H@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

