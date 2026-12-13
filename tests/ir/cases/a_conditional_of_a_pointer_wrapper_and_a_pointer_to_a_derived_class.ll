target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"?pick@@YAPEAUBase@@PEAUHolder@@PEAUDerived@@@Z"(ptr %a0, ptr %a1) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v38 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  store ptr %a0, ptr %v38, align 8
  store ptr %a1, ptr %v39, align 8
  %t0 = load ptr, ptr %v38, align 8
  %t1 = call ptr @"??B?$OPtr@UBase@@@@QEBAPEAUBase@@XZ"(ptr %t0)
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %v38, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %t3, i64 8, i1 false)
  br label %L3
L2:
  %t4 = load ptr, ptr %v39, align 8
  %t5 = call ptr @"??$?0UDerived@@@?$OPtr@UBase@@@@QEAA@PEAUDerived@@@Z"(ptr %m0, ptr %t4)
  br label %L3
L3:
  %t6 = call ptr @"??B?$OPtr@UBase@@@@QEBAPEAUBase@@XZ"(ptr %m0)
  ret ptr %t6
}

define dso_local ptr @"?pick2@@YAPEAUBase@@U?$OPtr@UBase@@@@PEAUDerived@@@Z"(i64 %a0, ptr %a1) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v41 = alloca [8 x i8], align 8
  %v42 = alloca ptr, align 8
  store i64 %a0, ptr %v41, align 8
  store ptr %a1, ptr %v42, align 8
  %t0 = call ptr @"??B?$OPtr@UBase@@@@QEBAPEAUBase@@XZ"(ptr %v41)
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v41, i64 8, i1 false)
  br label %L3
L2:
  %t2 = load ptr, ptr %v42, align 8
  %t3 = call ptr @"??$?0UDerived@@@?$OPtr@UBase@@@@QEAA@PEAUDerived@@@Z"(ptr %m0, ptr %t2)
  br label %L3
L3:
  %t4 = call ptr @"??B?$OPtr@UBase@@@@QEBAPEAUBase@@XZ"(ptr %m0)
  ret ptr %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v45 = alloca [8 x i8], align 4
  %v46 = alloca [4 x i8], align 4
  %v47 = alloca [8 x i8], align 8
  %v48 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v45, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v45, i8 0, i64 4, i1 false)
  store i32 4, ptr %v45, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v46, i8 0, i64 4, i1 false)
  store i32 9, ptr %v46, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v47, i8 0, i64 8, i1 false)
  %t0 = call ptr @"??0?$OPtr@UBase@@@@QEAA@XZ"(ptr %v47)
  call void @llvm.memset.p0.i64(ptr align 8 %v48, i8 0, i64 8, i1 false)
  %t1 = call ptr @"??0?$OPtr@UBase@@@@QEAA@XZ"(ptr %v48)
  %t2 = call ptr @"??$?0UBase@@@?$OPtr@UBase@@@@QEAA@PEAUBase@@@Z"(ptr %m0, ptr %v46)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v48, ptr align 8 %m0, i64 8, i1 false)
  %t3 = call ptr @"?pick@@YAPEAUBase@@PEAUHolder@@PEAUDerived@@@Z"(ptr %v47, ptr %v45)
  %t4 = load i32, ptr %t3, align 4
  %t5 = call ptr @"?pick@@YAPEAUBase@@PEAUHolder@@PEAUDerived@@@Z"(ptr %v48, ptr %v45)
  %t6 = load i32, ptr %t5, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t4, %t7
  %t9 = call ptr @"??0?$OPtr@UBase@@@@QEAA@XZ"(ptr %m1)
  %t10 = load i64, ptr %m1, align 8
  %t11 = call ptr @"?pick2@@YAPEAUBase@@U?$OPtr@UBase@@@@PEAUDerived@@@Z"(i64 %t10, ptr %v45)
  %t12 = load i32, ptr %t11, align 4
  %t13 = mul nsw i32 %t12, 100
  %t14 = add nsw i32 %t8, %t13
  ret i32 %t14
}

define linkonce_odr dso_local ptr @"??B?$OPtr@UBase@@@@QEBAPEAUBase@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??B?$OPtr@UBase@@@@QEBAPEAUBase@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0UDerived@@@?$OPtr@UBase@@@@QEAA@PEAUDerived@@@Z"(ptr %this, ptr %a0) comdat {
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

$"??$?0UDerived@@@?$OPtr@UBase@@@@QEAA@PEAUDerived@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$OPtr@UBase@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$OPtr@UBase@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0UBase@@@?$OPtr@UBase@@@@QEAA@PEAUBase@@@Z"(ptr %this, ptr %a0) comdat {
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

$"??$?0UBase@@@?$OPtr@UBase@@@@QEAA@PEAUBase@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

