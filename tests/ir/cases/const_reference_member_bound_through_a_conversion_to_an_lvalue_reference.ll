target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %v59 = alloca [8 x i8], align 4
  %v60 = alloca [8 x i8], align 8
  %v61 = alloca [8 x i8], align 8
  %v62 = alloca [8 x i8], align 8
  %v63 = alloca [16 x i8], align 8
  %v64 = alloca [8 x i8], align 4
  %v65 = alloca [16 x i8], align 8
  %v66 = alloca [8 x i8], align 4
  %v67 = alloca [8 x i8], align 8
  %v68 = alloca i32, align 4
  %t0 = call ptr @"??0Key@@QEAA@H@Z"(ptr %v59, i32 7)
  %t1 = call ptr @"??0?$Retained@UKey@@@@QEAA@AEBUKey@@@Z"(ptr %m0, ptr %v59)
  %t2 = load i64, ptr %m0, align 8
  %t3 = call ptr @"??0Iter@@QEAA@U?$Retained@UKey@@@@@Z"(ptr %v60, i64 %t2)
  call void @llvm.memset.p0.i64(ptr align 8 %v61, i8 0, i64 8, i1 false)
  store ptr %v59, ptr %v61, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %v61, i64 8, i1 false)
  %t4 = load i64, ptr %m1, align 8
  %t5 = call ptr @"??0Writer@@QEAA@UMutable@@@Z"(ptr %v62, i64 %t4)
  %t6 = load ptr, ptr %v62, align 8
  store i32 9, ptr %t6, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v63, i8 0, i64 16, i1 false)
  %t7 = call ptr @"??0?$Retained@UKey@@@@QEAA@AEBUKey@@@Z"(ptr %m2, ptr %v59)
  %t8 = call ptr @"??B?$Retained@UKey@@@@QEBAAEBUKey@@XZ"(ptr %m2)
  store ptr %t8, ptr %v63, align 8
  %t9 = getelementptr inbounds i8, ptr %v63, i64 8
  store i32 1, ptr %t9, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v64, i8 0, i64 8, i1 false)
  %t10 = call ptr @"??0Key@@QEAA@H@Z"(ptr %v64, i32 3)
  call void @llvm.memset.p0.i64(ptr align 8 %v65, i8 0, i64 16, i1 false)
  store i32 2, ptr %v65, align 4
  %t11 = getelementptr inbounds i8, ptr %v65, i64 8
  %t12 = call ptr @"??BMoved@@QEAA$$QEAUKey@@XZ"(ptr %v64)
  store ptr %t12, ptr %t11, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v66, i8 0, i64 8, i1 false)
  %t13 = call ptr @"??0Key@@QEAA@H@Z"(ptr %v66, i32 4)
  %t14 = call ptr @"??0InitsRvalue@@QEAA@$$QEAUMoved@@@Z"(ptr %v67, ptr %v66)
  %t15 = getelementptr inbounds i8, ptr %v65, i64 8
  %t16 = load ptr, ptr %t15, align 8
  %t17 = icmp eq ptr %t16, %v64
  %t18 = zext i1 %t17 to i32
  %t19 = mul nsw i32 %t18, 10000
  %t20 = load ptr, ptr %v67, align 8
  %t21 = icmp eq ptr %t20, %v66
  %t22 = zext i1 %t21 to i32
  %t23 = mul nsw i32 %t22, 100000
  %t24 = add nsw i32 %t19, %t23
  store i32 %t24, ptr %v68, align 4
  %t25 = load i32, ptr %v68, align 4
  %t26 = load ptr, ptr %v60, align 8
  %t27 = icmp eq ptr %t26, %v59
  %t28 = zext i1 %t27 to i32
  %t29 = mul nsw i32 %t28, 1000
  %t30 = add nsw i32 %t25, %t29
  %t31 = load ptr, ptr %v62, align 8
  %t32 = icmp eq ptr %t31, %v59
  %t33 = zext i1 %t32 to i32
  %t34 = mul nsw i32 %t33, 100
  %t35 = add nsw i32 %t30, %t34
  %t36 = load ptr, ptr %v63, align 8
  %t37 = icmp eq ptr %t36, %v59
  %t38 = zext i1 %t37 to i32
  %t39 = mul nsw i32 %t38, 10
  %t40 = add nsw i32 %t35, %t39
  %t41 = load ptr, ptr %v60, align 8
  %t42 = load i32, ptr %t41, align 4
  %t43 = add nsw i32 %t40, %t42
  %t44 = sub nsw i32 %t43, 9
  %t45 = load ptr, ptr %v60, align 8
  %t46 = getelementptr inbounds i8, ptr %t45, i64 4
  %t47 = load i32, ptr %t46, align 4
  %t48 = add nsw i32 %t44, %t47
  %t49 = load ptr, ptr %v63, align 8
  %t50 = getelementptr inbounds i8, ptr %t49, i64 4
  %t51 = load i32, ptr %t50, align 4
  %t52 = add nsw i32 %t48, %t51
  ret i32 %t52
}

define linkonce_odr dso_local ptr @"??0Key@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v15, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 0, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Key@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Retained@UKey@@@@QEAA@AEBUKey@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v24, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Retained@UKey@@@@QEAA@AEBUKey@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Iter@@QEAA@U?$Retained@UKey@@@@@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??B?$Retained@UKey@@@@QEBAAEBUKey@@XZ"(ptr %v34)
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Iter@@QEAA@U?$Retained@UKey@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Writer@@QEAA@UMutable@@@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v39 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v39, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??BMutable@@QEBAAEAUKey@@XZ"(ptr %v39)
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Writer@@QEAA@UMutable@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??B?$Retained@UKey@@@@QEBAAEBUKey@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??B?$Retained@UKey@@@@QEBAAEBUKey@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??BMoved@@QEAA$$QEAUKey@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??BMoved@@QEAA$$QEAUKey@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0InitsRvalue@@QEAA@$$QEAUMoved@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v52 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v52, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v52, align 8
  %t3 = call ptr @"??BMoved@@QEAA$$QEAUKey@@XZ"(ptr %t2)
  store ptr %t3, ptr %t1, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0InitsRvalue@@QEAA@$$QEAUMoved@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??BMutable@@QEBAAEAUKey@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??BMutable@@QEBAAEAUKey@@XZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

