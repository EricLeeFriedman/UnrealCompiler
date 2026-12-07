target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 8
  %v45 = alloca [4 x i8], align 4
  %v46 = alloca [8 x i8], align 8
  %v47 = alloca [16 x i8], align 8
  %v48 = alloca [4 x i8], align 4
  %v49 = alloca [4 x i8], align 4
  %v50 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v45, i8 0, i64 4, i1 false)
  store i32 0, ptr %v45, align 4
  %t0 = call ptr @"??0?$Guard@UMutex@@@U@@QEAA@AEAUMutex@@@Z"(ptr %v46, ptr %v45)
  %t1 = load i32, ptr %v45, align 4
  %t2 = add nsw i32 %t1, 100
  store i32 %t2, ptr %v45, align 4
  call void @"??1?$Guard@UMutex@@@U@@QEAA@XZ"(ptr %v46)
  store i32 3, ptr %m0, align 4
  store double 0x4012000000000000, ptr %m1, align 8
  %t3 = call ptr @"??0?$Pair@HN@U@@QEAA@AEBHAEBN@Z"(ptr %v47, ptr %m0, ptr %m1)
  %t4 = call ptr @"??0?$Box@H@U@@QEAA@H@Z"(ptr %v48, i32 7)
  %t5 = call ptr @"??0?$Box@H@U@@QEAA@AEBU01@@Z"(ptr %v49, ptr %v48)
  %t6 = call ptr @"??0?$Box@_J@U@@QEAA@_J@Z"(ptr %v50, i64 9)
  %t7 = load i32, ptr %v45, align 4
  %t8 = load i32, ptr %v47, align 4
  %t9 = mul nsw i32 %t8, 1000
  %t10 = add nsw i32 %t7, %t9
  %t11 = getelementptr inbounds i8, ptr %v47, i64 8
  %t12 = load double, ptr %t11, align 8
  %t13 = sitofp i32 2 to double
  %t14 = fmul double %t12, %t13
  %t15 = fptosi double %t14 to i32
  %t16 = mul nsw i32 %t15, 10000
  %t17 = add nsw i32 %t10, %t16
  %t18 = load i32, ptr %v48, align 4
  %t19 = mul nsw i32 %t18, 100000
  %t20 = add nsw i32 %t17, %t19
  %t21 = load i32, ptr %v49, align 4
  %t22 = mul nsw i32 %t21, 1000000
  %t23 = add nsw i32 %t20, %t22
  %t24 = load i64, ptr %v50, align 8
  %t25 = trunc i64 %t24 to i32
  %t26 = mul nsw i32 %t25, 10000000
  %t27 = add nsw i32 %t23, %t26
  %t28 = trunc i64 8 to i32
  %t29 = add nsw i32 %t27, %t28
  ret i32 %t29
}

define linkonce_odr dso_local ptr @"??0?$Guard@UMutex@@@U@@QEAA@AEAUMutex@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v21, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  call void @"?lock@Mutex@@QEAAXXZ"(ptr %t4)
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$Guard@UMutex@@@U@@QEAA@AEAUMutex@@@Z" = comdat any

define linkonce_odr dso_local void @"??1?$Guard@UMutex@@@U@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  call void @"?unlock@Mutex@@QEAAXXZ"(ptr %t1)
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$Guard@UMutex@@@U@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Pair@HN@U@@QEAA@AEBHAEBN@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v32, align 8
  store ptr %a1, ptr %v33, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v32, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  %t5 = load ptr, ptr %v33, align 8
  %t6 = load double, ptr %t5, align 8
  store double %t6, ptr %t4, align 8
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0?$Pair@HN@U@@QEAA@AEBHAEBN@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Box@H@U@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v40, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v40, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Box@H@U@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Box@H@U@@QEAA@AEBU01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v42, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$Box@H@U@@QEAA@AEBU01@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Box@_J@U@@QEAA@_J@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v40, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i64, ptr %v40, align 8
  store i64 %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Box@_J@U@@QEAA@_J@Z" = comdat any

define linkonce_odr dso_local void @"?lock@Mutex@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  ret void
}

$"?lock@Mutex@@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"?unlock@Mutex@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 10
  store i32 %t2, ptr %t0, align 4
  ret void
}

$"?unlock@Mutex@@QEAAXXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

