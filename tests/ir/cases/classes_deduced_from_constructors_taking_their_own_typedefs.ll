target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v44 = alloca [4 x i8], align 4
  %v45 = alloca i32, align 4
  %v46 = alloca [2 x i16], align 2
  %v47 = alloca [16 x i8], align 8
  %v48 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v44, i8 0, i64 4, i1 false)
  store i32 0, ptr %v44, align 4
  store i32 4, ptr %v45, align 4
  %t0 = trunc i64 4 to i32
  %t1 = call ptr @"??0?$Arr@EUAlloc@@@@QEAA@PEBEH@Z"(ptr %m0, ptr %v45, i32 %t0)
  call void @"?Enqueue@Queue@@QEAAX$$QEAU?$Arr@EUAlloc@@@@@Z"(ptr %v44, ptr %m0)
  call void @llvm.memset.p0.i64(ptr align 2 %v46, i8 0, i64 4, i1 false)
  %t2 = trunc i32 7 to i16
  store i16 %t2, ptr %v46, align 2
  %t3 = getelementptr inbounds i8, ptr %v46, i64 2
  %t4 = trunc i32 8 to i16
  store i16 %t4, ptr %t3, align 2
  %t5 = call ptr @"??0?$Arr@FUAlloc@@@@QEAA@PEBFH@Z"(ptr %v47, ptr %v46, i32 2)
  store double 0x4004000000000000, ptr %m1, align 8
  %t6 = call ptr @"??0?$Box@N@@QEAA@AEBN@Z"(ptr %v48, ptr %m1)
  %t7 = load i32, ptr %v44, align 4
  %t8 = call i16 @"?First@?$Arr@FUAlloc@@@@QEBAFXZ"(ptr %v47)
  %t9 = sext i16 %t8 to i32
  %t10 = mul nsw i32 %t9, 100
  %t11 = add nsw i32 %t7, %t10
  %t12 = load double, ptr %v48, align 8
  %t13 = sitofp i32 2 to double
  %t14 = fmul double %t12, %t13
  %t15 = fptosi double %t14 to i32
  %t16 = mul nsw i32 %t15, 1000
  %t17 = add nsw i32 %t11, %t16
  ret i32 %t17
}

define linkonce_odr dso_local ptr @"??0?$Arr@EUAlloc@@@@QEAA@PEBEH@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  %v25 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v24, align 8
  store i32 %a1, ptr %v25, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v24, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load i32, ptr %v25, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$Arr@EUAlloc@@@@QEAA@PEBEH@Z" = comdat any

define linkonce_odr dso_local void @"?Enqueue@Queue@@QEAAX$$QEAU?$Arr@EUAlloc@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v41, align 8
  %t0 = load ptr, ptr %v41, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %v41, align 8
  %t4 = call i8 @"?First@?$Arr@EUAlloc@@@@QEBAEXZ"(ptr %t3)
  %t5 = zext i8 %t4 to i32
  %t6 = add nsw i32 %t2, %t5
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t8, %t6
  store i32 %t9, ptr %t7, align 4
  ret void
}

$"?Enqueue@Queue@@QEAAX$$QEAU?$Arr@EUAlloc@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Arr@FUAlloc@@@@QEAA@PEBFH@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  %v25 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v24, align 8
  store i32 %a1, ptr %v25, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v24, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load i32, ptr %v25, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$Arr@FUAlloc@@@@QEAA@PEBFH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Box@N@@QEAA@AEBN@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v36, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v36, align 8
  %t3 = load double, ptr %t2, align 8
  store double %t3, ptr %t1, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$Box@N@@QEAA@AEBN@Z" = comdat any

define linkonce_odr dso_local i16 @"?First@?$Arr@FUAlloc@@@@QEBAFXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = sext i32 0 to i64
  %t3 = mul i64 %t2, 2
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  %t5 = load i16, ptr %t4, align 2
  ret i16 %t5
}

$"?First@?$Arr@FUAlloc@@@@QEBAFXZ" = comdat any

define linkonce_odr dso_local i8 @"?First@?$Arr@EUAlloc@@@@QEBAEXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = sext i32 0 to i64
  %t3 = getelementptr inbounds i8, ptr %t1, i64 %t2
  %t4 = load i8, ptr %t3, align 1
  ret i8 %t4
}

$"?First@?$Arr@EUAlloc@@@@QEBAEXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

