target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v46 = alloca [8 x i8], align 4
  %v47 = alloca [16 x i8], align 8
  %v48 = alloca i32, align 4
  %v49 = alloca [16 x i8], align 8
  %v50 = alloca i32, align 4
  %v51 = alloca i64, align 8
  %v52 = alloca [16 x i8], align 8
  store i32 7, ptr %v46, align 4
  %t0 = getelementptr inbounds i8, ptr %v46, i64 4
  store i32 9, ptr %t0, align 4
  store ptr null, ptr %v47, align 8
  %t1 = getelementptr inbounds i8, ptr %v47, i64 8
  store i32 0, ptr %t1, align 4
  store ptr %v46, ptr %m0, align 8
  %t2 = call ptr @"??$?4PEAUTex@@@?$TPtr@UTex@@@@QEAAAEAU0@$$QEAPEAUTex@@@Z"(ptr %v47, ptr %m0)
  %t3 = getelementptr inbounds i8, ptr %v47, i64 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = load ptr, ptr %v47, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t5, %t7
  store i32 %t8, ptr %v48, align 4
  store ptr null, ptr %v49, align 8
  %t9 = getelementptr inbounds i8, ptr %v49, i64 8
  store i32 0, ptr %t9, align 4
  %t10 = call ptr @"??4Ptr@@QEAAAEAU0@$$T@Z"(ptr %v49, ptr null)
  %t11 = getelementptr inbounds i8, ptr %v49, i64 8
  %t12 = load i32, ptr %t11, align 4
  store i32 %t12, ptr %v50, align 4
  %t13 = sext i32 0 to i64
  store i64 %t13, ptr %v51, align 8
  %t14 = call ptr @"??4Ptr@@QEAAAEAU0@PEAX@Z"(ptr %v49, ptr %v51)
  store ptr null, ptr %v52, align 8
  %t15 = getelementptr inbounds i8, ptr %v52, i64 8
  store i32 0, ptr %t15, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v52, ptr align 8 %v49, i64 16, i1 false)
  %t16 = load i32, ptr %v48, align 4
  %t17 = load i32, ptr %v50, align 4
  %t18 = mul nsw i32 %t17, 100
  %t19 = add nsw i32 %t16, %t18
  %t20 = getelementptr inbounds i8, ptr %v49, i64 8
  %t21 = load i32, ptr %t20, align 4
  %t22 = mul nsw i32 %t21, 1000
  %t23 = add nsw i32 %t19, %t22
  %t24 = getelementptr inbounds i8, ptr %v52, i64 8
  %t25 = load i32, ptr %t24, align 4
  %t26 = mul nsw i32 %t25, 10000
  %t27 = add nsw i32 %t23, %t26
  ret i32 %t27
}

define linkonce_odr dso_local ptr @"??$?4PEAUTex@@@?$TPtr@UTex@@@@QEAAAEAU0@$$QEAPEAUTex@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v42, align 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = call ptr @"??4Ptr@@QEAAAEAU0@PEAUObj@@@Z"(ptr %t0, ptr %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?4PEAUTex@@@?$TPtr@UTex@@@@QEAAAEAU0@$$QEAPEAUTex@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4Ptr@@QEAAAEAU0@$$T@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 3, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??4Ptr@@QEAAAEAU0@$$T@Z" = comdat any

define linkonce_odr dso_local ptr @"??4Ptr@@QEAAAEAU0@PEAX@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %v32, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  store i32 2, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??4Ptr@@QEAAAEAU0@PEAX@Z" = comdat any

define linkonce_odr dso_local ptr @"??4Ptr@@QEAAAEAU0@PEAUObj@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %v30, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  store i32 1, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??4Ptr@@QEAAAEAU0@PEAUObj@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

